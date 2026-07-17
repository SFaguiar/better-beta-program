# ADR 0002: block-break hook architecture (Stage 0)

- Status: **Proposed (Revision 4)**
- Date: 2026-07-16
- Last review: 2026-07-17
- Readiness:
  - architecture candidate: **`READY_FOR_MINIMAL_EXPERIMENT`**
  - exact injectors and state capture: **`PROVISIONAL UNTIL EXPERIMENT`**
  - implementation decision: **not accepted**

## Context

Harvester needs to observe a successful player-initiated block break without
changing vanilla behavior when inactive. StationAPI `2.0.0-alpha.6.2` does
not expose, in the searched modules, a public event already demonstrated to
cover this requirement.

Beta 1.7.3 must be treated as having distinct singleplayer-local and
server-authoritative multiplayer flows. The earlier assumption that a single
server hook covered both was withdrawn.

The current source evidence identifies two strong candidates:

- client/singleplayer:
  `SingleplayerInteractionManager.breakBlock(IIII)Z`;
- server:
  `ServerPlayerInteractionManager.tryBreakBlock(III)Z`.

The StationAPI source proves that it modifies semantically relevant
operations in both methods. It does **not**, by itself, prove that either
method is the unique runtime path or that `RETURN` is the definitive
injection point. Those are experiment questions.

## Evidence boundary

### Demonstrated by pinned source

- StationAPI captures pre-removal `BlockState` in both candidate flows.
- StationAPI redirects the harvest check and `Block.afterBreak`.
- StationAPI clears its own cache at `RETURN`.
- The server Mixin also replaces the block-update packet construction.
- `tryBreakBlock` invokes `finishMining`; they are part of the same call
  chain, not unrelated alternatives.
- `harvester.mixins.json` already has separate `client` and `server` arrays
  and `defaultRequire: 1`.

### Strong inference, not yet runtime-proven

- every relevant singleplayer break reaches the client candidate exactly
  once;
- every relevant server break reaches the server candidate exactly once;
- the boolean return distinguishes successful break in all relevant paths;
- a pre-state capture plus `RETURN` observation is sufficient;
- no better public callback exists outside the modules searched;
- no hidden path collapses the singleplayer and server flows.

### Runtime evidence about MixinExtras

- one client log observed automatic initialization: `CLM-0006`
  (`OBSERVED_ONCE`);
- three `runServer` logs observed the same behavior: `CLM-0010`
  (`REPRODUCED`);
- the logs do not yet prove that the future `@Local` usage works at the
  candidate injection points;
- no manual bootstrap should be added without a reproduced failure.

## Decision candidate

Adopt an architecture with two thin platform adapters and one shared
coordinator, subject to successful minimal experiments.

### Candidate adapter A — singleplayer local

Provisional target:

```text
SingleplayerInteractionManager.breakBlock(IIII)Z
```

Provisional technique:

1. capture the original block state in Harvester-owned state before removal;
2. observe method completion;
3. continue only when the return value indicates success;
4. emit one diagnostic event;
5. never read StationAPI private or `@Unique` fields.

This adapter is client-only and must not load on a dedicated server.

### Candidate adapter B — server

Provisional target:

```text
ServerPlayerInteractionManager.tryBreakBlock(III)Z
```

Provisional technique mirrors adapter A, but executes only in the server
environment and treats the server as authoritative.

`finishMining(III)Z` is not an independent fallback. It is a subordinate
point in the same call chain and may become relevant only if bytecode or
experiment shows that capture/observation must occur there.

### Shared coordinator

Both adapters call one project-owned coordinator.

The coordinator:

- contains no Mixin callback types;
- does not know which Mixin class called it;
- receives only the context required by the operation;
- may use Minecraft domain types when they are the simplest stable contract;
- must not introduce speculative wrapper interfaces merely to claim
  framework independence;
- keeps flood fill, eligibility, durability and drop logic out of Mixins.

