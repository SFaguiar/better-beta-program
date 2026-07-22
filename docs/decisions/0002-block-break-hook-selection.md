# ADR 0002: block-break hook architecture (Stage 0)

- Status: **Accepted (Revision 5)**
- Date: 2026-07-16
- Last review: 2026-07-22
- Readiness:
  - architecture candidate: **`ACCEPTED`**
  - exact injectors and state capture: **`ACCEPTED`**
  - implementation decision: **accepted** — see "Acceptance decision
    (Revision 5)" below.
  - multiplayer activation policy (Q0008): **`DECIDED`** — see
    "Multiplayer activation policy (Q0008, confirmed)" below. This gate
    and the hook/injector acceptance above are now both closed, but they
    remain independently recorded gates — neither status implies the
    other, they simply both happened to close.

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

## Multiplayer activation policy (Q0008, confirmed)

Confirmed directly by the repository owner (Samuel Aguiar). This is the
official, complete policy record for multiplayer activation, opt-in, and
client/server authority — see also
`better-beta-program/docs/operations/OPEN_QUESTIONS.md` Q0008, `DECIDED`,
which carries the identical text. Nothing below is implemented in code yet;
this section documents the decision, not a shipped feature.

### Player freedom

The player can enable Harvester in multiplayer, disable it at any time, and
use different settings on different servers. The preference is stored
per-server (`multiplayerHarvesterEnabled`), never as a single global
permission. Every new server starts at `false`; enabling on one server never
enables it on another; the multiplayer setting never alters singleplayer
behavior.

### Safe default

Disabled by default in multiplayer. On first connecting to a server, the
feature stays disabled; holding the activation key does not start chaining;
no activation packet is sent while the per-server preference is disabled. The
key's transient held-state always starts `false` on every new connection.

### Mandatory warning

Shown on the first attempt to enable Harvester on each server, with this
minimum text:

> "Harvester em multiplayer vem desativado por padrão.
>
> Ativar este recurso não garante que ele funcionará neste servidor. O
> servidor pode não possuir suporte, pode bloquear o recurso ou pode ter
> regras que proíbam seu uso.
>
> Antes de ativar, verifique as regras do servidor e consulte a
> administração.
>
> Deseja ativar o Harvester para este servidor?"

Options: "Ativar neste servidor"; "Manter desativado". The warning also
stays reachable from the setting's description, a tooltip, or a future help
section. Never word this as a guarantee the feature will work, and never
imply client-side activation substitutes for server authorization.

### Server authority

Effective activation requires all four simultaneously:

```text
effectiveActive =
    playerOptIn
    AND keyHeld
    AND serverAllows
    AND serverValidationPasses
```

The server may allow, deny, ignore, globally disable, or apply its own
permissions. The player's choice can never force the server to run the
mechanic. A future dedicated-server administrative setting, `allowHarvester`
(default `false`), is planned: installing the mod server-side does not
auto-enable the mechanic; an administrator must consciously authorize it;
once authorized, each player remains free to keep their own preference
disabled.

### Networking

Harvester's own packet via `PacketHelper.send(...)`. Minimum payload:
`active: boolean`. Sent only when the local effective state transitions
(`false→true` or `true→false`) — never every tick, and never carrying
coordinates, chain origin, block list, limit, tool, or client-computed group.
The server recomputes origin, group, neighborhood, limit, tool, existing
blocks, and actual breakability itself.

### Validation and rate limiting

