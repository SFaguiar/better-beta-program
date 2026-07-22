# Reference snapshot policy

Governs how `_reference/` is populated and maintained. Read alongside
`docs/LEGAL_AND_LICENSE_POLICY.md` and `docs/ETHICS_AND_SCOPE.md`, which take
precedence over anything here.

## When to clone

Clone a full repository when:
- It is public source code or a wiki you will read repeatedly to answer
  "what does X actually do/say" questions, **and**
- Its license permits local, non-redistributed reference use (in practice:
  any OSI-approved permissive license, CC0, or MIT/Apache-2.0-family; treat
  anything else — including "no license file", `NOASSERTION`, or a
  `NonCommercial`/`ShareAlike` clause — as requiring the pause below), **and**
- A specific commit/tag can be identified that corresponds to the version
  this project actually depends on (or, for exploratory/development
  tracking, is clearly labeled as such and never cited for current
  behavior).

## When to only index (not clone)

- The source has no clonable repository (a documentation site without a git
  mirror, a forum post, a wiki page you only need once).
- The full repository is disproportionately large relative to what's
  needed (example encountered in this corpus: `gradle/gradle`, a
  multi-hundred-MB build-engine monorepo, when only its published user-guide
  pages for one pinned version are needed — indexed by URL instead).
- The license is unclear or restrictive enough to warrant a pause (see
  below) and no decision has been made yet.

In all of these cases, record: URL, title, date accessed, purpose, a short
original summary (never the full page), and whether code-level confirmation
is still required — see `TECHNICAL_RESEARCH_PROTOCOL.md`.

## When to pin a commit vs. track a branch

- **Pin a commit** (via a dedicated worktree or clone, never the
  general-purpose checkout) whenever the reference is cited as the
  authoritative source for the *exact version this project depends on*.
  Pinned checkouts are never fast-forwarded or reset — if the pinned
  dependency version changes, add a **new** worktree/clone at the new ref
  and update the index; do not move the old one until the index no longer
  points to it.
- **Track a branch** only for exploratory/"what's coming next" checkouts,
  and label them clearly (`CONCEITUAL APENAS` or `development tracking` in
  `TECHNICAL_REFERENCE_INDEX.md`) so they are never mistaken for the pinned
  reference. Never cite a branch-tracking checkout as proof of current
  behavior without first confirming, via `git merge-base --is-ancestor` or
  equivalent, that it actually contains the pinned commit — this project
  found a real case (`_reference/stationapi` on `develop`) where it did not.

## Never use a moving branch as a substitute for a release you can locate

If a project publishes tagged releases, use the tag. If a project's branch
naming does not obviously correspond to its published artifact version
(found in this corpus: `babric-loom-plugin`'s branches are named by plugin
version line, e.g. `dev/1.10`, not by Minecraft version), verify the
correspondence by reading the branch's own build metadata
(`build.gradle`/`gradle.properties`) before trusting a branch name — do not
guess from the name alone.

## How to avoid duplicating an existing checkout

Before cloning anything, audit `_reference/` first (run
`better-beta-program/tools/audit-reference-corpus.ps1`, or inspect manually)
and check `TECHNICAL_REFERENCE_INDEX.md`. If a suitable checkout already
exists at the right commit, do not clone again. If a checkout exists but at
the wrong ref:

1. **Do not** `git reset`, `git checkout -f`, or otherwise mutate the
   existing checkout in place.
2. Add a new `git worktree` (same repository, sharing the object store — the
   pattern used throughout this corpus, e.g.
   `_reference/platform/stationapi-release`) when the correct ref exists in
   the same repository's history.
3. If a genuinely separate repository is needed, clone it to a new path;
   never overwrite the old one.
4. Update `TECHNICAL_REFERENCE_INDEX.md` and `REFERENCE_MANIFEST.md` to make
   the new path canonical and the old one explicitly labeled as
   non-authoritative for current behavior.

## How to mark a source superseded

Update its entry's `Estado` field to `SUPERSEDED`, state what replaced it,
and leave the checkout in place until a separate, explicit cleanup pass
removes it — supersession and deletion are two different actions, never
combined silently.

## Keeping proprietary/non-redistributable material out of Git

- `_reference/local-generated/` never enters any Git repository, including
  as a `_reference`-local one — nothing under it is ever `git add`-ed
  anywhere. It holds locally generated Minecraft-mapped sources, bytecode
  dumps, dependency reports, and Javadocs, all of which either derive from
  Mojang-owned material or are pure local build output with no
  redistribution value.
- Neither `better-beta-program` nor `minecraft-b1.7.3-harvester` (the two
  Git repositories of this program) ever contain a copy of anything under
  `_reference/` — they only reference it by path and by the index documents.
- Before adding anything to `_reference/`, confirm it is not a Minecraft
  JAR, a decompiled vanilla source tree, a Mojang asset, a Gradle cache, or
  MultiMC instance/account data (see `docs/SECURITY_POLICY.md` section 7 and
  `docs/LEGAL_AND_LICENSE_POLICY.md` section 4).

## Updating without discarding history

Re-running the acquisition process later should be idempotent: re-audit
first, only add what's missing or newly out of date, never blanket
re-clone. Each acquisition pass gets its own worklog entry (see
`docs/worklog/2026-07-16-technical-reference-corpus.md` for the template),
not a rewrite of the previous one.
