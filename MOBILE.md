# نسختا الجوال — Mobile versions (Android & iOS)

> تطبيق Flutter واحد في `mobile/` يبني نسختي أندرويد و iOS من سوق مهارات عبد الإيمان.
>
> One Flutter app in `mobile/` builds both the Android and iOS versions of the Abdfaith Skills marketplace.

## ما الموجود؟ / What exists

| العنصر | المسار |
|---|---|
| تطبيق Flutter | `mobile/` |
| نقطة الدخول والتنقل | `mobile/lib/main.dart` |
| نموذج المهارة | `mobile/lib/models/skill.dart` |
| قراءة السجلّ والبحث | `mobile/lib/services/skills_repository.dart` |
| المفضّلة (على الجهاز) | `mobile/lib/services/favorites_store.dart` |
| شاشة التصفح | `mobile/lib/screens/browse_screen.dart` |
| صفحة التفاصيل | `mobile/lib/screens/skill_detail_screen.dart` |
| شاشة المفضّلة | `mobile/lib/screens/favorites_screen.dart` |
| شاشة الإعدادات | `mobile/lib/screens/settings_screen.dart` |
| السجلّ المضمّن | `mobile/assets/registry.json` |
| إعدادات أندرويد | `mobile/android/` — الحزمة `com.abdfaith.skills` |
| إعدادات iOS | `mobile/ios/` — الحزمة `com.abdfaith.skills` |
| دليل التطبيق | `mobile/README.md` (عربي أولاً ثم إنجليزي) |

## المتطلبات / Requirements

- **Flutter SDK ‏3.22+** مع Dart ‏3.4+ (للمنصتين).
- **أندرويد:** Android SDK + JDK 17. يعمل على Linux و macOS و Windows.
- **iOS:** macOS فقط + Xcode 15+ + CocoaPods (`pod install` داخل `mobile/ios/`).
- لا حاجة لأي حساب أو خادم أو مفتاح API: التطبيق يعمل دون إنترنت.

## التشغيل / Run

```bash
cd mobile
flutter pub get
flutter run                 # جهاز / محاكٍ متصل
flutter devices             # لعرض الأجهزة المتاحة
```

## البناء / Build

### أندرويد (Android)

```bash
cd mobile
flutter build apk --release        # ملف APK: build/app/outputs/flutter-apk/app-release.apk
flutter build appbundle --release  # ملف AAB للنشر على Google Play
```

### iOS (على macOS فقط)

```bash
cd mobile
flutter pub get
cd ios && pod install && cd ..
flutter build ios --release
# ثم في Xcode: افتح ios/Runner.xcworkspace، اختر فريق التوقيع،
# ثم Product > Archive للرفع إلى App Store Connect.
```

## تطابق الميزات / Feature parity

نفس المهارات الـ12 في المنصتين وفي الموقع الثابت (`site/registry.json`)، ونفس البيانات:

| # | المهارة | الفئة | الإصدار |
|---|---|---|---|
| 1 | arabic-writing — الكتابة بالعربية | Writing / الكتابة | 1.0.0 |
| 2 | code-review-ar — مراجعة الكود بالعربية | Development / التطوير | 1.0.0 |
| 3 | git-workflow — سير عمل Git | Development / التطوير | 1.0.0 |
| 4 | pdf-summary-ar — تلخيص PDF بالعربية | Documents / المستندات | 1.0.0 |
| 5 | youtube-script-ar — سيناريو يوتيوب بالعربية | Content / المحتوى | 1.0.0 |
| 6 | social-post-ar — منشور تواصل بالعربية | Content / المحتوى | 1.0.0 |
| 7 | spreadsheet-helper — مساعد الجداول | Productivity / الإنتاجية | 1.0.0 |
| 8 | security-check — فحص الأمان | Security / الأمان | 1.0.0 |
| 9 | api-testing — اختبار واجهات API | Development / التطوير | 1.0.0 |
| 10 | daily-planner-ar — المخطط اليومي بالعربية | Productivity / الإنتاجية | 1.0.0 |
| 11 | email-drafting-ar — صياغة البريد بالعربية | Communication / التواصل | 1.0.0 |
| 12 | prompt-crafting-ar — صياغة المطالبات بالعربية | AI / الذكاء الاصطناعي | 1.0.0 |

نفس الميزات في المنصتين: بحث، تصفية حسب الفئة، صفحة تفاصيل (وصف، إصدار، ملاحظة أمان، ملخّص تغييرات، زر نسخ مطالبة)، مفضّلة محفوظة على الجهاز، وإعدادات المظهر.

## العربية أولاً و RTL / Arabic-first & RTL

- لغة الواجهة الافتراضية هي العربية (`Locale('ar')`)، مع الإنجليزية لغة ثانية، ودعم `flutter_localizations` للاتجاه من اليمين إلى اليسار.
- `AndroidManifest.xml` يضبط `android:supportsRtl="true"`، و `Info.plist` في iOS يضبط `CFBundleDevelopmentRegion` على `ar` مع `CFBundleLocalizations` ‏(ar, en).
- الأسماء والوصف بالعربية أولاً في كل شاشة، مع الاسم الإنجليزي والمعرّف (مثل `arabic-writing`) تحتهما.

## كيف يُحدَّث السجلّ في التطبيق؟ / Keeping the bundled registry in sync

- `mobile/assets/registry.json` نسخة مضمّنة قصيرة من `site/registry.json`: لكل مهارة المعرّف والاسم العربي والإنجليزي وملخّص قصير أصلي والفئة والإصدار وتاريخ الفحص وملخّص التغييرات وملاحظة الأمان.
- **لا يُنسخ نص `SKILL.md` كاملاً إلى التطبيق** — الملخّصات القصيرة فقط.
- عند إضافة مهارة أو رفع إصدار: حدّث `skills/` و `site/registry.json` أولاً (حسب `VETTING.md`)، ثم حدّث `mobile/assets/registry.json` بنفس الحقول، ثم أعد البناء.

## الأمان والخصوصية / Security & privacy

- لا يوجد إذن `INTERNET` في `AndroidManifest.xml`، ولا أي طلب شبكة في الكود؛ التطبيق يعمل دون إنترنت بالكامل.
- لا توجد مفاتيح API أو كلمات مرور أو بيانات اعتماد في الكود أو في الأصول.
- المفضّلة تُحفظ على الجهاز فقط عبر SharedPreferences، ولا تُرفع إلى أي مكان.
- زر «نسخ مطالبة» ينسخ نصاً عاماً يسمّي المهارة وإصدارها فقط — لا يضمّ أي بيانات حساسة.

## ملاحظات البناء / Build notes

- لم يُبنَ التطبيق أو يُفحص بـ `flutter analyze` على هذه الآلة، لأن Flutter SDK غير مثبّت هنا. البناء الأول يحتاج `flutter pub get` ثم `flutter build apk` أو `flutter build ios` على macOS.
- أيقونة iOS: ملف `Contents.json` في `AppIcon.appiconset` يحدّد الأحجام المطلوبة، لكن ملفات PNG نفسها غير مضمّنة — أضفها من Xcode عبر Asset Catalog قبل الأرشفة. أيقونة أندرويد مضمّنة كأيقونة تكيفية أصلية بسيطة (`res/mipmap-anydpi-v26/`).
- `mobile/ios/Runner.xcodeproj/project.pbxproj` ملف هيكلي مكتوب يدوياً لهذا المشروع؛ عند أول `flutter pub get` ناجح على macOS يمكن لـ Flutter توليد/تحديث ملفات Xcode المشتقة (`Generated.xcconfig` و `GeneratedPluginRegistrant`) تلقائياً.

