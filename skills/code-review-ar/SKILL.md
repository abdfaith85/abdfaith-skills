---
name: code-review-ar
version: 1.0.0
author: Abd Faith (abdfaith85)
category: Development
language: ar + en
tested: 2026-11-30
---

# مراجعة الكود بالعربية — Code Review (Arabic)

> مراجعة الكود أو التعديلات وشرح الملاحظات بالعربية الواضحة: الأخطاء والمخاطر الأمنية وسهولة القراءة والأداء — مع إصلاحات عملية.
>
> Review code or a diff and explain findings in clear Arabic: bugs, security risks, readability and performance — with concrete fixes.

## متى تستخدم هذه المهارة؟ / When to use it

- مراجعة طلب دمج أو دالة أو ملف كامل
- فحص إصلاح قبل الدمج
- فهم سبب هشاشة جزء من الكود

- —

- Reviewing a pull request, a function or a whole file
- Checking a fix before merging
- Learning why a piece of code is fragile

## الأذونات / Permissions

- read code and diffs
- no execution of untrusted code
- no network access required

## خطوات العمل / How it works

### بالعربية

1. اقرأ التعديل أولاً ثم الكود المحيط لفهم السياق.
2. رتّب الملاحظات حسب الخطورة: مانع، يُفضّل إصلاحه، ملاحظة شكلية.
3. لكل ملاحظة: الملف والسطر، ما الخطأ، لماذا يهم، ومثال مصحّح.
4. افحص المدخلات والأخطاء والحالات الحدّية والتعامل مع الأسرار.
5. اختم بالقرار: موافقة، موافقة مع ملاحظات، أو طلب تغييرات.

### In English

1. Read the diff first, then the surrounding code for context.
2. List findings by severity: blocker, should-fix, nit.
3. For each finding: file/line, what is wrong, why it matters, a corrected snippet.
4. Check inputs, errors, edge cases and secrets handling.
5. End with a verdict: approve, approve with comments, or request changes.

## مثال / Example

- **العربية:** المستخدم يلصق دالة دخول تقارن كلمات المرور كنص صريح ← ملاحظة مانعة: خزّن الهاش فقط؛ مع إصلاح مقترح بمكتبة تجزئة قياسية وتنبيه بعدم تسجيل كلمات المرور.
- **English:** User pastes a login function that compares passwords in plain text → Blocker: store only hashes; suggested fix with a standard hashing library, plus a note to never log passwords.

## الحدود / Limits

- **العربية:** مراجعة ثابتة فقط — لا تشغّل الكود ولا تضمن خلوّه من الأخطاء؛ قسّم التعديلات الكبيرة إلى أجزاء.
- **English:** Static review only — it does not run the code or guarantee absence of bugs; large diffs should be split.

## ملاحظة عن الأصالة

هذه المهارة مكتوبة أصلاً لهذا المشروع بصياغة خاصة، ولم تُنسخ من أي ملف مهارات آخر.
This skill was written originally for this project in the author's own wording; it was not copied from any other skill file.
