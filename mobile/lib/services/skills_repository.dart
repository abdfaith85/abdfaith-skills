import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/skill.dart';

/// يقرأ السجلّ المضمّن في التطبيق من `assets/registry.json`.
/// Loads the bundled registry from `assets/registry.json`.
///
/// The app works fully offline: the registry is bundled at build time, so
/// no network call and no API key are ever needed. To update the skills,
/// replace `assets/registry.json` with the new registry and rebuild.
class SkillsRepository {
  SkillsRepository({this.assetPath = 'assets/registry.json'});

  final String assetPath;

  List<Skill>? _cache;

  /// كل المهارات الـ12، مرتبة كما في السجلّ.
  Future<List<Skill>> loadSkills() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final items = decoded['skills'] as List<dynamic>;
    _cache = items
        .map((item) => Skill.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
    return _cache!;
  }

  /// الفئات المتاحة، بالعربية أولاً ثم الإنجليزية.
  Future<List<(String, String)>> loadCategories() async {
    final skills = await loadSkills();
    final seen = <String, String>{};
    for (final skill in skills) {
      seen.putIfAbsent(skill.category, () => skill.categoryAr);
    }
    final entries = seen.entries.toList()
      ..sort((a, b) => a.value.compareTo(b.value));
    return entries.map((e) => (e.key, e.value)).toList(growable: false);
  }

  /// مهارة واحدة حسب المعرّف، أو null إن لم توجد.
  Future<Skill?> findById(String id) async {
    final skills = await loadSkills();
    for (final skill in skills) {
      if (skill.id == id) return skill;
    }
    return null;
  }

  /// بحث بالعربية أو الإنجليزية في الاسم والملخّص والفئة.
  Future<List<Skill>> search(String query, {String? category}) async {
    final skills = await loadSkills();
    final needle = query.trim().toLowerCase();
    return skills.where((skill) {
      if (category != null && skill.category != category) return false;
      if (needle.isEmpty) return true;
      final haystack =
          '${skill.nameAr} ${skill.nameEn} ${skill.summaryAr} '
          '${skill.summaryEn} ${skill.categoryAr} ${skill.category} '
          '${skill.id}'.toLowerCase();
      return haystack.contains(needle);
    }).toList(growable: false);
  }
}

