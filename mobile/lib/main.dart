import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'models/skill.dart';
import 'screens/browse_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/settings_screen.dart';
import 'services/favorites_store.dart';
import 'services/skills_repository.dart';

/// نقطة دخول تطبيق مهارات عبد الإيمان.
/// Arabic-first, RTL, offline. No accounts, no network, no API keys.
void main() {
  runApp(const AbdfaithSkillsApp());
}

class AbdfaithSkillsApp extends StatefulWidget {
  const AbdfaithSkillsApp({super.key});

  @override
  State<AbdfaithSkillsApp> createState() => _AbdfaithSkillsAppState();
}

class _AbdfaithSkillsAppState extends State<AbdfaithSkillsApp> {
  final SkillsRepository _repository = SkillsRepository();
  final FavoritesStore _favorites = FavoritesStore();
  ThemeMode _themeMode = ThemeMode.system;
  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    _favorites.load();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _favorites,
      builder: (context, _) {
        final pages = <Widget>[
          BrowseScreen(repository: _repository, favorites: _favorites),
          FavoritesScreen(
            repository: _repository,
            favorites: _favorites,
            onBrowse: () => setState(() => _tabIndex = 0),
          ),
          SettingsScreen(
            themeMode: _themeMode,
            onThemeModeChanged: (mode) => setState(() => _themeMode = mode),
          ),
        ];
        return MaterialApp(
          title: 'مهارات عبد الإيمان',
          debugShowCheckedModeBanner: false,
          // العربية أولاً، مع الإنجليزية لغة ثانية. RTL افتراضي.
          locale: const Locale('ar'),
          supportedLocales: const [Locale('ar'), Locale('en')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          themeMode: _themeMode,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF0F766E),
              brightness: Brightness.light,
            ),
            useMaterial3: true,
            fontFamily: 'Noto Naskh Arabic',
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF0F766E),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
            fontFamily: 'Noto Naskh Arabic',
          ),
          home: Scaffold(
            body: IndexedStack(index: _tabIndex, children: pages),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _tabIndex,
              onDestinationSelected: (i) => setState(() => _tabIndex = i),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.grid_view_outlined),
                  selectedIcon: Icon(Icons.grid_view),
                  label: 'تصفّح',
                ),
                NavigationDestination(
                  icon: Icon(Icons.favorite_outline),
                  selectedIcon: Icon(Icons.favorite),
                  label: 'المفضّلة',
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings),
                  label: 'الإعدادات',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// بطاقة مهارة مشتركة بين شاشتي التصفح والمفضّلة.
class SkillCard extends StatelessWidget {
  const SkillCard({
    super.key,
    required this.skill,
    required this.isFavorite,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final Skill skill;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          child: Text(
            skill.nameAr.isNotEmpty ? skill.nameAr[0] : '؟',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(skill.nameAr),
        subtitle: Text(
          '${skill.summaryAr}\n${skill.categoryAr} • الإصدار ${skill.version}',
        ),
        isThreeLine: true,
        trailing: IconButton(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_outline,
            color: isFavorite ? Colors.red : null,
          ),
          tooltip: isFavorite ? 'إزالة من المفضّلة' : 'أضف إلى المفضّلة',
          onPressed: onToggleFavorite,
        ),
      ),
    );
  }
}

