import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// يحفظ المهارات المفضّلة على الجهاز فقط (SharedPreferences).
/// Favorites are stored on-device only — nothing is uploaded anywhere.
class FavoritesStore extends ChangeNotifier {
  static const _key = 'favorite_skill_ids';

  final Set<String> _ids = <String>{};
  bool _loaded = false;

  bool get isLoaded => _loaded;

  bool isFavorite(String skillId) => _ids.contains(skillId);

  Set<String> get ids => Set.unmodifiable(_ids);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _ids
      ..clear()
      ..addAll(prefs.getStringList(_key) ?? const <String>[]);
    _loaded = true;
    notifyListeners();
  }

  Future<void> toggle(String skillId) async {
    if (_ids.contains(skillId)) {
      _ids.remove(skillId);
    } else {
      _ids.add(skillId);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, _ids.toList()..sort());
  }
}

