import 'package:flutter/material.dart';

/// شاشة الإعدادات: المظهر، اللغة، وحول التطبيق.
/// Settings: theme, language note, and about the app.
/// No accounts and no network: everything works offline from the bundle.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('المظهر', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment<ThemeMode>(
                value: ThemeMode.system,
                label: Text('النظام'),
                icon: Icon(Icons.settings_brightness),
              ),
              ButtonSegment<ThemeMode>(
                value: ThemeMode.light,
                label: Text('فاتح'),
                icon: Icon(Icons.light_mode),
              ),
              ButtonSegment<ThemeMode>(
                value: ThemeMode.dark,
                label: Text('داكن'),
                icon: Icon(Icons.dark_mode),
              ),
            ],
            selected: {themeMode},
            onSelectionChanged: (selection) =>
                onThemeModeChanged(selection.first),
          ),
          const SizedBox(height: 24),
          Text('اللغة', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          const ListTile(
            leading: Icon(Icons.language),
            title: Text('العربية أولاً'),
            subtitle: Text(
              'واجهة التطبيق بالعربية (RTL) مع أسماء ووصف بالإنجليزية '
              'في كل مهارة.',
            ),
          ),
          const SizedBox(height: 8),
          Text('حول التطبيق', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('مهارات عبد الإيمان — الإصدار 1.0.0'),
            subtitle: Text(
              'سوق مهارات موثّقة ومختبَرة لوكلاء الذكاء الاصطناعي، '
              'بالعربية أولاً.\n'
              '12 مهارة أصلية، يعمل دون إنترنت، دون حساب، دون مفاتيح API.\n'
              'المؤلف: Abd Faith (abdfaith85) — ترخيص MIT.',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.offline_bolt_outlined),
            title: Text('يعمل دون إنترنت'),
            subtitle: Text(
              'السجلّ مضمّن في التطبيق (assets/registry.json). '
              'المفضّلة تُحفظ على جهازك فقط.',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.shield_outlined),
            title: Text('الأمان'),
            subtitle: Text(
              'كل مهارة مفحوصة قبل إدراجها (انظر VETTING.md في المستودع). '
              'لا تُدخل كلمات مرور أو مفاتيح في أي مطالبة.',
            ),
          ),
        ],
      ),
    );
  }
}

