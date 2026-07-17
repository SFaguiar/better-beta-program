# Mapping guide

How to resolve a class/method/field name across the mapping layers this
project uses, and where each layer lives locally.

## The layers, in resolution order

1. **Obfuscated names** — the raw names inside the Mojang-distributed Beta
   1.7.3 JARs. Never versioned, never redistributed (see
   `docs/LEGAL_AND_LICENSE_POLICY.md`). Exist only as the input the toolchain
   remaps from.
2. **Intermediary** (`babric/intermediary`) — stable, semantically-empty
   names (`net/minecraft/unmapped/C_XXXXXXXX`) that stay constant across
   mapping updates. This is what Loom actually compiles Mixins and
   Access Wideners against internally; it is the layer that makes a Mixin
   survive a mapping-name change.
   - Local: `_reference/babric/intermediary` (`master`,
     `31c6df19820fa8566bea88a807bb777b32f92e05e`).
3. **Biny (named) mappings** (`calmilamsy/biny-mappings`) — human-readable
   names (`net/minecraft/client/InteractionManager`, etc.), Tiny v2 format,
   `intermediary` → `named` columns. This is what you read and write in
   source code and in this documentation.
   - Development tracking: `_reference/babric/biny-mappings` (`b1.7.3`,
     `bdae1bc94e90ad2cac94b4f11b01b2cad8e7a554`).
   - **Pinned to the exact version this project uses**
     (`mappings_version=b1.7.3+e1fe071`):
     `_reference/mappings/biny-mappings-pinned`
     (`e1fe071e36a7be170bc5d8351b33d9cda43d52b0`). **Cite this one**, not the
     development-tracking checkout, for any claim about current mapped names.
   - **Format differs between these two checkouts — corrected 2026-07-17.**
     The pinned commit (2025-07-19) ships mappings as **per-class Enigma
     `.mapping` files** under `mappings/net/...` (one file per mapped
     class); there is **no single `b1.7.3.tiny` file** in this checkout.
     The development-tracking checkout's later HEAD (2026-02-16) ships a
     **single Tiny v2 file** instead
     (`mappings/b1.7.3.tiny`) — the project apparently migrated formats
     between the pinned commit and the later development HEAD. Do not
     assume the pinned checkout has a `.tiny` file; confirmed by direct
     listing (`find _reference/mappings/biny-mappings-pinned/mappings`
     returns only the `argo/`, `net/`, `paulscode/` package directories,
     no top-level file).
4. **Legacy MCP names** — the historical Beta-era community mapping used by
   ModLoader/MCP-based mods (including the legacy Harvester 1.x, preserved
   only as behavioral prose per `LEGACY_CONTAINMENT.md`). MCP names are
   **not** derivable mechanically from Biny names — there is no shared
   intermediary layer between the two toolchains. Treat any MCP↔Biny name
   correspondence as `STRONG_INFERENCE` at best (role/behavior match) unless
   independently confirmed by reading both the MCP-era decompiled method (as
   already preserved in `_legacy/harvester-remediation/docs/HOOK.md` prose)
   and the Biny-mapped method's Mixin usage — never by name similarity alone.

## Where the actual mapping files are

- **Pinned commit** (`biny-mappings-pinned`, `e1fe071e3...` — the one this
  project actually depends on): **per-class Enigma `.mapping` files** under
  `_reference/mappings/biny-mappings-pinned/mappings/net/...` (one file per
  mapped class, e.g.
  `mappings/net/minecraft/server/network/ServerPlayerInteractionManager.mapping`).
  There is no single Tiny file in this checkout — confirmed 2026-07-17.
- **Development-tracking checkout** (`babric/biny-mappings`, later HEAD):
  a single Tiny v2 file,
  `_reference/babric/biny-mappings/mappings/b1.7.3.tiny`
  (`tiny 2 0 intermediary named`). This format **does not exist** at the
  pinned commit — only cite this file when explicitly discussing the
  development-tracking checkout, never as if it were the pinned source.
- Intermediary-only file: `_reference/babric/intermediary/mappings/b1.7.3.tiny`
  (Tiny v1: `v1 intermediary glue server client` — no descriptive names, only
  obfuscated↔intermediary correspondence).

