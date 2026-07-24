# Dependency policy

Dependencies must be necessary, compatible with the qualified Beta stack, fixed to exact versions, traceable to a primary source, and license-compatible. Record origin URL, tag or commit, license, side, rationale, rejected alternatives, conflicts, and binary SHA-256 when downloaded.

Do not bundle Minecraft, launcher libraries, third-party JARs, decompiled sources, or dependency source as project-owned code. Prefer the platform APIs already present. A shared Better Beta Core may never become mandatory.

No module may declare a mandatory dependency on: the Better Beta Companion (or Config Hub); Mod Menu Babric; Glass Config API; Glass Networking; Prism Launcher; another Better Beta module without an explicit functional need; or any shared Better Beta runtime library. Babric/Fabric Loader is the only mandatory platform; StationAPI is mandatory only for modules that genuinely need it. See `docs/decisions/0003-module-autonomy-and-optional-companion.md` for the full decision, rationale, and validation criteria.

Upgrades are compatibility decisions supported by builds and manual evidence, not automatic adoption of the newest version.
