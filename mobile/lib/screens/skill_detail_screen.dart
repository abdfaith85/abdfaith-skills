import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/skill.dart';
import '../services/favorites_store.dart';

/// صفحة تفاصيل المهارة: الوصف، الإصدار، ملاحظة الأمان، ملخّص التغييرات،
/// وزر نسخ المطالبة الجاهزة.
/// Skill detail: description, version, security note, changelog summary,
/// and a copy-prompt button.
class SkillDetailScreen extends StatelessWidget {
  const SkillDetailScreen({
    super.key,
    required this.skill,
    required this.favorites,
  });

  final Skill skill;
  final FavoritesStore favorites;

  Future<void> _copyPrompt(BuildContext context) async {
    // المطالبة بالعربية أولاً، مع نسخة إنجليزية بعدها — دون أي بيانات حساسة.
    final text = '${skill.copyPromptAr}\n\n${skill.copyPromptEn}';
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('نُسخت المطالبة — الصقها في محادثة وكيلك.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = favorites.isFavorite(skill.id);
    return Scaffold(
      appBar: AppBar(
        title: Text(skill.nameAr),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_outline,
              color: isFavorite ? Colors.red : null,
            ),
            tooltip: isFavorite ? 'إزالة من المفضّلة' : 'أضف إلى المفضّلة',
            onPressed: () => favorites.toggle(skill.id),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(skill.nameAr, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text(
            '${skill.nameEn} • ${skill.id}',
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: TextDirection.ltr,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              Chip(label: Text(skill.categoryAr)),
              Chip(label: Text('الإصدار ${skill.version}')),
              Chip(label: Text('فُحصت: ${skill.testedDate}')),
            ],
          ),
          const SizedBox(height: 16),
          _Section(
            title: 'الوصف',
            child: Text(skill.summaryAr),
          ),
          _Section(
            title: 'Description',
            child: Text(skill.summaryEn),
          ),
          _Section(
            title: 'ملاحظة الأمان',
            icon: Icons.shield_outlined,
            child: Text(skill.securityNote),
          ),
          _Section(
            title: 'سجل التغييرات',
            icon: Icons.history,
            child: Text(skill.changelogSummary),
          ),
          const _Section(
            title: 'تذكير',
            icon: Icons.info_outline,
            child: Text(
              'المهارة تساعدك ولا تنوب عن حكمك: راجع المخرجات قبل النشر أو '
              'الإرسال، ولا تُدخل كلمات مرور أو مفاتيح أو بيانات حساسة.',
            ),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () => _copyPrompt(context),
            icon: const Icon(Icons.copy),
            label: const Text('نسخ مطالبة جاهزة لهذه المهارة'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back),
            label: const Text('عودة إلى التصفح'),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child, this.icon});

  final String title;
  final Widget child;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18),
                const SizedBox(width: 6),
              ],
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}