No gameplay logic is authorized by this ADR revision.

### Multiplayer activation signal

The final multiplayer feature will require client-to-server communication
for hold-to-activate state. The server must validate and own all gameplay
decisions.

This networking is not part of the minimal hook experiments.

## Mixin interaction constraints

StationAPI already injects in the candidate methods.

Requirements for experiments and future implementation:

- do not redirect `Block.afterBreak`, because StationAPI already redirects
  that call site;
- do not access StationAPI private cache state;
- use Harvester-owned capture state;
- keep return observation read-only;
- preserve `defaultRequire: 1`;
- inspect bytecode before relying on local-variable capture;
- do not set explicit priority unless a demonstrated ordering requirement
  exists;
- document actual ordering observed in runtime.

Same-target injectors are ordered by Mixin priority and then registration
order. Correctness must not depend on which cleanup injector runs first.

## Rejected alternatives

- one server Mixin for singleplayer and multiplayer;
- client multiplayer hook as source of authoritative success;
- duplicate `@Redirect` on StationAPI-owned `afterBreak` call sites;
- `@Overwrite`;
- gameplay logic inside a Mixin;
- manual MixinExtras bootstrap without reproduced need.

## Minimal experiments required before acceptance

### Experiment A — singleplayer

Goal: determine whether the client candidate observes one successful break
exactly once.

Allowed changes:

- one client-only Mixin;
- Harvester-owned pre-state capture;
- one diagnostic log line;
- registration in the client Mixin list.

Forbidden:

- chain breaking;
- keybinding;
- configuration;
- networking;
- drop or durability changes.

Success criteria:

- one log for one successful break;
- no log for failed attempts;
- no duplicate log;
- no execution in multiplayer client context;
- vanilla result unchanged.

### Experiment B — server

Goal: determine whether the server candidate observes one successful
server-authoritative break exactly once.

Allowed and forbidden changes mirror Experiment A, using a server-only
Mixin.

Success criteria:

- one server log for one successful break;
- no log for failed attempts;
- player and coordinates available;
- no execution in singleplayer local;
- vanilla result unchanged.

Both experiments must preserve logs and hashes and register
`CONTROLLED_EXPERIMENT` records in the knowledge ledger.

## Acceptance rule

Human approval of this document at the current stage authorizes only the two
minimal experiments. It does not change the ADR to `Accepted`.

After the experiments:

- accept the ADR if both candidates behave as required;
- revise it if capture or injection points change;
- supersede it if a better public API or materially different architecture
  is demonstrated.

## Consequences

- two environment-specific adapters are likely;
- shared gameplay logic remains singular;
- exact injection details are intentionally deferred to evidence;
- the server remains authoritative in multiplayer;
- the ADR cannot be cited as proof that the injectors already work.

## Open risks

- no preserved bytecode analysis of the candidate methods;
- no controlled hook experiment has run;
- client MixinExtras evidence is one observation;
- dedicated server outside Loom remains unqualified;
- a public API may exist outside the negative-search universe;
- multiple Mixins on the same methods increase maintenance fragility.

## Related records

- `docs/knowledge/claims/CLM-0001.md`
- `docs/knowledge/claims/CLM-0002.md`
- `docs/knowledge/claims/CLM-0003.md`
- `docs/knowledge/claims/CLM-0004.md`
- `docs/knowledge/claims/CLM-0005.md`
- `docs/knowledge/claims/CLM-0006.md`
- `docs/knowledge/claims/CLM-0010.md`
- `docs/research/ADR_0002_SOURCE_READINESS.md`
- `docs/worklog/2026-07-16-block-break-hook-research-revision.md`

## Historical note

Revision 1 assumed a server hook could cover singleplayer. Revision 2
separated the flows. Revision 3 revalidated sources against pinned
checkouts. Revision 4 narrows claims to the evidence actually preserved and
moves ADR acceptance until after controlled minimal experiments.
