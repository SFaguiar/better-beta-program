# ADR 0003: module autonomy and the optional Better Beta Companion

- Status: **Accepted**
- Date: 2026-07-17
- Decided by: Samuel Aguiar (repository owner), confirmed directly, not proposed for further deliberation in this ADR.

## Context

The Better Beta Program is not only the Harvester. The catalog
(`MODULE_CATALOG.md`) already anticipates roughly 39 independent
repositories spanning preservation fixes, optional quality-of-life
modules, and opt-in backports — client-only, server-only, and modules
with authoritative gameplay rules, block/item/entity/packet registration,
and save impact.

Two earlier framings needed a definitive, program-wide decision before
more than one configurable module exists:

1. A prior proposal for the Harvester considered shipping a second,
   mod-specific graphical artifact alongside the mod itself (illustrated
   as `harvester.jar` + `harvester-config-ui.jar`). No such artifact was
   ever implemented — a repository-wide search of both
   `minecraft-b1.7.3-harvester` and `better-beta-program` found no
   existing file or build target proposing this pattern — but the
   framing was never formally rejected, and repeating it across dozens of
   modules (`harvester-config-ui.jar`, `inventory-config-ui.jar`,
   `building-config-ui.jar`, ...) would produce excess artifacts, cross
   versioning, duplicated maintenance, inconsistent screens, user
   confusion, and an oversized compatibility matrix.
