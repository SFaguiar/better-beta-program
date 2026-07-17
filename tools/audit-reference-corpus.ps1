<#
.SYNOPSIS
    Read-only audit of the local technical reference corpus under _reference/.

.DESCRIPTION
    Walks every Git checkout under <workspace>\_reference, reporting remote URL,
    branch (or detached HEAD note), full commit hash, commit date, dirty state,
    presence of a LICENSE file, and whether the path is missing entirely.

    Also separately discovers bare mirror repositories (directories ending in
    ".git" with no working tree, e.g. a `git clone --mirror` snapshot). A bare
    mirror has no working tree, so it cannot be "dirty" and is never subject to
    filesystem filename restrictions (e.g. NTFS-invalid characters) that can
    prevent a normal checkout from materializing every file on disk. Where a
    bare mirror exists alongside a normal working checkout of the same
    upstream, the mirror is the canonical integrity reference for that
    source's object graph - the working checkout is only a convenience copy
    for reading/searching, and any dirty state on it (e.g. a permanently
    unmaterializable file) does not by itself indicate corruption as long as
    the mirror's object for that path is intact.

    This script is READ-ONLY by design. It never clones, pulls, fetches, resets,
    checks out, deletes, or moves anything. It only reads Git metadata that is
    already on disk.

.PARAMETER Detailed
    When set, also prints the remote-tracking branch, ahead/behind counts
    (computed from already-fetched refs only - no network access), and the
    first line of any LICENSE-like file found.

.PARAMETER WorkspaceRoot
    Root of the Better Beta workspace. Defaults to the parent directory of the
    better-beta-program repository that contains this script.

.EXAMPLE
    ./audit-reference-corpus.ps1

.EXAMPLE
    ./audit-reference-corpus.ps1 -Detailed
#>

[CmdletBinding()]
param(
    [switch]$Detailed,
    [string]$WorkspaceRoot
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not $WorkspaceRoot) {
    # This script lives at <workspace>\better-beta-program\tools\audit-reference-corpus.ps1
    $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
    $WorkspaceRoot = Resolve-Path (Join-Path $scriptDir '..\..')
}

$referenceRoot = Join-Path $WorkspaceRoot '_reference'

if (-not (Test-Path -LiteralPath $referenceRoot)) {
    Write-Warning "No _reference directory found at '$referenceRoot'. Nothing to audit."
    return
}

Write-Host "Auditing (read-only): $referenceRoot" -ForegroundColor Cyan
Write-Host "No clone, pull, fetch, reset, checkout, or delete will be performed." -ForegroundColor DarkGray
Write-Host ''

function Get-LicenseSummary {
    param([string]$RepoPath)

    $candidates = @('LICENSE', 'LICENSE.md', 'LICENSE.txt', 'COPYING', 'COPYING.md')
    foreach ($name in $candidates) {
        $full = Join-Path $RepoPath $name
        if (Test-Path -LiteralPath $full -PathType Leaf) {
            try {
                $firstLine = (Get-Content -LiteralPath $full -TotalCount 1 -ErrorAction Stop)
                return [pscustomobject]@{ Found = $true; File = $name; FirstLine = $firstLine }
            } catch {
                return [pscustomobject]@{ Found = $true; File = $name; FirstLine = '(unreadable)' }
            }
        }
    }
    return [pscustomobject]@{ Found = $false; File = $null; FirstLine = $null }
}

function Invoke-GitReadOnly {
    param(
        [string]$RepoPath,
        [string[]]$GitArgs
    )
    # Every call here is a read-only Git subcommand (status/log/remote/rev-parse/
    # symbolic-ref/diff --stat). None of them mutate the repository or hit the
    # network (no fetch/pull/clone is ever invoked by this script).
    # Expected-failure cases (e.g. no upstream configured, detached HEAD) are
    # common and not a script error, so this always returns normally with an
    # ExitCode the caller checks - it never throws.
    try {
        $output = & git -C $RepoPath @GitArgs 2>$null
        return @{ Output = $output; ExitCode = $LASTEXITCODE }
    } catch {
        return @{ Output = $null; ExitCode = 1 }
    }
}

