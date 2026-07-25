# 2026-07-25 — Harvester: public repository documentation cleanup

Status: **documentation-only cleanup**, authorized explicitly by the
repository owner (Samuel Aguiar) for this session specifically. No
functional code, tests, dependencies, version, or release/tag content
changed. Applies only to the current tree of `main`, after the `v1.0.0`
release — Git history is not rewritten, so every removed document remains
retrievable from prior commits.

## Objective

Reduce `minecraft-b1.7.3-harvester`'s public documentation from an
internal implementation/investigation/governance diary to a stable,
professional public project surface, while preserving every durable fact
either in this governance repository or in the repository's own Git
history.

## Documents removed or consolidated from the public tree

Removed (after confirming durable facts were already covered by
`CURRENT_STATE.md`/`NEXT_ACTIONS.md`/`OPEN_QUESTIONS.md`, or captured
below): `docs/PRE_RELEASE_HANDOFF.md`, `docs/test-evidence/` (3 files),
`docs/decisions/` (4 ADRs — clean lineage, public repository recreation,
Java 17 toolchain, ownership/0BSD authorization), `docs/LEGACY_CONTAINMENT.md`,
`docs/legacy/README.md`, `docs/PARITY_SPEC.md`.

Consolidated into a new `docs/DEVELOPMENT.md` (then removed as standalone
files): `docs/HOOKS.md`, `docs/COMPATIBILITY.md`, `docs/MIGRATION.md`,
`docs/TEST_PLAN.md`, plus the practical build-toolchain fact from ADR
0003 (Loom 1.10.5 chosen because 1.15.x/1.17.x require JVM 21).

Consolidated into a new `docs/PROVENANCE.md` and an expanded
`LICENSES/README.md` (then removed as standalone files):
`docs/LICENSE_AUDIT.md`, `docs/DEPENDENCIES.md`.

`docs/ARCHITECTURE.md` was rewritten from scratch against the current
codebase (previously a 1367-line multiplayer design/investigation diary
across three tranches) into a ~154-line current-state description.
`README.md`, `AGENTS.md`, `CLAUDE.md`, and `SECURITY.md` were trimmed or
rewritten for a public audience — `AGENTS.md`'s false "license remains
undecided" claim was corrected; `SECURITY.md` (previously a mislabeled
legacy-audit record, not an actual security policy) was rewritten as a
real vulnerability-reporting policy.

Public `docs/` after cleanup: `ARCHITECTURE.md`, `DEVELOPMENT.md`,
`PROVENANCE.md`.

## Facts not previously represented in governance

The following facts, unique to the removed files, were not found anywhere
in this governance repository (confirmed by targeted search before
removal) and are recorded here so they remain durable:

**Legacy containment (`docs/LEGACY_CONTAINMENT.md`)** — completed
2026-07-16, without force push or tag changes, on the legacy public
repository: removed the `Harvester.jar` release asset while preserving
the legacy repository's own `v1.0.0` release and tag; merged legacy pull
request `#1`; removed `PlayerControllerSP.java`, `MLProp.java`, and the
unsafe build script from the legacy default branch; added a provenance
notice and prohibited-content guard to the legacy branch; removed the
short remediation branch after merge. The legacy `master` merge commit is
`16c97cbcc9eb2ee8346426463c9a06565bf53fb5`. The legacy annotated tag
object is `7126beda6977ee7e4ef7e6804150949e349ad093`, pointing to legacy
commit `186f99402541aae93ee70ae137dbee1c31ce0655` (the same commit
`HARVESTER_AUDIT.md` already references). Objects reachable from that
published legacy tag still contain the historical sources; full erasure
would require destructive history replacement or repository deletion,
outside approved policy — the legacy tag and private bundle remain
evidence only, never a build input.

**Legacy audit asset (`SECURITY.md`, prior content)** — the legacy
release asset recorded during the audit was 10,556 bytes, SHA-256
`6d00af7b7d7eea76cc3b2c596d45bc64077321e57fd08b08f607385f7551c69f`, and
its JAR included `os.class` (the reobfuscated decompiled base class).
This is the same audit whose findings (`PlayerControllerSP.java`,
`MLProp.java`, reobfuscated base class) are already summarized in
`HARVESTER_AUDIT.md`; this entry adds the specific asset size/hash/class
name that document did not carry.

**ADR 0001 (clean Git lineage)** — Harvester 2.x deliberately starts in a
new Git repository with no shared commits, copied Java, or binary
artifacts with the legacy implementation; the legacy implementation is
evidence for a prose behavioral spec only. Consequences accepted:
legacy commit continuity is intentionally not preserved; authorship and
licensing of new code can be audited independently; historical
compatibility is demonstrated with tests, not source reuse.

**ADR 0002 (recreate public repository, Harvester-local)** — the public
GitHub repository `SFaguiar/minecraft-b1.7.3-harvester` was deleted and
recreated to reuse the name without carrying its old object database,
tags, releases, PRs, or branch history. At recreation, the remote
contained only two original clean-room commits, no tags or releases, no
legacy Java/bytecode/JARs/archives, and no remote relationship to the
private legacy bundle. The default branch was protected against force
pushes and deletion, required pull requests and resolved conversations,
used squash merge, and had secret scanning and push protection enabled
from that point forward. `HARVESTER_AUDIT.md` already cites this ADR (and
ADR 0001) as "the controlling record" for this decision; both ADRs remain
retrievable from the Harvester repository's Git history even though no
longer present in the current tree of `main`.

**ADR 0003 (Java 17 build toolchain)** — Loom `1.15.3`/`1.17.12` and the
matching Babric extension versions were rejected after Gradle
metadata/build failures proved they require JVM 21; Loom `1.10.5` and
Babric extension `1.10.5` were confirmed as the latest examined stable
common version declaring JVM 17 support. This fact is also now recorded
in `minecraft-b1.7.3-harvester/docs/DEVELOPMENT.md` itself, as practical
build guidance for contributors.

## Confirmation

- No functional code, test, dependency, `gradle.properties`/version, or
  release/tag content was changed by this cleanup — verified by rebuild
  (see commit section below).
- The public repository's Git history was not rewritten; every removed
  document remains reachable from commits prior to the cleanup commit.
- `Q0001`, `Q0009`, the Harvester version, and operational state in
  `CURRENT_STATE.md`/`NEXT_ACTIONS.md`/`OPEN_QUESTIONS.md` were not
  altered by this entry.

## Commit and push (Harvester)

Branch `docs/public-repository-cleanup` created from `origin/main`
(`932a6bfb7141a74fe70ad83461285e0310bf2a8c`). Selective staging; commit
"docs: simplify public repository documentation". PR, CI, and squash
merge details are in the session's own final report, not restated here
to avoid a stale hash.

## Governance commit

Selective staging of this worklog entry only — no other canonical
document required a change for this cleanup (`Q0001`, `Q0009`, release
version, and operational state are unaffected). Commit: "docs: record
Harvester public repository cleanup".
