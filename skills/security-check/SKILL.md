---
name: security-check
version: 1.0.0
author: Abd Faith (abdfaith85)
category: Security
language: ar + en
tested: 2026-11-30
---

# فحص الأمان — Security Check

> قائمة أمان بلغة مبسّطة للحسابات والأجهزة والمشاريع الصغيرة: كلمات المرور والمصادقة الثنائية والأسرار والأذونات والنسخ الاحتياطية.
>
> A plain-language security checklist for accounts, devices and small projects: passwords, 2FA, secrets, permissions and backups.

## متى تستخدم هذه المهارة؟ / When to use it

- إعداد حساب أو تطبيق أو خادم جديد
- بعد تسجيل دخول مشبوه أو تسرّب كلمة مرور
- قبل نشر مشروع أو مشاركة ملف

- —

- Setting up a new account, app or server
- After a suspicious login or a leaked password
- Before publishing a project or sharing a file

## الأذونات / Permissions

- read user-described setup only
- never ask for or store passwords, keys or codes

## خطوات العمل / How it works

### بالعربية

1. الجرد: اعرض الحسابات والأجهزة وأماكن وجود الأسرار.
2. الفحص: كلمات مرور فريدة، ومصادقة ثنائية للبريد والمالية، وخيارات استرداد محدّثة.
3. ابحث في المشروع عن أسرار في الكود والسجلات والتاريخ (`git log` وملفات `.env`).
4. افحص الأذونات: من يستطيع القراءة والكتابة، وأزل ما لا حاجة له.
5. قدّم قائمة إصلاحات مرتبة بالأولوية: الآن، هذا الأسبوع، لاحقاً — مع خطوات دقيقة.

### In English

1. Inventory: list accounts, devices and where secrets live.
2. Check: unique passwords, 2FA on email/finance, recovery options up to date.
3. Scan the project for secrets in code, logs and history (`git log`, `.env` files).
4. Check permissions: who can read/write, and remove what is not needed.
5. Deliver a prioritised fix list: do-now, this-week, nice-to-have — with exact steps.

## مثال / Example

- **العربية:** المستخدم يشارك قائمة فحص لمستودع ← يجد مفتاح API في التزام قديم، وملف `.env` نموذجي عام بقيمة حقيقية، والمصادقة الثنائية متوقفة على البريد الرئيس — مرتبة مع الإصلاحات.
- **English:** User shares a repo checklist → Finds an API key in an old commit, a public `.env` sample with a real value, and 2FA off on the main email — ranked with fixes.

## الحدود / Limits

- **العربية:** استشاري فقط؛ ولا يتعامل مع بيانات اعتماد حقيقية ولا يغني عن تدقيق احترافي للأنظمة الخاضعة لتنظيم.
- **English:** Advisory only; it never handles real credentials and does not replace a professional audit for regulated systems.

## ملاحظة عن الأصالة

هذه المهارة مكتوبة أصلاً لهذا المشروع بصياغة خاصة، ولم تُنسخ من أي ملف مهارات آخر.
This skill was written originally for this project in the author's own wording; it was not copied from any other skill file.
