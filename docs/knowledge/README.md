# Knowledge ledger — Better Beta

Status: **MANDATORY** for anyone adding, citing, or promoting a technical
claim about this program's engineering (Minecraft Beta 1.7.3, Babric,
StationAPI, Fabric Loader, Mixin, Loom/Ploceus, Gradle, MultiMC).

## Core principle

> The note is not the evidence.
> The note is an auditable index that points to the evidence.

This ledger exists to build an auditable record of claims, experiments,
discrepancies, errors, and reusable practical discoveries — never to become
a second "official documentation" that silently promotes local, partial, or
provisional conclusions into universal truths. Every entry practices
epistemic humility: it states exactly what was observed, exactly what
scope that observation covers, and exactly what it does **not** authorize
anyone to conclude beyond that scope.

## Three distinct layers of knowledge (never conflate them)

1. **External references** — source code of the exact version, official
   docs, wikis, mappings, issues, examples, bytecode. Canonical index:
   [`../sources/TECHNICAL_REFERENCE_INDEX.md`](../sources/TECHNICAL_REFERENCE_INDEX.md).
2. **Local primary evidence** — logs, hashes, commands, build results,
   operator-confirmed screenshots, minimal experiments, bytecode
   inspections, diffs, test results. This lives wherever it was produced
   (`docs/test-evidence/`, `_reference/local-generated/`, raw local logs
   under `_downloads/`, etc.) — the ledger never copies it wholesale, only
   cites it by path/commit/hash.
3. **Derived knowledge** — summarized claims, conclusions, hypotheses,
   discrepancies, limitations, superseded decisions. **This is what the
   ledger holds.** A claim in this ledger is never a substitute for its
   underlying primary evidence — always open the cited evidence before
   relying on a claim for anything consequential.

## Directory layout

```text
docs/knowledge/
├── README.md            # this file
├── CLAIM_INDEX.md        # canonical lookup table for every CLM/EXP/DSC
├── claims/               # CLM-XXXX — one atomic technical claim per file
├── experiments/          # EXP-XXXX — one reproducible experiment per file
├── discrepancies/        # DSC-XXXX — one documented divergence per file
└── templates/            # required structure for each of the three types
```

IDs are stable and never reused: `CLM-0001`, `EXP-0001`, `DSC-0001`, …
assigned sequentially, in `CLAIM_INDEX.md`'s registration order.

## What belongs here (and what doesn't)

Register: real behavior of obscure APIs, differences between versions,
differences between client/singleplayer/server, injection points, Mixin
ordering, events that exist or are insufficient, bootstrap requirements,
incompatibilities, recurring errors, refuted hypotheses, experiment
results, evidence-grounded architecture decisions, and relevant legal or
operational limitations.

Do not register: every trivial command, every file read, transient
progress, conversational messages, common facts with no ambiguity risk, or
conclusions with no future reuse value. Do not backfill hundreds of
documents retroactively — this ledger grows from real, reusable discovery,
not from converting every past worklog into a claim.

## Mandatory language discipline

Avoid universal phrasing when the evidence is local. Compare:

| Don't write | Write instead |
| --- | --- |
| "MixinExtras initializes automatically." | "`PROVEN_WITHIN_SCOPE`: MixinExtras 0.5.0 was observed initializing automatically in the specific client/server runs cited, under the exact versions listed." |
| "This API doesn't exist." | "`NOT_FOUND_IN_SEARCH_SCOPE`: no suitable public API was found in the modules, commits, namespaces, and queries recorded. This does not prove non-existence outside the searched scope." |
| "The wiki is wrong." | "`DISCREPANCY`: the behavior the page describes diverges from the source/runtime of the tested version under the documented conditions." |
| "This method is always called." | "In the inspected flow, version, side, and path, this method was observed/demonstrated as part of the call." |

## Status vocabulary (claims)

`OBSERVED_ONCE` (happened once, one log/operator confirmation, not yet
reproduced) → `REPRODUCED` (independent repetition, same or explicitly
compared conditions, equivalent results, evidence preserved) →
`PROVEN_WITHIN_SCOPE` (exact-version source + mapping/bytecode +
reproducible test + compatible result + explicitly bounded scope — never
write bare `PROVEN`) → `STRONG_INFERENCE` (well-supported, missing a
decisive direct observation, premises cited) → `INCONCLUSIVE` (insufficient
or conflicting evidence, or the test doesn't distinguish the hypotheses) →
`REFUTED` (requires *positive* contradicting evidence — absence of a result
is not, by itself, refutation) → `SUPERSEDED` (a newer, more precise, or
better-founded claim replaces this one — the old record is never deleted)
→ `NOT_APPLICABLE`.

## Negative-evidence discipline

"I didn't find it" ≠ "it doesn't exist." "Didn't happen in one test" ≠
"never happens." "Build passed" ≠ "runtime works." "Client worked" ≠
"server works." "Singleplayer worked" ≠ "multiplayer works." "One commit
works" ≠ "another version does." "No visible error" ≠ "no internal error."
"Exit code 0" ≠ "every functional property holds." "The code suggests" ≠
"runtime-proven." Always record the searched universe and what fell
outside it.

## Update policy — history is never discarded

Never silently rewrite a claim, delete a refuted hypothesis, replace old
evidence without a record, raise confidence without new evidence, or strip
limitations to simplify the prose. When a conclusion changes: record the
new evidence, change the status, append a history entry, preserve the
prior state, and add a `SUPERSEDED_BY` relation where applicable. Worklogs
remain append-only per the existing project policy
(`../operations/MEMORY_POLICY.md`) — this ledger follows the same
discipline for its own entries.

## Relationship to other document types

- **ADRs** (`../decisions/`) record architecture *decisions*. They may cite
  claims, but must also point to the underlying primary evidence — approving
  an ADR never automatically promotes a technical hypothesis to fact.
- **Claims** record technical *affirmations*.
- **Experiments** record reproducible *observations*.
- **Worklogs** (`../worklog/`) record the *sequence* of work performed.

Do not conflate these four functions.

## Precedence when consulting external documentation

1. Exact-version source and bytecode.
2. A reproducible experiment.
3. Official documentation of the corresponding version.
4. The wiki of the corresponding version.
5. Maintainer issues/explanations.
6. Official examples.
7. Modern conceptual documentation (never authoritative for Beta 1.7.3 on
   its own).
8. Community examples.
9. This ledger's derived knowledge.

The ledger is last as an *authority*, but may be consulted early as a
*navigation index* — to avoid repeating research already done, not to skip
verification.

## Privacy and IP sanitization

Never place tokens, profile IDs, unnecessary usernames, full personal
paths, decompiled vanilla sources, proprietary JARs, full unlicensed
documentation content, or large copied excerpts into a claim, experiment,
or discrepancy record. Use relative paths, hashes, minimal excerpts,
original summaries, and references to non-versioned local artifacts
instead.

## Auditing

`../../tools/audit-knowledge-ledger.ps1` is a read-only script that checks
structural and epistemic hygiene (missing IDs, duplicate IDs, invalid
status values, missing scope/evidence, bare `PROVEN`, refuted claims
without contrary evidence, broken relations, personal paths, etc.). Run it
before relying on the ledger as up to date; it never modifies anything.
