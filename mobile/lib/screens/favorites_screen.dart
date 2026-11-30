import 'package:flutter/material.dart';

import '../main.dart';
import '../models/skill.dart';
import '../services/favorites_store.dart';
import '../services/skills_repository.dart';
import 'skill_detail_screen.dart';

/// شاشة المفضّلة: المهارات التي حفظها المستخدم على جهازه فقط.
/// Favorites screen: skills saved on-device only.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({
    super.key,
    required this.repository,
    required this.favorites,
    required this.onBrowse,
  });

  final SkillsRepository repository;
  final FavoritesStore favorites;
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المفضّلة')),
      body: FutureBuilder<List<Skill>>(
        future: repository.loadSkills(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text('تعذّر تحميل السجلّ المضمّن.'),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final favoriteSkills = snapshot.data!
              .where((skill) => favorites.isFavorite(skill.id))
              .toList(growable: false);
          if (favoriteSkills.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.favorite_outline, size: 48),
                    const SizedBox(height: 12),
                    const Text(
                      'لا توجد مهارات مفضّلة بعد.\n'
                      'اضغط على القلب في أي مهارة لحفظها هنا.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: onBrowse,
                      child: const Text('تصفّح المهارات'),
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView.builder(
            itemCount: favoriteSkills.length,
            itemBuilder: (context, index) {
              final skill = favoriteSkills[index];
              return SkillCard(
                skill: skill,
                isFavorite: true,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SkillDetailScreen(
                      skill: skill,
                      favorites: favorites,
                    ),
                  ),
                ),
                onToggleFavorite: () => favorites.toggle(skill.id),
              );
            },
          );
        },
      ),
    );
  }
}

