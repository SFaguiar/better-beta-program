# Release policy

Use SemVer, annotated tags, reproducible Gradle Wrapper builds, and SHA-256 checksums. A release candidate must pass CI, metadata/Mixin validation, prohibited-file and secret checks, client and dedicated-server execution, clean installation, documented compatibility, and its manual matrix.

CI artifacts are test artifacts, not stable releases. No GitHub Release, stable claim, or published tag is made without human approval. Never rewrite a published tag or force-push release history.
