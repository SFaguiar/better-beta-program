# Harvester repository audit

- Audit date: 2026-07-16
- Authoritative modern repository: `minecraft-b1.7.3-harvester` inside this workspace
- Remote: `https://github.com/SFaguiar/minecraft-b1.7.3-harvester.git`
- Modern main at audit: `2a70bc8d929d19d7ab1d718d863627a8f2f52570`
- Working tree: clean and synchronized with `origin/main`
- Tags: none in the clean repository

## Findings

The modern repository is a deliberately recreated clean-room repository containing only original policy, parity, containment, security, and prohibited-file checking material. `git ls-files`, object-name review, and working-tree binary search found no JAR, class, archive, Minecraft tree, MCP tree, or decompiled vanilla source.

The legacy bundle identifies stable tag `v1.0.0` and stable implementation commit `186f99402541aae93ee70ae137dbee1c31ce0655`. Its tracked tree includes original Harvester material but also `PlayerControllerSP.java`, a vanilla base edit, and `MLProp.java` from the ModLoader-era integration surface. Existing containment evidence classifies the old published lineage as unsafe for the modern public history.

An external legacy checkout and the quarantined remediation checkout still contain stale remotes that now name the clean GitHub repository. They are not authoritative and must not be pushed. They remain untouched.

## History decision

This is Case B: preserve the legacy history privately and continue Harvester 2.0 in the already-created clean repository with new history. Do not recreate `legacy/modloader-1.x` inside the clean public repository, because doing so would import the prohibited lineage. The clean repository's ADRs 0001 and 0002 are the controlling record.

The StationAPI foundation will use a short `port/stationapi-v2` branch only after the candidate platform successfully resolves. No tag is altered and no history is rewritten.

## Backup

- File: `_legacy/harvester-backups/minecraft-b1.7.3-harvester-v1.0.0-2026-07-16.bundle`
- Size: 25,022 bytes
- SHA-256: `36229A16C9B430B954FB5934AA474C4AEBAD43689B268C3B8AD223ACF6E4A05A`
- Verification: `git bundle verify` reports four refs and complete history using SHA-1 object IDs.
- Publication: prohibited; private evidence only.
