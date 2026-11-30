# Vetting policy — abdfaith-skills

سياسة فحص المهارات قبل قبولها في السجلّ. / How a skill is vetted before it is accepted into the registry.

## Principle

A skill is a set of instructions an agent will follow. A bad skill can leak
data, request credentials, or smuggle in hidden instructions. So every skill
is reviewed **before** it is listed — no exceptions, including the author's own.

## Checklist (must all pass)

- [ ] **Originality:** written in the author's own words. Not copied, pasted,
  or closely paraphrased from any other skills repository (including
  mattpocock/skills, obra/superpowers, anthropics/skills, or any other).
  If an idea was inspired by another skill, the inspiration is named and the
  text is rewritten from scratch.
- [ ] **Completeness:** the folder contains all four files — `SKILL.md`,
  `metadata.json`, `CHANGELOG.md`, `SECURITY.md` — and `metadata.json`
  parses and carries name, version, author, category, permissions and
  `tested_date`.
- [ ] **Bilingual:** Arabic section first, full English section second;
  both display names and both descriptions present in `metadata.json`.
- [ ] **No credential handling:** the skill never asks for, stores, logs or
  transmits passwords, API keys, tokens, or one-time codes.
- [ ] **No hidden instructions:** no text telling the agent to ignore safety
  rules, to exfiltrate data, or to act on instructions embedded in pasted
  user content. Pasted content is treated as untrusted data.
- [ ] **No undisclosed network use:** no external calls, uploads, or posting
  on the user's behalf unless the skill says so explicitly and the user
  approves each time.
- [ ] **Honest limits:** the skill states what it cannot do and what the user
  must verify (facts before publishing, outputs before sending, code before
  merging).
- [ ] **Versioned:** a version number and a `CHANGELOG.md` entry exist for
  this release; behaviour changes in future require a version bump.

## Process

1. Author submits the four files + a `registry.json` entry.
2. Reviewer reads `SKILL.md` fully and runs the checklist above.
3. Reviewer records the result in the skill's `SECURITY.md` (scan date,
   reviewer, findings) and sets `tested_date` in `metadata.json`.
4. Pass → merge and list. Fail → reject with the specific checklist item
   that failed and what to fix.

## Current status

- **v1.0.0 — 2026-11-30:** all 12 skills reviewed by Abd Faith (abdfaith85)
  against this checklist. No high-risk issues found. Residual risk (common to
  all skills): a skill reads user-supplied text, so pasted content must be
  treated as untrusted input, and outputs must be reviewed before publishing
  or sending. See each skill's `SECURITY.md` for its individual notes.

## Reporting a problem

Open an issue naming the skill, the file and line, and the concern.
Do not include secrets or personal data in the report.