# Discover every directory that is itself a Git checkout (has a .git entry,
# whether a directory for a normal clone or a file for a worktree).
$gitDirs = Get-ChildItem -LiteralPath $referenceRoot -Recurse -Force -Directory -ErrorAction SilentlyContinue |
    Where-Object {
        $gitPath = Join-Path $_.FullName '.git'
        Test-Path -LiteralPath $gitPath
    } |
    Sort-Object FullName

if (-not $gitDirs) {
    Write-Warning "No Git checkouts found under '$referenceRoot'."
    return
}

$results = New-Object System.Collections.Generic.List[object]
$movingRefWarnings = New-Object System.Collections.Generic.List[string]

foreach ($dir in $gitDirs) {
    $relativePath = $dir.FullName.Substring($referenceRoot.Length).TrimStart('\', '/')

    $remote = (Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('remote', 'get-url', 'origin')).Output
    if ($LASTEXITCODE -ne 0 -or -not $remote) { $remote = '(no origin remote)' }

    $branchResult = Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('symbolic-ref', '--short', '-q', 'HEAD')
    $branch = if ($branchResult.ExitCode -eq 0) { $branchResult.Output } else { '(detached HEAD)' }

    $head = (Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('rev-parse', 'HEAD')).Output
    $commitDate = (Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('log', '-1', '--format=%cI')).Output

    $statusPorcelain = (Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('status', '--porcelain')).Output
    $dirtyCount = @($statusPorcelain | Where-Object { $_ }).Count
    $isDirty = $dirtyCount -gt 0

    $license = Get-LicenseSummary -RepoPath $dir.FullName

    $tagsAtHead = (Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('tag', '--points-at', 'HEAD')).Output
    $tagsAtHead = ($tagsAtHead | Where-Object { $_ }) -join ', '

    $isMovingRef = $branch -notlike '(detached*' -and -not $tagsAtHead
    if ($isMovingRef) {
        $warningText = "'$relativePath' is on branch '$branch' with no tag at HEAD - treat as a moving reference; confirm the exact commit is still the one recorded in TECHNICAL_REFERENCE_INDEX.md."
        $movingRefWarnings.Add($warningText) | Out-Null
    }

    $entry = [pscustomobject]@{
        Path        = $relativePath
        Remote      = $remote
        Branch      = $branch
        HEAD        = $head
        CommitDate  = $commitDate
        Dirty       = $isDirty
        DirtyFiles  = $dirtyCount
        TagsAtHead  = $tagsAtHead
        License     = if ($license.Found) { $license.File } else { '(none found)' }
    }
    $results.Add($entry) | Out-Null

    Write-Host "=== $relativePath ===" -ForegroundColor Yellow
    Write-Host "  Remote:      $remote"
    Write-Host "  Branch:      $branch$(if ($tagsAtHead) { " (tag: $tagsAtHead)" })"
    Write-Host "  HEAD:        $head"
    Write-Host "  Commit date: $commitDate"
    Write-Host "  Dirty:       $(if ($isDirty) { "YES ($dirtyCount changed files)" } else { 'no' })" -ForegroundColor $(if ($isDirty) { 'Red' } else { 'Green' })
    Write-Host "  License:     $(if ($license.Found) { $license.File } else { 'NOT FOUND' })" -ForegroundColor $(if ($license.Found) { 'Green' } else { 'DarkYellow' })

    if ($Detailed) {
        $upstream = (Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('rev-parse', '--abbrev-ref', '--symbolic-full-name', '@{u}')).Output
        if ($LASTEXITCODE -eq 0 -and $upstream) {
            Write-Host "  Upstream:    $upstream"
            $counts = (Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('rev-list', '--left-right', '--count', "HEAD...$upstream")).Output
            if ($LASTEXITCODE -eq 0) {
                Write-Host "  Ahead/behind (local refs only, no fetch performed): $counts"
            }
        } else {
            Write-Host "  Upstream:    (none configured, or detached)"
        }
        if ($license.Found -and $license.FirstLine) {
            Write-Host "  License first line: $($license.FirstLine)"
        }
    }

    Write-Host ''
}

# Discover bare mirror repositories: directories named "*.git" (but not the
# literal ".git" metadata folder of a normal checkout) that are themselves a
# bare repository. These have no working tree and are read exactly like any
# other repo via `git -C <path>`, except "status --porcelain" (dirty state)
# does not apply to them.
$bareCandidates = Get-ChildItem -LiteralPath $referenceRoot -Recurse -Force -Directory -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -like '*.git' -and $_.Name -ne '.git' } |
    Sort-Object FullName

