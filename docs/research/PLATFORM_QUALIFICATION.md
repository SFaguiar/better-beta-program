# Platform qualification

- Qualification date: 2026-07-16
- Target: Minecraft Java Edition Beta 1.7.3, client and dedicated server
- Status: **Build-qualified**. `Babric Clean` and `StationAPI Baseline` client
  launches in MultiMC are **PROVEN** (direct operator confirmation). Harvester
  client launch, world creation, a development dedicated server via Gradle/Loom
  `runServer` is **PROVEN** (see
  `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-runserver-runtime.md`),
  a dedicated server in a clean install outside Loom, restart/removal, and hosted
  CI gates remain **PENDING/INCONCLUSIVE**.

## Qualified build tuple

| Dependency | Exact identity | Origin / license | Evidence and rationale | Status |
| --- | --- | --- | --- | --- |
| Java | Temurin 17.0.19+10 AMD64 | Eclipse Adoptium; GPL-2.0 with Classpath Exception | Absolute-path Java/javac/probe and full build pass | **PROVEN for build**; MultiMC client runtime PROVEN (Babric Clean, StationAPI Baseline); Harvester client/dedicated-server-outside-Loom runtime pending |
| Gradle Wrapper | 8.12.1 | Gradle; Apache-2.0 | Same line as StationAPI; distribution SHA-256 `8d97a97984f6cbd2b85fe4c60a743440a347544bf18818048e611f5288d46c94` | **PROVEN for build** |
| Fabric Loom | 1.10.5 | Fabric Maven/FabricMC; MIT | Maven module declares JVM 17; build passes | **PROVEN for build** |
| Babric Loom extension | 1.10.5 | Glass Babric Maven | Maven module declares JVM 17; build passes | **PROVEN for build** |
| Biny mappings | `b1.7.3+e1fe071:v2` | Glass Maven / mapping repository; CC0-1.0 | Exact StationAPI release mapping line; compile/remap pass | **PROVEN for build** |
| Fabric Loader | 0.18.4 | Fabric Maven/FabricMC; Apache-2.0 | Aligned with the official Babric Clean MultiMC package | **PROVEN for build**; `Babric Clean` MultiMC launch PROVEN (operator confirmation) |
| StationAPI | 2.0.0-alpha.6.2; tag `2fa8169dcdf80c8530a4730c2f84ea47de32a92e` | ModificationStation; MIT | Tagged alpha accepted for the active Beta API; build passes | **PROVEN for build**; `StationAPI Baseline` MultiMC launch PROVEN (operator confirmation); Harvester client launch pending |
| Sponge Mixin | `0.17.0+mixin.0.8.7` | Resolved through Fabric Loader; MIT | Dependency report; no direct conflicting runtime | **PROVEN for build**; no Mixin/metadata failure observed in StationAPI Baseline launch |
| MixinExtras | 0.5.0 | Resolved through Fabric Loader | Dependency report; transitive only | **PROVEN for build**; runtime pending for Harvester-specific paths |
| Log4j API | 2.17.2 | Maven Central; Apache-2.0 | Aligned logging backend | **PROVEN for build**; PROVEN in dev `runServer` (see test-evidence) |
| Log4j Core | 2.17.2 | Maven Central; Apache-2.0 | Required backend implementation for StationAPI | **PROVEN for build**; PROVEN in dev `runServer` (see test-evidence) |
| JUnit | 5.11.4 | Maven Central; EPL-2.0 | Unit test passes with Gradle 8.12.1 | **PROVEN for build** |

StationAPI transitively requires UnsafeEvents `e31096e`, TypeTools `0.8.3`, and Spasm `0.2.2`.

## Build evidence

With `JAVA_HOME` set to the absolute Temurin 17 path, `.\gradlew.bat clean check build` completed all tasks successfully. The final minimal remapped artifact was **4,793 bytes** with SHA-256 `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`. It contains only metadata with exact dependency predicates, empty Mixin configuration, entrypoint classes, and the audit-pending license notice.

## Remaining qualification gates (Runtime Verification)

- Client launch in MultiMC — `Babric Clean`: **PROVEN** (direct operator
  confirmation, 2026-07-16; no sanitized log preserved, so absence of
  non-fatal warnings is **INCONCLUSIVE**).
- Client launch in MultiMC — `StationAPI Baseline`: **PROVEN** (same basis as
  above).
- Client launch in MultiMC — `Harvester Dev Test`: **PENDING**.
- Dedicated server launch and entrypoint loading — development server via
  Gradle/Loom `runServer`: **PROVEN** (see
  `minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-runserver-runtime.md`;
  loaded StationAPI and the Harvester common/server entrypoints, reached
  `Done`, processed `stop`, saved chunks, exited cleanly).
- Dedicated server launch — clean install outside the Loom dev environment:
  **PENDING**.
- World creation and chunk validation with the Harvester artifact installed:
  **PENDING**.
- Mixins and metadata runtime validation — StationAPI Baseline in MultiMC: no
  failure observed (**PROVEN** by operator confirmation); Harvester-specific
  Mixins: **PENDING**.
- Sanitized logs capture and review — MultiMC client: **PENDING** (no client
  log preserved yet); dev `runServer`: **PROVEN** (sanitized report exists).
