---
name: api-testing
version: 1.0.0
author: Abd Faith (abdfaith85)
category: Development
language: ar + en
tested: 2026-11-30
---

# اختبار واجهات API — API Testing

> اختبار واجهة API بمنهجية: المسار السعيد والأخطاء والمصادقة والترقيم والحدود — مع أمثلة curl جاهزة وجدول نجاح/فشل واضح.
>
> Test an API methodically: happy path, errors, auth, pagination and limits — with ready curl examples and a clear pass/fail table.

## متى تستخدم هذه المهارة؟ / When to use it

- فحص نقطة نهاية جديدة قبل دمجها
- تشخيص استجابة 4xx/5xx
- توثيق ما تعيده واجهة API فعلياً

- —

- Checking a new endpoint before integrating it
- Debugging a 4xx/5xx response
- Documenting what an API actually returns

## الأذونات / Permissions

- read API docs and user-supplied endpoints
- suggest test requests only — run them only on user-approved test endpoints

## خطوات العمل / How it works

### بالعربية

1. سجّل الرابط الأساسي وطريقة المصادقة ونقطة النهاية والطريقة بدقة.
2. اختبر المسار السعيد أولاً؛ واحفظ الطلب والاستجابة الحقيقيين.
3. اختبر الأخطاء: مصادقة خاطئة، حقل مفقود، نوع خاطئ، معرّف غير موجود.
4. اختبر الترقيم والمرشّحات وحدود المعدّل والحمولات الكبيرة.
5. قدّم جدولاً: الحالة ← المتوقع ← الفعلي ← ناجح/فاشل، مع مثال أدنى لإعادة إنتاج الفشل.

### In English

1. Record base URL, auth method and the exact endpoint + method.
2. Test happy path first; save the real request and response.
3. Test errors: bad auth, missing field, wrong type, not-found id.
4. Test pagination, filters, rate limits and large payloads.
5. Report a table: case → expected → actual → pass/fail, plus a minimal reproduction for failures.

## مثال / Example

- **العربية:** GET /users?page=2 ← المسار السعيد يعيد 20 مستخدماً؛ والرمز المفقود يعيد 401 برسالة واضحة؛ والصفحة 999 تعيد قائمة فارغة لا خطأ — وتُسجَّل كسؤال تصميمي.
- **English:** GET /users?page=2 → Happy path returns 20 users; missing token returns 401 with a clear message; page=999 returns an empty list, not an error — noted as a design question.

## الحدود / Limits

- **العربية:** لا يختبر نقاط إنتاج ببيانات مستخدمين حقيقية أو بطرق مدمّرة دون موافقة صريحة ونسخة احتياطية.
- **English:** Never test production endpoints with real user data or destructive methods without explicit approval and a backup.

## ملاحظة عن الأصالة

هذه المهارة مكتوبة أصلاً لهذا المشروع بصياغة خاصة، ولم تُنسخ من أي ملف مهارات آخر.
This skill was written originally for this project in the author's own wording; it was not copied from any other skill file.
