# Architecture — abdfaith-skills

## Layout

```
abdfaith-skills/
├── README.md            # Arabic-first project readme
├── LICENSE              # MIT, © 2026 Abd Faith (abdfaith85)
├── .gitignore
├── ARCHITECTURE.md      # this file
├── VETTING.md           # vetting policy + checklist
├── skills/              # one folder per skill
│   └── <skill-slug>/
│       ├── SKILL.md        # bilingual guide (Arabic first, then English)
│       ├── metadata.json   # name, version, author, category, permissions, tested_date
│       ├── CHANGELOG.md    # version history
│       └── SECURITY.md     # security scan notes
└── site/                # static registry site (no server, no build step)
    ├── index.html       # search + filter UI (loads registry.json)
    ├── styles.css       # all styling
    └── registry.json    # single source of truth for the site
```

## Design decisions

1. **One folder per skill, four files, no exceptions.** A skill is incomplete
   without its guide, metadata, changelog and security note. This makes
   vetting mechanical: a script can check that all four files exist and that
   `metadata.json` parses and carries the required fields.
2. **Single source of truth: `site/registry.json`.** The site never hard-codes
   skill data; `index.html` fetches `registry.json` at load and renders from
   it. The README table is the human mirror of the same data. When a skill is
   added, update `registry.json` once and both surfaces follow.
3. **Static site, zero dependencies.** No framework, no build step, no
   external CDN. Open `site/index.html` from disk and it works (search and
   category filter run in plain JavaScript). This keeps the registry usable
   offline and auditable by reading two small files.
4. **Arabic-first, English-second.** Every `SKILL.md` opens in Arabic and
   carries a full English section; `metadata.json` carries both display names
   and descriptions. The site defaults to Arabic (RTL) with an English toggle.
5. **Original wording by policy.** No skill text is copied from other skills
   repositories. Vetting (see `VETTING.md`) checks for copied content,
   hidden instructions, credential requests and undisclosed network calls.

## Adding a skill

1. Create `skills/<slug>/` with the four files (copy any existing skill as a
   template, then rewrite all content in your own words).
2. Bump nothing else: add one entry to `site/registry.json` and one row to
   the README table.
3. Run the checks in `VETTING.md` and record `tested_date` in
   `metadata.json`.

## Future work

- A tiny validation script (JSON schema check for `metadata.json` + a
  four-files completeness check) to run on every change.
- Per-skill detail pages generated from `registry.json`.
- User ratings stored in `registry.json` once a review process exists.