$bareResults = New-Object System.Collections.Generic.List[object]

foreach ($dir in $bareCandidates) {
    $isBare = (Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('rev-parse', '--is-bare-repository')).Output
    if ($isBare -ne 'true') { continue }

    $relativePath = $dir.FullName.Substring($referenceRoot.Length).TrimStart('\', '/')
    $remote = (Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('remote', 'get-url', 'origin')).Output
    if (-not $remote) { $remote = '(no origin remote)' }
    $head = (Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('rev-parse', 'HEAD')).Output
    $commitDate = (Invoke-GitReadOnly -RepoPath $dir.FullName -GitArgs @('log', '-1', '--format=%cI')).Output

    # Best-effort: if a sibling working checkout shares this mirror's base name
    # (e.g. "mixin-wiki.mirror.git" next to "mixin-wiki"), note the pairing.
    $pairedCheckout = $null
    if ($dir.Name -match '^(?<base>.+)\.mirror\.git$') {
        $candidatePath = Join-Path $dir.Parent.FullName $Matches.base
        if (Test-Path -LiteralPath (Join-Path $candidatePath '.git')) {
            $pairedCheckout = ($candidatePath.Substring($referenceRoot.Length)).TrimStart('\', '/')
        }
    }

    $bareEntry = [pscustomobject]@{
        Path           = $relativePath
        Remote         = $remote
        HEAD           = $head
        CommitDate     = $commitDate
        PairedCheckout = $pairedCheckout
    }
    $bareResults.Add($bareEntry) | Out-Null

    Write-Host "=== $relativePath (bare mirror) ===" -ForegroundColor Magenta
    Write-Host "  Remote:      $remote"
    Write-Host "  HEAD:        $head"
    Write-Host "  Commit date: $commitDate"
    Write-Host "  Working tree: none (bare) - not subject to filesystem filename restrictions"
    if ($pairedCheckout) {
        Write-Host "  Canonical integrity reference for: $pairedCheckout" -ForegroundColor Green
    }
    Write-Host ''
}

Write-Host "=== Summary ===" -ForegroundColor Cyan
Write-Host "Checkouts found: $($results.Count)"
Write-Host "Bare mirrors found: $($bareResults.Count)"
$dirtyOnes = @($results | Where-Object { $_.Dirty })
Write-Host "Dirty checkouts: $($dirtyOnes.Count)" -ForegroundColor $(if ($dirtyOnes.Count -gt 0) { 'Red' } else { 'Green' })
if ($dirtyOnes.Count -gt 0) {
    $dirtyOnes | ForEach-Object {
        $path = $_.Path
        $mirror = $bareResults | Where-Object { $_.PairedCheckout -eq $path } | Select-Object -First 1
        $note = if ($mirror) { " - canonical integrity reference available: $($mirror.Path) (bare mirror)" } else { '' }
        Write-Host "  - $path ($($_.DirtyFiles) changed files)$note" -ForegroundColor Red
    }
}

$noLicense = @($results | Where-Object { $_.License -eq '(none found)' })
if ($noLicense.Count -gt 0) {
    Write-Host "Checkouts with no LICENSE file found: $($noLicense.Count)" -ForegroundColor DarkYellow
    $noLicense | ForEach-Object { Write-Host "  - $($_.Path)" -ForegroundColor DarkYellow }
}

if ($movingRefWarnings.Count -gt 0) {
    Write-Host ''
    Write-Host "=== Moving-reference warnings (branch checkouts with no tag at HEAD) ===" -ForegroundColor DarkYellow
    $movingRefWarnings | ForEach-Object { Write-Host "  - $_" -ForegroundColor DarkYellow }
    Write-Host "These are not necessarily wrong - some entries in TECHNICAL_REFERENCE_INDEX.md are deliberate 'development tracking' checkouts. Cross-check the path against that index before treating this as a problem." -ForegroundColor DarkGray
}

Write-Host ''
Write-Host "Reminder: this script does not compare against TECHNICAL_REFERENCE_INDEX.md or REFERENCE_MANIFEST.md automatically. Cross-check the HEAD values above against those documents by hand (or extend this script to parse them) before relying on a reference as up to date." -ForegroundColor DarkGray
