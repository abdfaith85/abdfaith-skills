/// نموذج مهارة واحدة في سجلّ مهارات عبد الإيمان.
/// A single skill from the Abdfaith Skills registry.
///
/// The bundled data holds short original summaries only — never the full
/// SKILL.md text. The full guides live in the `skills/` folders of the
/// project repository.
class Skill {
  const Skill({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.summaryAr,
    required this.summaryEn,
    required this.category,
    required this.categoryAr,
    required this.version,
    required this.testedDate,
    required this.changelogSummary,
    required this.securityNote,
  });

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      id: json['id'] as String,
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String,
      summaryAr: json['summary_ar'] as String,
      summaryEn: json['summary_en'] as String,
      category: json['category'] as String,
      categoryAr: json['category_ar'] as String,
      version: json['version'] as String,
      testedDate: json['tested_date'] as String,
      changelogSummary: json['changelog_summary'] as String,
      securityNote: json['security_note'] as String,
    );
  }

  /// المعرّف الثابت، مثل `arabic-writing`.
  final String id;

  /// الاسم بالعربية، مثل «الكتابة بالعربية».
  final String nameAr;

  /// الاسم بالإنجليزية، مثل «Arabic Writing».
  final String nameEn;

  /// ملخّص قصير أصلي بالعربية (وليس نص SKILL.md).
  final String summaryAr;

  /// ملخّص قصير أصلي بالإنجليزية.
  final String summaryEn;

  /// الفئة بالإنجليزية، مثل `Writing`.
  final String category;

  /// الفئة بالعربية، مثل «الكتابة».
  final String categoryAr;

  /// رقم الإصدار، مثل `1.0.0`.
  final String version;

  /// تاريخ آخر اختبار، مثل `2026-11-30`.
  final String testedDate;

  /// ملخّص سجل التغييرات.
  final String changelogSummary;

  /// ملاحظة الأمان المختصرة من SECURITY.md.
  final String securityNote;

  /// نص المطالبة الجاهز للنسخ: يوجّه الوكيل إلى المهارة بالاسم فقط،
  /// دون إرسال أي محتوى حسّاس.
  String get copyPromptAr =>
      'اتّبع مهارة «$nameAr» ($id) من سجلّ مهارات عبد الإيمان، الإصدار $version، '
      'لإنجاز هذه المهمة بالعربية أولاً، وراجع مخرجاتك قبل الاعتماد عليها.';

  String get copyPromptEn =>
      'Follow the skill "$nameEn" ($id) from the Abdfaith Skills registry, '
      'version $version, for this task — Arabic first — and review the '
      'output before relying on it.';
}

