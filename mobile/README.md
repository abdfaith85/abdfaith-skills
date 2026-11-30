# تطبيق مهارات عبد الإيمان — Abdfaith Skills App

> تطبيق Flutter واحد يبني نسختي أندرويد و iOS من سوق مهارات عبد الإيمان — بالعربية أولاً.
>
> One Flutter app that builds both the Android and iOS versions of the Abdfaith Skills marketplace — Arabic-first.

## الميزات / Features

- **تصفّح المهارات الـ12** — بحث بالعربية أو الإنجليزية، وتصفية حسب الفئة (الكتابة، التطوير، المحتوى، المستندات، الإنتاجية، الأمان، التواصل، الذكاء الاصطناعي).
- **صفحة تفاصيل لكل مهارة** — الوصف، الإصدار، تاريخ الفحص، ملاحظة الأمان، ملخّص سجل التغييرات، وزر **نسخ مطالبة جاهزة** لصقها في محادثة وكيلك.
- **المفضّلة** — احفظ مهاراتك على جهازك فقط (SharedPreferences)، دون حساب ودون رفع أي بيانات.
- **الإعدادات** — المظهر (النظام / فاتح / داكن) ومعلومات عن التطبيق.
- **يعمل دون إنترنت** — السجلّ مضمّن في التطبيق (`assets/registry.json`)، ولا توجد أي مكالمات شبكة ولا مفاتيح API.
- **العربية أولاً و RTL** — الواجهة بالعربية افتراضياً مع دعم الإنجليزية، واتجاه من اليمين إلى اليسار.

## المتطلبات / Requirements

| للبناء | تحتاج |
|---|---|
| أندرويد + iOS | Flutter SDK ‏3.22+ مع Dart ‏3.4+ |
| أندرويد فقط | Android SDK + JDK 17 |
| iOS فقط | macOS + Xcode 15+ + CocoaPods |

## التشغيل / Run

```bash
cd mobile
flutter pub get
flutter run            # على جهاز أو محاكٍ متصل
flutter run -d chrome  # تجربة سريعة على الويب (اختياري)
```

## البناء / Build

```bash
# أندرويد — حزمة APK للاختبار
flutter build apk --release

# أندرويد — حزمة AAB للنشر على Google Play
flutter build appbundle --release

# iOS — على macOS فقط
cd ios && pod install && cd ..
flutter build ios --release
# ثم افتح ios/Runner.xcconfig في Xcode ووقّع وارفع عبر Product > Archive
```

## البنية / Structure

```
mobile/
├── pubspec.yaml                  # الاسم، الإصدار 1.0.0+1، الاعتماديات
├── lib/
│   ├── main.dart                 # نقطة الدخول + شريط التنقل + بطاقة المهارة
│   ├── models/skill.dart         # نموذج المهارة + نص المطالبة الجاهز
│   ├── services/
│   │   ├── skills_repository.dart  # قراءة السجلّ المضمّن + بحث وتصفية
│   │   └── favorites_store.dart    # المفضّلة على الجهاز فقط
│   └── screens/
│       ├── browse_screen.dart       # بحث + تصفية حسب الفئة
│       ├── skill_detail_screen.dart # الوصف، الأمان، التغييرات، نسخ المطالبة
│       ├── favorites_screen.dart    # المفضّلة
│       └── settings_screen.dart     # المظهر + حول التطبيق
├── assets/registry.json          # نسخة مضمّنة من السجلّ (ملخّصات قصيرة أصلية)
├── android/                      # إعدادات أندرويد (com.abdfaith.skills)
└── ios/                          # إعدادات iOS (Runner، com.abdfaith.skills)
```

## تحديث المهارات / Updating the skills

1. حدّث المهارة في `skills/` وفي `site/registry.json` في جذر المشروع (حسب `VETTING.md`).
2. انسخ الحقول الجديدة (الاسم، الوصف المختصر، الفئة، الإصدار) إلى `mobile/assets/registry.json` — **ملخّصات قصيرة فقط، ولا تنسخ نص `SKILL.md` كاملاً**.
3. أعد البناء. لا حاجة لتغيير أي كود ما لم تتغيّر بنية السجلّ.

## ملاحظات الأمان / Security notes

- التطبيق لا يطلب أي إذن شبكة على أندرويد (لا يوجد `INTERNET` في `AndroidManifest.xml`)، ولا يجمع أي بيانات.
- لا توجد مفاتيح API أو كلمات مرور في الكود. لا تُدخل بيانات حساسة في أي مطالبة تنسخها.
- كل مهارة مفحوصة قبل إدراجها؛ راجع `VETTING.md` وملف `SECURITY.md` لكل مهارة في المستودع.

## الترخيص / License

MIT — © 2026 Abd Faith (abdfaith85).

