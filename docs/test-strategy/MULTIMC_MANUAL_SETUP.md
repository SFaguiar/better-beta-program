# MultiMC manual setup and qualification

Do not use Prism Launcher for this qualification procedure. The evidence
and instructions in this document are specifically based on MultiMC.
Prism Launcher is not currently used or qualified by this procedure,
although it may be evaluated separately as an optional launcher in the
future; results produced on Prism must not be treated as automatically
equivalent to MultiMC evidence. Do not modify an existing instance in
place.

## Local layout template

- MultiMC root: `%USERPROFILE%\Software\MultiMC`
- Instances: `%USERPROFILE%\Software\MultiMC\instances`
- Libraries: `%USERPROFILE%\Software\MultiMC\libraries`
- Modern Java: `C:\Program Files\Eclipse Adoptium\jdk-17.0.19.10-hotspot\bin\javaw.exe`
- Legacy Java: `C:\Program Files\Eclipse Adoptium\jdk-8.0.492.9-hotspot\bin\javaw.exe`

Resolve `%USERPROFILE%` locally; do not publish the resolved personal path. `accounts.json`, account state, tokens, logs, worlds, screenshots, instance configuration, and downloaded libraries are sensitive/local and must never be versioned.

## Qualified import procedure

Use a checksum-recorded release archive from the Babric `prism-instance` repository. Despite its name, its README states that it should work in MultiMC. The inspected manifest contains Minecraft `b1.7.3`, LWJGL `2.9.4+legacyfabric.17`, Babric `b1.7.3`, intermediary `b1.7.3`, and Loader `0.18.4`.

For every new instance:

1. Open MultiMC and choose **Add Instance**.
2. Select **Import from zip**, browse to the qualified archive, and enter the exact name below.
3. Select the instance and open **Edit Instance → Settings**.
4. Enable the per-instance Java override and browse **Java path** to the modern Java path above.
5. Choose **Test** and confirm 64-bit Java 17.0.19.
6. Do not bypass compatibility checks unless this exact Java is rejected; record any bypass.
7. Add only the listed mods through **Loader mods**. Never add StationAPI as a jar mod/component edit.
8. Launch, reach the expected state, close normally, and retain only sanitized evidence.

| Instance | Mods | Expected result |
| --- | --- | --- |
| `b1.7.3 - Babric Clean` | Loader only | Main menu; no loader exception. **PROVEN** (direct operator confirmation, 2026-07-16). |
| `b1.7.3 - StationAPI Baseline` | StationAPI 2.0.0-alpha.6.2 only | StationAPI initializes; no Mixin/metadata failure. **PROVEN** (direct operator confirmation, 2026-07-16). |
| `b1.7.3 - Harvester Dev Test` | StationAPI plus current local Harvester artifact | See entrypoint checklist below; disposable worlds only. **PENDING**. |
| `b1.7.3 - Harvester Release Test` | StationAPI plus one checksum-identified candidate from clean files | No developer-cache dependency |
| `b1.7.3 - Better Beta Compatibility` | Current qualified compatibility set | No keybind/config/Mixin conflict |

### Entrypoint checklist per context (do not expect all three simultaneously)

A given launch context only loads the entrypoints applicable to its side —
never all three at once:

```text
Cliente MultiMC (b1.7.3 - Harvester Dev Test):
- common entrypoint: esperado;
- client entrypoint: esperado;
- dedicated-server entrypoint: não esperado.

Gradle/Loom runServer (evidência já preservada em
minecraft-b1.7.3-harvester/docs/test-evidence/2026-07-16-runserver-runtime.md):
- common entrypoint: esperado;
- server entrypoint: esperado;
- client entrypoint: não esperado.
```

Return instance name, Java test result, **Edit Instance → Version** component versions, and the sanitized `latest.log` segment from loader start through the expected state. Never return account files, tokens, usernames, or worlds.

The legacy ModLoader instance remains separate and uses the Java 8 path. It is never used to validate the port.