## How to look up a name

Given a class/method you've seen referenced (in a StationAPI Mixin, in
project code, or in this documentation), against the **pinned** Enigma
`.mapping` files:

1. Find the file for the named class under
   `_reference/mappings/biny-mappings-pinned/mappings/net/...` (path
   mirrors the named package, e.g. `SingleplayerInteractionManager` lives
   at `mappings/net/minecraft/client/SingleplayerInteractionManager.mapping`).
   Enigma format:
   ```text
   CLASS <intermediary class> <named class>
       FIELD <intermediary field> <named field> <descriptor>
       METHOD <intermediary method> <named method> <descriptor>
           ARG <index> <name>
   ```
2. Note the JVM descriptor after the method names (e.g. `(III)Z`) — this is
   the exact signature, required to disambiguate overloads and to write a
   correct `@Mixin` `method =` target.
3. To confirm client-vs-server side: the class's package
   (`net.minecraft.client...` vs `net.minecraft.server...`) is authoritative
   in this mapping scheme — do not infer side from class name alone if the
   package doesn't make it explicit (a few classes, e.g. shared `World`
   logic, are common to both sides).
4. If you only have an **intermediary** name
   (`net/minecraft/class_NNN` or `method_NNNN`), search the class's own
   `.mapping` file for that intermediary token — the named counterpart is
   the next column on the same line. If you don't know which class file to
   open, `grep -r` the intermediary token across
   `_reference/mappings/biny-mappings-pinned/mappings/`.
5. **A method may be declared on a superclass, not the subclass you expect
   a Mixin to target.** Confirmed case:
   `breakBlock(IIII)Z` (`method_1716`) is declared on
   `net/minecraft/client/InteractionManager` (`class_504`), **not** on
   `SingleplayerInteractionManager`/`MultiplayerInteractionManager`
   themselves — those two subclasses' `.mapping` files have zero `METHOD`
   entries for it. A `@Mixin(SingleplayerInteractionManager.class)`
   targeting an inherited method is standard Sponge Mixin usage; always
   check the superclass's `.mapping` file if the subclass file doesn't
   declare the method you're looking for.
6. If you only have a **legacy MCP name** (from
   `_legacy/harvester-remediation/docs/HOOK.md` or similar), do **not**
   assume a 1:1 mapping. Identify the method's *role* (e.g. "the one place
   that resolves a player's block break in singleplayer") and independently
   confirm the Biny-mapped candidate by reading its StationAPI Mixin usage
   (which class/method StationAPI itself already targets for related
   behavior) — see
   `better-beta-program/docs/worklog/2026-07-16-block-break-hook-research-revision.md`
   for a worked example (`PlayerControllerSP.sendBlockRemoved` → confirmed,
   by code, to correspond to
   `net.minecraft.client.SingleplayerInteractionManager.breakBlock`).

## Worked example

- Legacy MCP name: `net.minecraft.src.PlayerControllerSP.sendBlockRemoved(int,int,int,int)`
- Intermediary: not resolved in this guide (would require cross-referencing
  a period-correct MCP↔obfuscated mapping, out of scope — the legacy code is
  prose evidence only, never a source to port from).
- Biny (named), confirmed by code role, not name similarity:
  `net.minecraft.client.SingleplayerInteractionManager.breakBlock(int x, int y, int z, int distance): boolean`
- Descriptor: `(IIII)Z`
- Side: client, singleplayer-only (no server-side equivalent exists in Beta
  1.7.3 — see the ADR 0002 revision worklog for why this is `PROVEN`, not
  assumed).

## Common pitfall this guide exists to prevent

Do not assume a class name that "sounds right" (e.g.
`ServerPlayerInteractionManager` "sounds like" it should be the singleplayer
analog of a legacy client-only hook) is correct without reading the actual
mapped class hierarchy and, where available, existing StationAPI Mixin
targets on it. This exact mistake was made and corrected once already in
this project — see `docs/decisions/0002-block-break-hook-selection.md`
Revision 2 for the full account.
