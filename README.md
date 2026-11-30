# مهارات عبد الإيمان — Abdfaith Skills

> سوق مهارات موثّقة ومختبَرة لوكلاء الذكاء الاصطناعي، بالعربية أولاً — مع حزمة مهارات عربية أصلية.
>
> A verified, versioned marketplace of agent skills — Arabic-first — with an original Arabic skills pack.

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Skills: 12](https://img.shields.io/badge/Skills-12-blue.svg)](site/registry.json)
[![Language: العربية + English](https://img.shields.io/badge/Language-العربية%20%2B%20English-orange.svg)](site/index.html)
[![Tested: 2026-11-30](https://img.shields.io/badge/Tested-2026--11--30-success.svg)](VETTING.md)

---

## ما هذا المشروع؟ / What is this?

**abdfaith-skills** هو سجلّ (registry) صغير وموثوق لمهارات وكلاء الذكاء الاصطناعي، مكتوب أصلاً لهذا المشروع — لا نسخ فيه من مستودعات مهارات أخرى.

كل مهارة هي مجلد مستقل يحتوي على:

| الملف | ما فيه |
|---|---|
| `SKILL.md` | الدليل الكامل — بالعربية أولاً ثم الإنجليزية: متى تُستخدم، الخطوات، مثال، الحدود |
| `metadata.json` | الاسم، الإصدار، المؤلف، الفئة، الأذونات، تاريخ الاختبار |
| `CHANGELOG.md` | سجل التغييرات لكل إصدار |
| `SECURITY.md` | ملاحظات فحص الأمان: ما الذي فُحص، وما المخاطر المتبقية |

**Abdfaith Skills** is a small, trusted registry of agent skills, written originally for this project — nothing copied from other skills repositories.

Each skill is a self-contained folder with a bilingual guide (`SKILL.md`), machine-readable metadata (`metadata.json`), a changelog, and security scan notes (`SECURITY.md`).

---

## لماذا هو أفضل؟ / Why better?

معظم مجموعات المهارات المنتشرة اليوم تعاني من ثلاث مشكلات: نصوص منسوخة دون مصدر، ولا إصدارات، ولا فحص أمان. هذا المشروع يعالج الثلاث:

| المشكلة الشائعة | ما نفعله هنا |
|---|---|
| مهارات منسوخة دون تحقق | كل مهارة مكتوبة بصياغة أصلية، وموقّعة باسم المؤلف، وتاريخ الاختبار مسجّل في `metadata.json` |
| لا إصدارات ولا سجل تغييرات | كل مهارة لها رقم إصدار (`1.0.0`) وملف `CHANGELOG.md` يوثّق كل تغيير |
| لا فحص أمان | كل مهارة تحمل ملف `SECURITY.md`: ما الذي فُحص، والأذونات، والمخاطر المتبقية، وكيفية الإبلاغ |
| إنجليزية فقط | العربية أولاً: كل مهارة تبدأ بالعربية، مع دليل إنجليزي كامل — لأن معظم المستخدمين العرب لا يجدون مهارات بلغتهم |
| سجلّ مبهم | `site/registry.json` ملف واحد تقرؤه الآلة والإنسان، وموقع ثابت `site/index.html` للبحث والتصفية دون خادم |

Most skill collections today suffer from three problems: copied text with no provenance, no versions, and no security review. This project fixes all three — original wording, semantic versioning with changelogs, a security note per skill, Arabic-first bilingual guides, and a single machine-readable registry with a static searchable site (no server needed).

---

## المهارات (12) / Skills (12)

| # | المهارة | الفئة | الوصف المختصر |
|---|---|---|---|
| 1 | `arabic-writing` — الكتابة بالعربية | Writing | كتابة فصحى واضحة وطبيعية للمقالات والمنشورات والرسائل |
| 2 | `code-review-ar` — مراجعة الكود بالعربية | Development | مراجعة الكود وشرح الملاحظات بالعربية مع إصلاحات عملية |
| 3 | `git-workflow` — سير عمل Git | Development | فروع والتزامات نظيفة وطلبات دمج وحل تعارضات بأمان |
| 4 | `pdf-summary-ar` — تلخيص PDF بالعربية | Documents | ملخّص عربي أمين مع الأرقام والصفحات، دون اختراع حقائق |
| 5 | `youtube-script-ar` — سيناريو يوتيوب بالعربية | Content | سيناريوهات تجذب في 5 ثوانٍ، مع التحقق من الحقائق أولاً |
| 6 | `social-post-ar` — منشور تواصل بالعربية | Content | منشور واحد مكيّف لإكس وإنستغرام وفيسبوك ولينكدإن |
| 7 | `spreadsheet-helper` — مساعد الجداول | Productivity | صيغ وجداول نظيفة وميزانيات، بشرح عربي مبسّط |
| 8 | `security-check` — فحص الأمان | Security | قائمة أمان للحسابات والأجهزة والمشاريع بلغة مبسّطة |
| 9 | `api-testing` — اختبار واجهات API | Development | اختبار منهجي: المسار السعيد والأخطاء والمصادقة والحدود |
| 10 | `daily-planner-ar` — المخطط اليومي بالعربية | Productivity | خطة يوم واقعية: أهم 3 أولويات وكتل زمنية ومراجعة ختامية |
| 11 | `email-drafting-ar` — صياغة البريد بالعربية | Communication | رسائل بريد احترافية رسمية أو ودودة أو للمتابعة |
| 12 | `prompt-crafting-ar` — صياغة المطالبات بالعربية | AI | تحويل الطلب الغامض إلى مطالبة دقيقة قابلة لإعادة الاستخدام |

تصفّحها في الموقع: افتح `site/index.html` في المتصفح — بحث وتصفية حسب الفئة، دون خادم.

Browse them in the site: open `site/index.html` in a browser — search and filter by category, no server needed.

---

## كيف تستخدمها؟ / How to use

### 1. تصفّح السجلّ / Browse the registry

```bash
# افتح الموقع الثابت في المتصفح (لا حاجة لخادم)
open site/index.html        # macOS
xdg-open site/index.html    # Linux
# أو اقرأ السجلّ مباشرة:
cat site/registry.json
```

### 2. اقرأ مهارة / Read a skill

```bash
cat skills/arabic-writing/SKILL.md
cat skills/arabic-writing/metadata.json
```

### 3. استخدمها مع وكيلك / Use it with your agent

انسخ مجلد المهارة إلى مجلد مهارات وكيلك، أو أرفق `SKILL.md` في محادثتك، أو أشر إليه في تعليمات مشروعك. مثال:

> «اتّبع مهارة `youtube-script-ar` في `skills/youtube-script-ar/SKILL.md` لكتابة سيناريو هذا الفيديو.»

Copy the skill folder into your agent's skills directory, attach its `SKILL.md` to a conversation, or reference it in your project instructions.

### 4. تحقق قبل الاعتماد / Verify before trusting

- اقرأ `SECURITY.md` للمهارة قبل استخدامها في بيانات حساسة.
- تحقق من `tested_date` في `metadata.json` — المهارات هنا مختبَرة بتاريخ 2026-11-30.
- راجع المخرجات قبل النشر أو الإرسال؛ المهارة تساعدك ولا تنوب عن حكمك.

---

## سياسة المساهمة والفحص / Contribution & vetting policy

نرحّب بالمساهمات — بشرط واحد لا يُستثنى منه: **كل مهارة يجب أن تكون أصلية وموثّقة ومفحوصة.**

1. **الأصالة أولاً:** اكتب المهارة بصياغتك الخاصة. لا تنسخ ملفات مهارات من مستودعات أخرى (مثل mattpocock/skills أو obra/superpowers أو anthropics/skills أو غيرها)، ولا تلخّصها حرفياً. إن استلهمت فكرة، اذكر مصدر الإلهام واكتب المحتوى من جديد.
2. **العربية أولاً:** كل مهارة جديدة تبدأ بالعربية، مع قسم إنجليزي كامل.
3. **الملفات الأربعة إلزامية:** `SKILL.md` + `metadata.json` + `CHANGELOG.md` + `SECURITY.md` — لا تُقبل مهارة ناقصة.
4. **أذونات صريحة:** اذكر في `metadata.json` ما تقرؤه المهارة وما لا تفعله (لا كلمات مرور، لا إرسال دون موافقة، لا تنفيذ كود غير موثوق).
5. **الفحص قبل الدمج:** يراجع المشرف النص بحثاً عن: تعليمات مخفية، طلب بيانات اعتماد، اتصالات خارجية غير معلنة، وادّعاءات غير موثّقة. أي مهارة تفشل الفحص تُرفض مع سبب مكتوب.
6. **الإصدارات:** أي تغيير في السلوك يرفع رقم الإصدار ويُسجَّل في `CHANGELOG.md`.

Contributions are welcome under one non-negotiable rule: **every skill must be original, documented, and reviewed.** Write it in your own words (never copy skill files from other repos), Arabic-first with a full English section, ship all four files, declare permissions explicitly, and pass the security review in `VETTING.md` before merging. See [VETTING.md](VETTING.md) for the checklist.

---

## خارطة الطريق / Roadmap

- **v1.0 (الآن):** 12 مهارة أصلية + سجلّ JSON + موقع ثابت للبحث والتصفية.
- **v1.1:** تقييمات المستخدمين (نجوم + ملاحظات) في `registry.json`، وصفحة تفاصيل لكل مهارة في الموقع.
- **v1.2:** مهارات جديدة حسب الطلب: ترجمة، جدولة اجتماعات، مراجعة عقود — تُقترح عبر Issues.
- **v2.0:** اختبارات آلية للسجلّ (التحقق من صحة `metadata.json` واكتمال الملفات الأربعة) تعمل عند كل تغيير.

---

## الترخيص / License

MIT — © 2026 Abd Faith (abdfaith85). انظر [LICENSE](LICENSE).

## البنية / Architecture

انظر [ARCHITECTURE.md](ARCHITECTURE.md) و [VETTING.md](VETTING.md).
