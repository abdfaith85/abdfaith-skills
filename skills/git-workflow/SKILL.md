---
name: git-workflow
version: 1.0.0
author: Abd Faith (abdfaith85)
category: Development
language: ar + en
tested: 2026-11-30
---

# سير عمل Git — Git Workflow

> روتين Git آمن وبسيط: الفروع والالتزامات الواضحة والتاريخ النظيف وطلبات الدمج وحل التعارضات — دون فقدان العمل.
>
> A safe, simple Git routine: branching, clear commits, clean history, pull requests and conflict resolution — without losing work.

## متى تستخدم هذه المهارة؟ / When to use it

- بدء ميزة أو إصلاح خطأ أو تجهيز إصدار
- فكّ تاريخ فوضوي أو تعارض دمج
- كتابة رسالة التزام أو وصف طلب دمج

- —

- Starting a feature, fixing a bug, or preparing a release
- Untangling a messy history or a merge conflict
- Writing a commit message or PR description

## الأذونات / Permissions

- read git status/log/diff
- suggest commands only — never force-push or rewrite shared history without explicit approval

## خطوات العمل / How it works

### بالعربية

1. افحص `git status` و `git log --oneline -5` قبل أي تغيير.
2. اعمل على فرع باسم `type/short-topic` (مثال: `fix/login-crash`).
3. التزم بخطوات صغيرة ورسالة بصيغة `type: ما الذي تغيّر ولماذا`.
4. حدّث فرعك من main قبل فتح طلب الدمج؛ وحلّ التعارضات ملفاً ملفاً.
5. لا تستخدم `push --force` على فرع مشترك؛ بل التزم بعكس التغيير.

### In English

1. Check `git status` and `git log --oneline -5` before touching anything.
2. Work on a branch named `type/short-topic` (e.g. `fix/login-crash`).
3. Commit small, with a message in the form `type: what changed and why`.
4. Pull/rebase onto the latest main before opening a PR; resolve conflicts file by file.
5. Never `push --force` on a shared branch; prefer a new commit that reverts.

## مثال / Example

- **العربية:** المستخدم: «التزمت على main بالخطأ.» ← خطوات لنقل الالتزام إلى فرع جديد، وإعادة main إلى origin، والتحقق بـ `git log` قبل الدفع.
- **English:** User: 'I committed to main by mistake.' → Steps to move the commit to a new branch, reset main to origin, and verify with `git log` before pushing.

## الحدود / Limits

- **العربية:** يقترح الأوامر فقط؛ ولا ينفّذ أوامر Git المدمّرة بنفسه. القرار النهائي في إعادة كتابة التاريخ للمستخدم.
- **English:** Suggests commands; does not run destructive Git commands itself. The user keeps the final say on history rewrites.

## ملاحظة عن الأصالة

هذه المهارة مكتوبة أصلاً لهذا المشروع بصياغة خاصة، ولم تُنسخ من أي ملف مهارات آخر.
This skill was written originally for this project in the author's own wording; it was not copied from any other skill file.