2. No prior document proposed Mod Menu Babric, Glass Config API (GCAPI),
   Glass Networking, or a shared "Better Beta Core" as a *mandatory*
   runtime dependency of any module — `DEPENDENCY_POLICY.md` already
   states "a shared Better Beta Core may never become mandatory," and
   `README.md` already states "there is no mandatory Better Beta Core."
   This ADR does not reverse a prior mandatory-dependency decision; it
   closes the question definitively, in writing, before any second
   configurable module is built, and additionally corrects two places
   where Prism Launcher was described more restrictively than the
   confirmed policy below (`PLATFORM.md`: "Prism Launcher is unsupported
   for this program"; `workspace-template/PROJECT_MEMORY.md`: "uso do
   Prism Launcher é explicitamente rejeitado").

The program's overriding priority is **extreme compatibility**: minimum
mandatory dependencies, independent modules, safe degradation, optional
integrations, no monolithic core, no graphical dependency for essential
functionality, compatibility with third-party mods, and the ability to
install only the modules a player wants.

## Decision

**Every Better Beta module must be autonomous.** No module may mandatorily
depend on: a Better Beta Companion/Config Hub; Mod Menu Babric; Glass
Config API; Glass Networking; Prism Launcher; another Better Beta module
without an explicit functional need; or a mandatory shared Better Beta
runtime library. Babric/Fabric Loader is the only mandatory platform.
StationAPI is mandatory only for modules that genuinely need it — it must
never become an artificial dependency of a module that does not.

### Module autonomy

Every module remains: individually installable, removable, and
upgradeable; functional without Mod Menu, GCAPI, Glass Networking, Prism
Launcher, or the Companion; safe when other Better Beta modules are not
installed; compatible with external mods wherever feasible. The absence of
any optional integration must never: crash; block loading; remove core
functionality; block basic configuration; block singleplayer or
authorized multiplayer use; alter saves improperly; or break dedicated
server compatibility.

### No per-module graphical addon

Reject the `<module>.jar` + `<module>-config-ui.jar` pattern entirely, for
every module, not only the Harvester.

### The optional Better Beta Companion

The program may later offer a single optional client addon —
`better-beta-companion.jar` (acceptable alternative name:
`better-beta-config-hub.jar`) — serving as the collection's Companion. It
may: detect installed Better Beta modules; present unified graphical
configuration; integrate with Mod Menu Babric; optionally integrate with
Glass Config API; show descriptions and tooltips; display multiplayer
warnings; organize modules by category (Preservation, Quality of Life,
Backports, Diagnostics); restore defaults; import/export configuration;
show diagnostic information; flag missing or incompatible modules. It must
show only the modules actually installed.

`MODULE_CATALOG.md` already lists a related catalog module, **Better Beta
Profiles** (`S28`/`R23`, "optional quality of life"): "Exportable/versioned
groups of independent mod configuration with validation and safe
fallback," with the explicit non-goal "Mandatory core, runtime dependency,
account sync," and `ROADMAP.md` Stage 5 already states it "evolves the
former Beta Tweaks Config concept and is never mandatory." This ADR does
not rename or replace that catalog entry — per ADR 0001, catalog changes
require their own explicit ADR. The Companion described here is the
broader presentation/configuration/diagnostic layer this ADR authorizes;
**Better Beta Profiles** (profile export/import specifically) may become
one of the concrete features the Companion offers, or may remain a
narrower, separately-scoped catalog module — that scoping decision is
deferred, not resolved, by this ADR, and does not block anything decided
here.

### The Companion is not a core

The Companion must never become a hidden mandatory core. It must contain
none of: the Harvester's BFS; block-break rules; drop logic; inventory
rules; building logic; crafting rules; ore/wood groups; essential
networking; essential persistence; mandatory save migration; mandatory
block/item/entity registration; events required for modules to function;
or authoritative server configuration. Removing the Companion must remove
only interface conveniences — no gameplay mechanic may stop functioning.

### Dependency direction

Correct: `Better Beta Companion → knows about → installed Better Beta
modules`. Forbidden: `Better Beta module → depends on → Better Beta
Companion`. The Companion may know modules' public APIs; modules must
never import Companion classes. No Mixin, mandatory entrypoint, gameplay
service, or unconditionally-loaded class of any module may reference
Companion, Mod Menu, or GCAPI classes.

### Autonomous basic configuration

Every configurable module keeps its own basic persistence (e.g.
`config/betterbeta/<module>.properties`). Missing file → safe defaults;
invalid configuration never blocks loading; invalid value reverts to
default; unknown keys are ignored or safely preserved; the config schema
is versioned; migrations are explicit; writes are safe and, ideally,
atomic; destructive migrations are backed up first; client and server
configuration stay separate; the GUI is never the only way to configure;
the core never accepts raw unvalidated strings. The Companion only edits
the same source of truth the module already uses — never a parallel
configuration store.

### Optional module interface (future, not implemented here)

Configurable modules may later expose a small, stable public interface for
the Companion to consume, conceptually:

```java
public interface ConfigurableBetterBetaModule {
    String moduleId();
    ConfigSchema configSchema();
    ConfigSnapshot currentConfig();
    ValidationResult applyConfig(ConfigSnapshot config);
    void restoreDefaults();
}
```

Plain Java, project-owned types, and APIs the module already requires —
never Mod Menu, GCAPI, Glass Networking, or Companion classes. **Not
implemented by this ADR** — this records the direction only.

### Mod Menu Babric

Optional, recommended, supported by the Companion, never required to run
any module. The Companion may offer one Mod Menu entry point ("Better
Beta" with Preservation/Quality of Life/Backports/Diagnostics
sub-categories) rather than dozens of independent per-mod entries.
Without Mod Menu: every module keeps working; basic file-based
configuration stays available; no classloading error can occur.

### Glass Config API

May be used in the future only by the Companion, after a compatibility
proof — never a mandatory dependency of any module. Never referenced by a
module's core, Mixins, mandatory entrypoints, server services, or gameplay
rules. If GCAPI is abandoned, incompatible, or unstable, it must be
possible to replace the Companion without rewriting any module — this
substitutability is a central part of this decision, not an afterthought.

### Glass Networking

Not adopted as mandatory program infrastructure. Essential module
networking uses APIs the module already requires, StationAPI where
applicable, or a minimal, authoritative implementation of its own. Glass
Networking may exist only as a transitive dependency of an optional
graphical integration, if some graphical library genuinely requires it —
it must never carry essential gameplay logic. The Harvester keeps its
already-adopted direction: StationAPI-based networking, authoritative
server, client sends only minimal state, the Companion never participates
in authority (see `docs/operations/OPEN_QUESTIONS.md` Q0008, `DECIDED`,
and this ADR's own "Multiplayer activation policy (Q0008, confirmed)"
section, unaffected by this decision).

### Launcher policy — MultiMC (current) and Prism Launcher (optional, not in use)

**Canonical statement (owner-confirmed):** The Better Beta Program
currently uses MultiMC as its official environment for development,
manual qualification, and evidence collection. Prism Launcher is not used
in current procedures; it is only a potential optional alternative that
may be supported or validated separately, without becoming a dependency
or requirement.

MultiMC: is the environment the program currently uses; is the official
environment for current manual procedures; is the environment used for
qualification; is the environment used to produce reproducible evidence;
is the environment used in existing operational instructions; remains the
reference for documented tests unless a future explicit decision changes
that.

Prism Launcher: is not currently used by the project; does not replace
MultiMC in existing procedures; must not be presented as the current
environment; must not be presented as the source of evidence already
produced; is only a potentially compatible optional alternative; may be
considered in the future for users, testing, or distribution; is never a
dependency or requirement; does not currently hold the same qualification
status as MultiMC.

**Not to be stated in isolation** (each is misleading without the
MultiMC-current context above): "Prism Launcher is recommended"; "MultiMC
and Prism are equally validated"; "the project uses Prism"; "Prism
replaces MultiMC"; "Prism is the main environment."

This corrects `PLATFORM.md` (previously "Prism Launcher is unsupported for
this program") and `workspace-template/PROJECT_MEMORY.md` (previously "uso
do Prism Launcher é explicitamente rejeitado") — neither correction means
Prism is in current use or already equivalently qualified; see the
"Related records" section below. Documentation must also keep covering
manual installation and other Babric-compatible launchers. No module may
require Prism Launcher, MultiMC, or any specific launcher to install or
run.

### Shared code between modules

The program may have common *development-time* tooling — e.g.
`better-beta-build-tools`, `better-beta-test-kit`,
`better-beta-config-schema`, templates, shared validations, CI utilities,
logging conventions, compatibility tests — preferably acting at build time
or test time. Avoid a mandatory Better Beta runtime library. When shared
code must ship inside JARs: use per-module namespaces, code generation, or
safe relocation; avoid the same class under the same package in multiple
JARs; avoid classpath collisions; never create a hidden runtime
dependency.

### Module types need different integration levels

- **Simple mods with no configuration** (crash fixes, visual patches,
  performance/audio fixes): need not expose configuration at all.
- **Mods with client configuration** (HUD, chat, screenshots, tooltips,
  accessibility, visual preferences): may use the Companion as an optional
  GUI.
- **Mods with gameplay rules** (Harvester, inventory, crafting, building,
  storage): must separate client preference, authoritative server rule,
  administrative configuration, per-player state, and server-imposed
  limits.
- **Backports** (may register blocks/items/entities, alter networking,
  affect saves): must remain completely independent of the Companion to
  load and operate.

### Third-party mod compatibility

Prefer semantic integration via StationAPI conventions — tags (`c:logs`,
`c:ores/coal`, `c:ores/copper`, `c:ores/tin`, `c:ores/redstone`, etc.),
registries, events, public interfaces, and safe presence detection.
Specific integrations stay optional and isolated. When a third-party mod
is absent: none of its classes may load, no exception may occur, the
module must degrade safely. Test third-party-present, third-party-absent,
compatible version, and incompatible version in all cases.

### Distribution

Distribution must allow: installing a single module; installing several
modules; installing the whole collection; installing the Companion or
not; installing Mod Menu or not; installing GCAPI or not. Example: solo
Harvester ships as `harvester.jar` alone; a partial collection ships as
independent JARs; a collection with the Companion adds
`better-beta-companion.jar` alongside the same independent JARs. The
Companion never bundles the modules. A convenience package (ZIP or
launcher instance) may bundle them for distribution convenience, but the
JARs remain independent artifacts.

## Formal philosophy (verbatim, as confirmed by the owner)

> "O Better Beta Program é uma coleção modular. Cada módulo deve ser
> funcionalmente autônomo e possuir somente as dependências estritamente
> necessárias ao seu próprio escopo. Menus, launchers, frameworks de
> configuração e integrações gráficas são opcionais, substituíveis e não
> podem conter lógica essencial."

> "O Better Beta Companion é uma camada cliente opcional de apresentação,
> configuração e diagnóstico. Ele não é um runtime comum, não é uma
> autoridade de gameplay e não é necessário para carregar ou executar
> qualquer módulo."

> "A ausência do Companion, Mod Menu Babric, Glass Config API ou Prism
> Launcher não pode reduzir a funcionalidade central de nenhum módulo."

## Rejected alternatives

**A. A mandatory Better Beta Core at runtime.** Rejected: creates
coupling, increases mandatory dependencies, turns a central failure into
a systemic one, and contradicts modular installation.

**B. A separate configuration addon per mod** (the
`<module>.jar`/`<module>-config-ui.jar` pattern). Rejected: excess
artifacts, duplicated maintenance, fragmented UX, an excessive test
matrix.

**C. Mod Menu or GCAPI as mandatory dependencies.** Rejected: unnecessary
dependencies, incompatibility risk, breaks minimal installations, couples
the core to a graphical framework.

**D. A single monolithic mod containing the whole collection.** Rejected:
prevents granular choice, complicates bug isolation, increases conflicts,
mixes client and server policy, complicates independent updates.

## Consequences

- Every module (including the Harvester) keeps shipping as one
  independent artifact with no companion graphical JAR.
- A future Companion is architecturally authorized, but only as a
  presentation/diagnostic layer with a one-directional dependency
  (Companion → module), never the reverse.
- Mod Menu, GCAPI, and Glass Networking remain strictly optional,
  replaceable, and absent from any module's mandatory dependency graph.
- MultiMC remains the program's current, officially qualified environment.
  Two documents previously described Prism Launcher as
  unsupported/rejected; this ADR corrects that to "not currently used, not
  architecturally prohibited, a possible optional alternative for future
  separate validation" — it does not make Prism a currently-used or
  currently-qualified environment.
- Configuration remains file-based and autonomous per module; the
  Companion, if built, edits that same source of truth.
- Shared code stays a build/test-time concern by default; any shared
  runtime code must avoid classpath collisions and hidden dependencies.

## Restrictions

- No Mixin, mandatory entrypoint, gameplay service, or unconditionally
  loaded class may import Companion, Mod Menu, or GCAPI classes, in any
  module, including the Harvester.
- No module's `fabric.mod.json` may list the Companion, Mod Menu, GCAPI,
  or Glass Networking as a mandatory dependency.
- No module may require Prism Launcher, or any specific launcher, to
  install or run.
- No shared runtime library may become mandatory across modules.

## Risks

- A future Companion implementation could accidentally grow gameplay
  logic if module boundaries are not enforced in code review — mitigated
  by the "Companion is not a core" restriction above and by validation
  criteria below.
- GCAPI or Mod Menu could become unmaintained; the Companion's
  substitutability requirement exists specifically to bound this risk.
- Per-module configuration file proliferation (`config/betterbeta/*`)
  needs a documented, shared *convention* (not a shared mandatory
  library) to stay consistent — left as future work for
  `better-beta-config-schema` (build/test-time tooling), not resolved
  here.
- Prism Launcher's "optional alternative" status could be misread either
  as "currently in use" (overstating it) or as "architecturally
  prohibited" (the prior, now-corrected framing) — addressed by the
  "Launcher policy" section above, which states plainly that MultiMC is
  the current environment and Prism is neither in use nor forbidden.

## Validation criteria (for when the Companion is eventually built)

- Every module keeps loading, running, and passing its own gate with the
  Companion absent, Mod Menu absent, and GCAPI absent, in singleplayer,
  in authorized multiplayer, and on a dedicated server.
- No classloading error occurs in any of those absent-integration
  configurations.
- Removing the Companion removes only interface convenience — no
  gameplay mechanic regresses.
- No module's compiled bytecode references a Companion, Mod Menu, or
  GCAPI class from an unconditionally-loaded class, a Mixin, or a
  mandatory entrypoint.
- The Companion can be swapped for a different implementation (or
  removed entirely) without any module needing a source change.

## Impact on the Harvester

No per-module graphical addon (`harvester-config-ui.jar` or similar) will
ship. The Harvester's existing direction is unaffected and reaffirmed:
StationAPI-based networking (`Q0008`, `DECIDED`), authoritative server,
minimal client-sent state, individual (never consolidated) drops produced
by the world-owning authority (`Q0009`, `DECIDED`). Nothing in the current
`core`/`client`/`mixin` code (BFS, `BlockTags.LOGS` classification,
`NeighborhoodPolicy`) is a dependency of any future Companion, and the
Harvester must never import Companion/Mod Menu/GCAPI classes when its own
configuration system (still to be implemented) is built.

## Impact on other modules

Every future module (client-only, server-only, or with authoritative
gameplay rules) must be designed from its first commit to run standalone,
with file-based configuration, and without importing Companion/Mod
Menu/GCAPI classes from any Mixin, mandatory entrypoint, or gameplay
service. Modules with client-only configuration (HUD, chat, tooltips,
etc.) may adopt the optional Companion interface once it exists, but must
work fully via their own configuration file before that.

## Impact on backports

Backports (block/item/entity registration, networking changes, save
impact) must remain completely independent of the Companion to load and
operate — the Companion may, at most, offer them a diagnostic/config
convenience layer, never a functional dependency.

## Migration strategy if the Companion's interface changes

Because `ConfigurableBetterBetaModule` (or an equivalent future interface)
is owned by the module, not the Companion, and modules never depend on
Companion classes, an interface change only affects: (1) the Companion
itself, and (2) modules that have opted to implement the interface. A
module implementing an older interface version keeps working standalone
regardless of Companion changes, since its own file-based configuration
remains authoritative; the Companion is responsible for supporting
multiple interface versions or gracefully skipping modules it can no
longer introspect, never the reverse. No module is ever required to
follow a Companion migration to keep functioning on its own.

## Gates before implementing the Companion

Not implemented now. Before implementation: (1) stabilize the Harvester;
(2) stabilize the Harvester's configuration model; (3) complete break,
drops, and durability; (4) complete keybinding; (5) complete authoritative
multiplayer; (6) test on a dedicated server; (7) implement at least two
more configurable modules; (8) identify real shared patterns; (9) define a
minimal public API; (10) prove compatibility with Mod Menu and GCAPI; (11)
test complete absence of both integrations; (12) test classloader
conflicts. The Companion is built only once real shared needs exist, not
from anticipation alone.

## Related records

- `docs/operations/OPEN_QUESTIONS.md` (Q0008, Q0009 — unaffected,
  cross-referenced for multiplayer/drop authority)
- `docs/decisions/0001-canonical-catalog-and-profiles.md` (catalog
  authority; "Better Beta Profiles" cross-reference)
- `docs/decisions/0002-block-break-hook-selection.md` (Harvester hook and
  multiplayer authority, unaffected)
- `MODULE_CATALOG.md`, `ROADMAP.md`, `PLATFORM.md`, `DEPENDENCY_POLICY.md`
- `docs/worklog/2026-07-17-module-autonomy-and-companion-consolidation.md`

## Historical note

This ADR does not reverse a prior mandatory-dependency decision — none
existed. It closes, in writing and before a second configurable module is
built, a question that was previously only implicit in `README.md` and
`DEPENDENCY_POLICY.md` ("no mandatory Better Beta Core"), and additionally
corrects two documents that described Prism Launcher more restrictively
(as unsupported/rejected) than the policy confirmed here (optional,
recommended).
