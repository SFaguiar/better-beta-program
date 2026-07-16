# Reference acquisition register

Prepared before cloning on 2026-07-16. Exact commit IDs and post-clone license verification are appended during qualification.

| URL | Purpose | License reported upstream | Destination |
| --- | --- | --- | --- |
| `https://github.com/ModificationStation/StationAPI.git` | Primary StationAPI API, metadata, event, Mixin, client, and server reference | MIT | `_reference/stationapi` |
| `https://github.com/calmilamsy/stationapi-example-mod.git` | Community StationAPI starting pattern recommended by the ecosystem | CC0-1.0 | `_reference/stationapi-example-mod` |
| `https://github.com/babric/prism-instance.git` | Babric launcher package; README explicitly includes MultiMC import instructions despite the repository name | No license file observed before clone; configuration is research-only pending verification | `_reference/babric/prism-instance` |
| `https://github.com/babric/babric-loom-plugin.git` | Babric Gradle plugin/Ploceus lineage and compatibility evidence | License to be verified from the checked-out repository before reuse | `_reference/babric/babric-loom-plugin` |
| `https://github.com/babric/intermediary.git` | Babric intermediary mapping lineage | CC0-1.0 | `_reference/babric/intermediary` |
| `https://github.com/calmilamsy/biny-mappings.git` | Named Beta mappings used by the StationAPI example | CC0-1.0 | `_reference/babric/biny-mappings` |

These are independent research checkouts. They are never copied into Harvester as project-owned code. Absence or ambiguity of a license means no copying, modification, or redistribution; factual compatibility observations may still be documented.
