# Reference acquisition register

> [!NOTE]
> This register predates and is narrower than the full technical reference
> corpus established 2026-07-16. The canonical, complete index (all sources,
> applicability classification, exact pinned commits, and known checkout
> mismatches) is
> [`better-beta-program/docs/sources/TECHNICAL_REFERENCE_INDEX.md`](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/sources/TECHNICAL_REFERENCE_INDEX.md),
> with a compact lookup table in
> [`REFERENCE_MANIFEST.md`](file:///C:/Users/Samuel/Software/minecraft_modding/better-beta-program/docs/sources/REFERENCE_MANIFEST.md).
> This file remains accurate for the StationAPI-focused acquisitions it
> already documents but is no longer updated as the general manifest.

This register documents all independent research references checked out in `_reference/`. These repositories are used solely for understanding APIs, structure patterns, and tool configurations. **No code has been copied from any reference into the Harvester mod.**

## Checked Out References Registry

| Reference Destination | Remote URL | Checked Out Commit / Tag | Commit Date | License Classification | Purpose & Rationale | Code Copied? |
| --- | --- | --- | --- | --- | --- | --- |
| `_reference/stationapi` | `https://github.com/ModificationStation/StationAPI.git` | `12ce2d463d7653968208001afa5e6e5401e020fc` | 2026-06-29 | MIT | Primary StationAPI codebase reference; used to verify events, registries, and platform hooks. | **No** |
| `_reference/stationapi-example-mod` | `https://github.com/calmilamsy/stationapi-example-mod.git` | `45ea22e0a0b2af04a3d06eaa9536b13704de3ea8` | 2026-06-04 | CC0-1.0 | Standard starting template recommended by the StationAPI community for mod layouts. | **No** |
| `_reference/babric/prism-instance` | `https://github.com/babric/prism-instance.git` | `c6d4243476f2bb94f87405a79eacb362827235bd` | 2026-06-17 | None (No license file) | Babric launcher configuration and MultiMC compatibility/import instructions. | **No** |
| `_reference/babric/babric-loom-plugin` | `https://github.com/babric/babric-loom-plugin.git` | `7dba08040ab18114e9da974cf1ac29223965ae8f` | 2025-10-30 | None (No license file) | Gradle Loom extension for Babric; researched for build compatibility. | **No** |
| `_reference/babric/intermediary` | `https://github.com/babric/intermediary.git` | `31c6df19820fa8566bea88a807bb777b32f92e05e` | 2023-01-25 | CC0-1.0 | Babric intermediary mapping definitions; researched to verify namespace patterns. | **No** |
| `_reference/babric/biny-mappings` | `https://github.com/calmilamsy/biny-mappings.git` | `bdae1bc94e90ad2cac94b4f11b01b2cad8e7a554` | 2026-02-16 | CC0-1.0 | Named mappings used by StationAPI; researched to align tool and block symbols. | **No** |

## Compliance Statement

In accordance with `docs/ETHICS_AND_SCOPE.md` and `docs/LEGAL_AND_LICENSE_POLICY.md`, these resources serve purely as interoperability references. No assets, classes, or decompiled/reengineered source code segments have been copied, adapted, or versioned from these paths.
