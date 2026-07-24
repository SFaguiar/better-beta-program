# Environment setup

Qualification date: 2026-07-16 (America/Sao_Paulo).

## Machine inventory

| Component | Qualified state |
| --- | --- |
| Windows | Windows 10 Home, version 25H2, build 26200.8875; AMD64. The registry product label and build family are inconsistent, so both values are retained as evidence. |
| Git | 2.55.0.windows.3. Global configuration contains editor, user name, and user email; values are intentionally not reproduced. |
| GitHub CLI | 2.96.0. Authentication was invalid at the audit point and must be repaired through the normal web flow before remote creation. |
| Codex CLI | 0.144.4. Workspace writes are scoped to this workspace; elevated operations require approval. |
| Gradle | No global Gradle installation detected. Projects must use their checked-in wrapper. |
| MultiMC | `%USERPROFILE%\Software\MultiMC`; instances in `instances`, libraries in `libraries`. Global Java is currently the unqualified `javaw`; existing instances are not modified automatically. |
| IntelliJ IDEA | IntelliJ IDEA 2026.1.4, build 261.26222.65, installed at `C:\Program Files\JetBrains\IntelliJ IDEA 2026.1.4`. Bundled JetBrains Runtime 25.0.3 is present. |

## Java separation

The system maintains separate Java installations for different projects and targets:

1. **Java 8 (Legado)**: Used exclusively for maintaining the legacy MCP/ModLoader environment.
   - Path: `C:\Program Files\Eclipse Adoptium\jdk-8.0.492.9-hotspot\bin\java.exe`
   - Compiler: `C:\Program Files\Eclipse Adoptium\jdk-8.0.492.9-hotspot\bin\javac.exe`

2. **Java 17 (Better Beta)**: Used for all modern Babric/StationAPI development and builds.
   - Path: `C:\Program Files\Eclipse Adoptium\jdk-17.0.19.10-hotspot\bin\java.exe`
   - UI Runtime: `C:\Program Files\Eclipse Adoptium\jdk-17.0.19.10-hotspot\bin\javaw.exe`
   - Compiler: `C:\Program Files\Eclipse Adoptium\jdk-17.0.19.10-hotspot\bin\javac.exe`

3. **Java Global do Sistema (Java 21)**: Pre-existing Temurin 21 installation.
   - **Status**: Left completely unmodified. The system `PATH` and machine `JAVA_HOME` env variables remain pointed to Java 21. Better Beta builds and IDE setups must select and use the Java 17 paths explicitly by absolute path. Java 21 is not a requirement, toolchain, or restriction of the project.

Validation of Java 17 was performed by passing its absolute path, confirming that it executes and reports `17.0.19` on `amd64`.

## Installation records

Temurin 17 was acquired through WinGet package `EclipseAdoptium.Temurin.17.JDK`, version `17.0.19.10`.

- Proposed command: `winget install --id EclipseAdoptium.Temurin.17.JDK --version 17.0.19.10 --exact`
- Installer SHA-256: `CCD97A7E313381A84E3567FFE10AD562884E399CC1FB1B4C5FA417DE49EFAC78`
- Destination: `C:\Program Files\Eclipse Adoptium\jdk-17.0.19.10-hotspot`
- Audit log: `_downloads/temurin-17.0.19.10-install.log`

IntelliJ was acquired through WinGet package `JetBrains.IntelliJIDEA`, version `2026.1.4`.

- Proposed command: `winget install --id JetBrains.IntelliJIDEA --version 2026.1.4 --exact`
- Installer SHA-256: `E86473DD1AA946359CAD5E8F8FD92AAD631654AC4AE91370D39E26CA9FF5C306`
- Destination: `C:\Program Files\JetBrains\IntelliJ IDEA 2026.1.4`

## IntelliJ project configuration

For every modern project, set the Project SDK and Gradle JVM to the Temurin 17 directory above. Do not select the IDE's bundled runtime or the system default Java 21 for Gradle builds. Install the Minecraft Development plugin only after verifying its compatibility with this IntelliJ build.

## Sensitive local state

Do not version MultiMC `accounts.json`, instance credentials, worlds, logs, crash reports, screenshots containing account data, IDE user settings, installers, launcher libraries, or any Minecraft-distributed binary/source material.
