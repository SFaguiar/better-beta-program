# `FabricMC/fabric-docs` — acquisition and use decision

Status of this report: **assessment only**. It does not change the paused
state of `FabricMC/fabric-docs` (still not cloned, still awaiting an
explicit owner decision — see
`better-beta-program/docs/worklog/2026-07-16-technical-reference-corpus.md`).
It formalizes the analysis that was previously implicit, so a future
decision has a clear menu of options and their consequences. This is not a
definitive legal opinion; material questions still route to independent
legal review per `docs/LEGAL_AND_LICENSE_POLICY.md` section 13.

## License fact (already established, restated for context)

`FabricMC/fabric-docs`'s `LICENSE` file is **Creative Commons
Attribution-NonCommercial-ShareAlike 4.0** (confirmed by reading the raw
file directly; GitHub's own license detector reports it as
`NOASSERTION`/"Other"). Two clauses matter here: **NonCommercial** and
**ShareAlike**.

## Six modes of use, classified

1. **Online/URL consultation, with a short quoted excerpt and attribution**
   (the same pattern already used for Gradle's hosted documentation) —
   `ALLOWED_BY_PROJECT_POLICY`. No clone or local copy is required; reading
   a public page and citing it with a URL, access date, and a short quote
   (under 15 words, consistent with `docs/LEGAL_AND_LICENSE_POLICY.md`) is
   ordinary citation, not a license-triggering copy. **This is the only
   mode this project has actually needed so far** — the ADR 0002
   source-grounded review reads the Fabric Loader's own pinned source code
   directly, not `fabric-docs`, for any claim about Fabric Loader behavior.
2. **Local clone, not redistributed** (what the technical-reference-corpus
   task already paused) — `REQUIRES_EXPLICIT_OWNER_DECISION`. Even a
   purely local, non-redistributed copy stored under `_reference/` (already
   the pattern for every other source in this corpus) plausibly falls
   within what NonCommercial personal/internal use permits, but "plausibly
   fine" is exactly the kind of judgment call this project's own interrupt
   rule reserves for the owner, not for automatic execution. No change to
   the paused state.
3. **Partial local snapshot** (only specific pages, not the whole repo) —
   same reasoning and same classification as #2,
   `REQUIRES_EXPLICIT_OWNER_DECISION`, just at smaller scope. A smaller
   footprint does not remove the license question, only its size.
4. **Incorporating excerpts or content into either versioned project
   repository** (`better-beta-program` or `minecraft-b1.7.3-harvester`,
   both intended for eventual publication under `0BSD`/`CC0-1.0`) —
   `DISALLOWED_BY_PROJECT_POLICY`. This is a direct conflict: `0BSD` is a
   maximally permissive license with no non-commercial or share-alike
   restriction, and the project cannot apply `0BSD` to material it does not
   have the right to relicense. `docs/LEGAL_AND_LICENSE_POLICY.md` section
   8 already requires that the project's chosen license "só pode ser
   aplicada ao material que o projeto tem direito de licenciar."
5. **Redistribution** (publishing copies or substantial excerpts publicly,
   in any form) — `DISALLOWED_BY_PROJECT_POLICY`, for the same reason as
   #4, and independently disallowed by NonCommercial/ShareAlike terms
   themselves for a project that does not intend to publish its own
   material under an NC-SA-compatible license.
6. **Creating genuinely original, independently-written material informed
   by reading `fabric-docs`, without copying its structure or wording** —
   `INCONCLUSIVE`. This is analogous to how this project already treats
   the legacy Harvester documentation (`LEGACY_CONTAINMENT.md`,
   `AGENTS.md`: "Use the legacy implementation only to extract behavior,
   edge cases, test criteria, and rejected alternatives into prose") —
   facts and concepts are not copyrightable, only their expression is.
   However, drawing that exact line between "independently written prose
   informed by a source" and "a derivative work of that source" is a
   judgment this document will not make definitively. If this mode is
   ever actually needed, treat it with the same caution as any other
   copyrighted secondary source, and seek specific legal review before
   relying on it for anything beyond internal note-taking.

## Conclusion

No state change to `FabricMC/fabric-docs` itself: it remains **PAUSED**,
not cloned, pending an explicit decision from the repository owner on modes
2/3. This task's only action is documenting the six modes and their
classification so that decision, whenever it is made, has a clear menu
rather than an implicit assumption. Per
`better-beta-program/docs/sources/TECHNICAL_REFERENCE_INDEX.md`, any future
use of modern Fabric documentation — however it is eventually acquired —
must still be treated as **CONCEITUAL APENAS** or, at best,
**APLICÁVEL COM VALIDAÇÃO**, and never as authority over Minecraft Beta
1.7.3 singleplayer/multiplayer architecture without validation against the
actual mapped Beta 1.7.3 code (the exact mistake ADR 0002 Revision 2 found
and corrected).