The server identifies the player by connection (never accepts identity in
the payload); stores state per player; ignores messages repeating the
already-stored state; accepts at most 4 state transitions per second per
player, silently dropping the excess (logged only at `DEBUG` or equivalent,
never an automatic disconnect for mere repetition); clears state on
logout/connection close; resets to `false` on login, on respawn, and on any
relevant world/dimension change; forces `false` when the client preference or
the server policy is disabled. If the server turns out not to support or not
to permit the feature, the client may show one informational message per
connection ("Este servidor não oferece suporte ou não permite o Harvester em
multiplayer."), never repeated per key press or tick.

### Security and privacy

The packet must never carry the player's mod list, full configuration,
server history, arbitrary coordinates, inventory, or any other data beyond
the boolean activation state.

### Relationship to drop ownership (Q0009, confirmed)

Drops are never consolidated by Harvester in any environment. Each
additional block is broken individually through the game's normal break
flow; in multiplayer, exclusively the server executes the break and spawns
drops, synchronized to clients by the platform's ordinary entity mechanism.
See `better-beta-program/docs/operations/OPEN_QUESTIONS.md` Q0009,
`DECIDED`, for the full text.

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

Human approval of this document at the original stage authorized only the
two minimal experiments. It did not by itself change the ADR to `Accepted`.

After the experiments:

- accept the ADR if both candidates behave as required;
- revise it if capture or injection points change;
- supersede it if a better public API or materially different architecture
  is demonstrated.

## Acceptance decision (Revision 5)

Both candidate adapters were not merely exercised through the narrow
Experiment A/Experiment B spikes originally scoped above — they were built
out into full production implementations (singleplayer tranche:
`SingleplayerHarvestExecutor`; multiplayer tranches 1–3:
`ServerPlayerInteractionManagerObserverMixin` plus
`ServerHarvestExecutor`), covered by 221 automated tests, and validated in
real runtime multiple times, including a guided dedicated-server + MultiMC
session (tranche 3, `CLM-0030`/`EXP-0012`) that observed a complete 5/5
`CHAIN_COMPLETED` chain with zero exceptions on either side, and a new
reentrancy guard (`game.ChainReentrancyGuard`) confirmed to produce
exactly one discovery/execution pair despite five internal re-entries into
the same candidate method. This is evidence at least as strong as what the
originally-scoped minimal experiments would have produced, for both
candidates:

- the client/singleplayer candidate
  (`SingleplayerInteractionManager.breakBlock(IIII)Z`) has observed one
  successful break exactly once, with no duplicate and no execution in a
  multiplayer client context, across many runtime sessions
  (`CLM-0018`–`CLM-0022`);
- the server candidate (`ServerPlayerInteractionManager.tryBreakBlock(III)Z`)
  has observed successful server-authoritative breaks exactly once per
  candidate, with player and coordinates available, no execution affecting
  singleplayer local state, and vanilla result unchanged for the inactive
  case (`CLM-0025`, `CLM-0028`, `CLM-0030`).

Per the acceptance rule above, this ADR is therefore accepted: both
candidates behaved as required. No gameplay logic lives in either Mixin;
both call into the shared, side-agnostic `core`/`game` coordinator; no
`@Overwrite` was used; `defaultRequire: 1` was preserved throughout.
Accepting this ADR does not retroactively imply the originally-scoped
Experiment A/Experiment B were run as separately isolated minimal spikes —
they were superseded by the full implementation and its own, stronger
evidence trail, which this revision treats as satisfying the same
acceptance rule.

## Consequences

- two environment-specific adapters exist (`SingleplayerHarvestExecutor`,
  `ServerHarvestExecutor`), as anticipated;
- shared gameplay logic remains singular (`core`/`game`);
- the server remains authoritative in multiplayer;
- as of Revision 5, the injectors are proven working in production, not
  merely proposed — see "Acceptance decision (Revision 5)" and `CLM-0030`.

## Open risks

- no preserved bytecode analysis of the candidate methods (superseded in
  practice by full production runtime validation across three tranches,
  but no standalone bytecode diff artifact was archived);
- the originally-scoped controlled Experiment A/Experiment B were never
  run as separately isolated minimal spikes — superseded by full
  implementation and runtime validation instead (see "Acceptance decision
  (Revision 5)");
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
- `docs/operations/OPEN_QUESTIONS.md` (Q0008, Q0009 — `DECIDED`)
- `docs/worklog/2026-07-17-conceptual-decisions-consolidation.md`
- `docs/knowledge/claims/CLM-0030.md` (tranche 3 acceptance evidence)
- `docs/knowledge/experiments/EXP-0012.md`

## Historical note

Revision 1 assumed a server hook could cover singleplayer. Revision 2
separated the flows. Revision 3 revalidated sources against pinned
checkouts. Revision 4 narrows claims to the evidence actually preserved and
moves ADR acceptance until after controlled minimal experiments. The
2026-07-17 documentation consolidation (no revision-number bump — the hook
acceptance status was unchanged at that point) added the "Multiplayer
activation policy (Q0008, confirmed)" section, recording the repository
owner's confirmed policy for opt-in, server authority, networking,
validation, and drop ownership (Q0009) — a product-decision record, not new
evidence about the injectors themselves. Revision 5 (2026-07-22, Harvester
1.0.0 release) accepts the ADR: full production implementation and
multiple runtime validations of both candidates (culminating in tranche 3's
server-authoritative chain execution, `CLM-0030`) superseded the narrower
Experiment A/Experiment B evidence originally scoped, satisfying the same
acceptance rule with stronger evidence. See "Acceptance decision (Revision
5)" above.
