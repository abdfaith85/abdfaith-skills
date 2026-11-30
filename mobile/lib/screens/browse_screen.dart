import 'package:flutter/material.dart';

import '../main.dart';
import '../models/skill.dart';
import '../services/favorites_store.dart';
import '../services/skills_repository.dart';
import 'skill_detail_screen.dart';

/// شاشة التصفح: بحث + تصفية حسب الفئة + قائمة المهارات الـ12.
/// Browse screen: search + filter by category + the 12 skills.
class BrowseScreen extends StatefulWidget {
  const BrowseScreen({
    super.key,
    required this.repository,
    required this.favorites,
  });

  final SkillsRepository repository;
  final FavoritesStore favorites;

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String? _category; // null = كل الفئات
  List<Skill> _all = const [];
  List<(String, String)> _categories = const [];
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final skills = await widget.repository.loadSkills();
      final categories = await widget.repository.loadCategories();
      if (!mounted) return;
      setState(() {
        _all = skills;
        _categories = categories;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'تعذّر تحميل السجلّ المضمّن. أعد تشغيل التطبيق.');
    }
  }

  List<Skill> get _visible {
    final needle = _query.trim().toLowerCase();
    return _all.where((skill) {
      if (_category != null && skill.category != _category) return false;
      if (needle.isEmpty) return true;
      final haystack =
          '${skill.nameAr} ${skill.nameEn} ${skill.summaryAr} '
          '${skill.summaryEn} ${skill.categoryAr} ${skill.category} '
          '${skill.id}'.toLowerCase();
      return haystack.contains(needle);
    }).toList(growable: false);
  }

  void _openDetail(Skill skill) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            SkillDetailScreen(skill: skill, favorites: widget.favorites),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible;
    return Scaffold(
      appBar: AppBar(title: const Text('مهارات عبد الإيمان')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'ابحث عن مهارة… جرّب: كتابة، كود، يوتيوب',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: const Text('كل الفئات'),
                    selected: _category == null,
                    onSelected: (_) => setState(() => _category = null),
                  ),
                ),
                for (final (key, label) in _categories)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(label),
                      selected: _category == key,
                      onSelected: (_) => setState(() => _category = key),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                '‏${visible.length} من ${_all.length} مهارة',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
          Expanded(
            child: _error != null
                ? Center(child: Text(_error!))
                : _all.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : visible.isEmpty
                        ? const Center(
                            child: Text('لا توجد مهارات مطابقة لبحثك.'),
                          )
                        : ListView.builder(
                            itemCount: visible.length,
                            itemBuilder: (context, index) {
                              final skill = visible[index];
                              return SkillCard(
                                skill: skill,
                                isFavorite: widget.favorites
                                    .isFavorite(skill.id),
                                onTap: () => _openDetail(skill),
                                onToggleFavorite: () =>
                                    widget.favorites.toggle(skill.id),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}

