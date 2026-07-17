<#
.SYNOPSIS
    Read-only structural and epistemic audit of the knowledge ledger under
    better-beta-program/docs/knowledge/.

.DESCRIPTION
    Checks claims/, experiments/, and discrepancies/ for:
      - missing or malformed IDs, duplicate IDs
      - invalid epistemic status values
      - missing scope / evidence / limitations sections
      - bare "PROVEN" used without the required "_WITHIN_SCOPE" qualifier
      - REFUTED claims with no contrary-evidence section filled in
      - relations pointing at IDs that do not exist
      - files present on disk but missing from CLAIM_INDEX.md, and vice versa
      - personal paths and obvious secret-like tokens
      - a soft reminder when a ledger file has uncommitted changes, to
        confirm a Historico/history entry was added rather than a silent
        rewrite

    This script is READ-ONLY. It never edits, moves, or deletes anything.

.PARAMETER Detailed
    Prints extra diagnostic detail (matched lines, per-file breakdown).

.PARAMETER WorkspaceRoot
    Root of the Better Beta workspace. Defaults to the parent directory of
    the better-beta-program repository that contains this script.

.EXAMPLE
    ./audit-knowledge-ledger.ps1

.EXAMPLE
    ./audit-knowledge-ledger.ps1 -Detailed
#>

[CmdletBinding()]
param(
    [switch]$Detailed,
    [string]$WorkspaceRoot
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not $WorkspaceRoot) {
    $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
    $WorkspaceRoot = Resolve-Path (Join-Path $scriptDir '..\..')
}

$repoRoot = Join-Path $WorkspaceRoot 'better-beta-program'
$knowledgeRoot = Join-Path $repoRoot 'docs\knowledge'

if (-not (Test-Path -LiteralPath $knowledgeRoot)) {
    Write-Warning "No knowledge ledger found at '$knowledgeRoot'. Nothing to audit."
    return
}

Write-Host "Auditing (read-only): $knowledgeRoot" -ForegroundColor Cyan
Write-Host "No file will be modified, moved, or deleted." -ForegroundColor DarkGray
Write-Host ''

$validStatuses = @(
    'OBSERVED_ONCE', 'REPRODUCED', 'PROVEN_WITHIN_SCOPE', 'STRONG_INFERENCE',
    'INCONCLUSIVE', 'REFUTED', 'SUPERSEDED', 'NOT_APPLICABLE'
)

# Section headings in the ledger templates use Portuguese accented letters.
# Windows PowerShell 5.1 can misdecode non-ASCII literals embedded directly
# in a .ps1 file's own source depending on how it detects the script's
# encoding, so every accented letter below is built from its Unicode code
# point instead of typed literally - this keeps the script file itself
# pure ASCII while still matching the real (correctly UTF-8-read) content.
$eAcute = [char]0x00E9   # e with acute accent (e)
$eCirc  = [char]0x00EA   # e with circumflex (e)
$aAcute = [char]0x00E1   # a with acute accent (a)
$aTilde = [char]0x00E3   # a with tilde (a)
$cCedil = [char]0x00E7   # c with cedilla (c)
$oTilde = [char]0x00F5   # o with tilde (o)
$oAcute = [char]0x00F3   # o with acute accent (o)

$headingStatus = "Status epistemol$($oAcute)gico"
$headingEvidence = "Evid$($eCirc)ncia prim$($aAcute)ria"
$headingContrary = "Evid$($eCirc)ncia contr$($aAcute)ria ou tensionadora"
$headingLimitations = "Limita$($cCedil)$($oTilde)es"
$headingHistory = "Hist$($oAcute)rico"
$headingRelations = "Rela$($cCedil)$($oTilde)es"
$headingScope = "Escopo"
$headingConclusion = "Conclus$($aTilde)o"
$headingAffectedClaims = "Claims afetadas"

$findings = New-Object System.Collections.Generic.List[string]
$seenIds = @{}

function Add-Finding {
    param([string]$Severity, [string]$Message)
    $findings.Add("[$Severity] $Message") | Out-Null
}

function Get-Section {
    param([string]$Content, [string]$Heading)
    # Extracts the body text between "## $Heading" and the next "## " heading.
    $pattern = "(?ms)^##\s+$([regex]::Escape($Heading))\s*(.*?)(?=^##\s+|\z)"
    $m = [regex]::Match($Content, $pattern)
    if ($m.Success) { return $m.Groups[1].Value.Trim() }
    return $null
}

function Test-SectionHasContent {
    param([string]$SectionBody)
    if ([string]::IsNullOrWhiteSpace($SectionBody)) { return $false }
    # A section that only repeats bare template bullet labels (ending in ":"
    # with nothing after them on every line) does not count as filled in.
    $meaningfulLines = $SectionBody -split "`n" | Where-Object {
        $line = $_.Trim()
        $line -and ($line -notmatch '^[-*]\s*[\p{L} /]+:\s*$')
    }
    return @($meaningfulLines).Count -gt 0
}

# Discover known IDs across all three collections first, so relation checks
# have a full universe to validate against.
$collections = @(
    @{ Name = 'claims'; Prefix = 'CLM' },
    @{ Name = 'experiments'; Prefix = 'EXP' },
    @{ Name = 'discrepancies'; Prefix = 'DSC' }
)

$allFiles = @{}
foreach ($col in $collections) {
    $dir = Join-Path $knowledgeRoot $col.Name
    $allFiles[$col.Name] = @()
    if (Test-Path -LiteralPath $dir) {
        $allFiles[$col.Name] = @(Get-ChildItem -LiteralPath $dir -Filter '*.md' -File -ErrorAction SilentlyContinue)
    }
}

$knownIds = New-Object System.Collections.Generic.HashSet[string]
foreach ($col in $collections) {
    foreach ($file in $allFiles[$col.Name]) {
        if ($file.BaseName -match "^$($col.Prefix)-\d{4}$") {
            $knownIds.Add($file.BaseName) | Out-Null
        }
    }
}

# Per-file structural checks.
foreach ($col in $collections) {
    $prefix = $col.Prefix
    foreach ($file in $allFiles[$col.Name]) {
        $relPath = "docs\knowledge\$($col.Name)\$($file.Name)"

        if ($file.BaseName -notmatch "^$prefix-\d{4}$") {
            Add-Finding 'ERROR' "$relPath : filename does not match the required $prefix-XXXX.md pattern (missing or malformed ID)."
            continue
        }

        $id = $file.BaseName
        if ($seenIds.ContainsKey($id)) {
            Add-Finding 'ERROR' "$relPath : duplicate ID '$id' (also used by $($seenIds[$id]))."
        } else {
            $seenIds[$id] = $relPath
        }

        $content = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8 -ErrorAction SilentlyContinue
        if (-not $content) {
            Add-Finding 'ERROR' "$relPath : file is empty or unreadable."
            continue
        }

        $emDash = [char]0x2014
        if ($content -notmatch "^#\s+$id\s+$emDash") {
            Add-Finding 'WARNING' "$relPath : top heading does not start with '# $id' followed by an em dash (title/ID mismatch risk)."
        }

        if ($col.Name -eq 'claims') {
            $statusSection = Get-Section -Content $content -Heading $headingStatus
            if (-not (Test-SectionHasContent $statusSection)) {
                Add-Finding 'ERROR' "$relPath : no epistemic status recorded."
            } else {
                $foundStatus = $null
                foreach ($s in $validStatuses) {
                    if ($statusSection -match [regex]::Escape($s)) { $foundStatus = $s; break }
                }
                if (-not $foundStatus) {
                    Add-Finding 'ERROR' "$relPath : status section does not contain any recognized status value."
                } elseif ($content -match 'PROVEN(?!_WITHIN_SCOPE)') {
                    Add-Finding 'ERROR' "$relPath : bare 'PROVEN' used without the required '_WITHIN_SCOPE' qualifier somewhere in the file."
                }

                if ($foundStatus -eq 'REFUTED') {
                    $contrary = Get-Section -Content $content -Heading $headingContrary
                    if (-not (Test-SectionHasContent $contrary)) {
                        Add-Finding 'ERROR' "$relPath : status is REFUTED but no positive contrary evidence is recorded (absence of a result is not refutation)."
                    }
                }
            }

            $scopeSection = Get-Section -Content $content -Heading 'Escopo'
            if (-not (Test-SectionHasContent $scopeSection)) {
                Add-Finding 'ERROR' "$relPath : Escopo section is missing or has no filled-in content."
            }

            $evidenceSection = Get-Section -Content $content -Heading $headingEvidence
            if (-not (Test-SectionHasContent $evidenceSection)) {
                Add-Finding 'ERROR' "$relPath : Evidencia primaria section is missing or empty."
            } elseif ($evidenceSection -notmatch '(?i)(caminho|arquivo|commit|log|blob)') {
                Add-Finding 'WARNING' "$relPath : Evidencia primaria section does not appear to cite a path, file, commit, or log - verify it is a real citation."
            }

            $limitationsSection = Get-Section -Content $content -Heading $headingLimitations
            if (-not (Test-SectionHasContent $limitationsSection)) {
                Add-Finding 'ERROR' "$relPath : Limitacoes section is missing or empty - every claim must state what it does not cover."
            }

            $historySection = Get-Section -Content $content -Heading $headingHistory
            if (-not (Test-SectionHasContent $historySection)) {
                Add-Finding 'ERROR' "$relPath : Historico section is missing or empty - every claim needs at least its creation entry."
            }

            $relationsSection = Get-Section -Content $content -Heading $headingRelations
            if ($relationsSection) {
                $refs = [regex]::Matches($relationsSection, '(CLM|EXP|DSC)-\d{4}')
                foreach ($ref in $refs) {
                    if (-not $knownIds.Contains($ref.Value)) {
                        Add-Finding 'ERROR' "$relPath : Relacoes references '$($ref.Value)', which does not exist as a file in the ledger."
                    }
                }
            }
        }

        if ($col.Name -eq 'experiments') {
            $conclusionSection = Get-Section -Content $content -Heading $headingConclusion
            if ($conclusionSection -and $conclusionSection -notmatch '(SUPPORTS|DOES_NOT_SUPPORT|INCONCLUSIVE)') {
                Add-Finding 'ERROR' "$relPath : Conclusao must be exactly one of SUPPORTS / DOES_NOT_SUPPORT / INCONCLUSIVE."
            }
            $affectedSection = Get-Section -Content $content -Heading 'Claims afetadas'
            if ($affectedSection) {
                $refs = [regex]::Matches($affectedSection, '(CLM|EXP|DSC)-\d{4}')
                foreach ($ref in $refs) {
                    if (-not $knownIds.Contains($ref.Value)) {
                        Add-Finding 'ERROR' "$relPath : Claims afetadas references '$($ref.Value)', which does not exist."
                    }
                }
            }
        }

        # Personal-path and token scan, applies to every collection.
        if ($content -match '[Cc]:\\Users\\[A-Za-z0-9_.-]+(?!\\...*%)') {
            $matchesFound = [regex]::Matches($content, '[Cc]:\\Users\\[A-Za-z0-9_.-]+')
            foreach ($m in $matchesFound) {
                if ($m.Value -notmatch '%USERPROFILE%') {
                    Add-Finding 'ERROR' "$relPath : contains an absolute personal path ('$($m.Value)') - use %USERPROFILE% or a relative path instead."
                    break
                }
            }
        }
        if ($content -match '(?i)(api[_-]?key|password\s*[:=]|secret\s*[:=]|BEGIN (RSA|OPENSSH|PRIVATE) KEY)') {
            Add-Finding 'ERROR' "$relPath : contains a pattern resembling a credential or private key - review before committing."
        }

        # Soft reminder: if this file is dirty in Git, nudge to confirm a
        # history entry was added rather than a silent rewrite. Never fails
        # the audit by itself - just a reminder printed in -Detailed mode.
        if ($Detailed) {
            try {
                $dirty = & git -C $repoRoot status --porcelain -- $relPath 2>$null
                if ($dirty) {
                    Write-Host "  Reminder: $relPath has uncommitted changes - confirm a Historico entry was added, not a silent rewrite." -ForegroundColor DarkYellow
                }
            } catch { }
        }
    }
}

# Cross-check CLAIM_INDEX.md against the files actually on disk.
$indexPath = Join-Path $knowledgeRoot 'CLAIM_INDEX.md'
if (Test-Path -LiteralPath $indexPath) {
    $indexContent = Get-Content -LiteralPath $indexPath -Raw -Encoding UTF8
    foreach ($col in $collections) {
        foreach ($file in $allFiles[$col.Name]) {
            $id = $file.BaseName
            if ($id -match "^$($col.Prefix)-\d{4}$" -and $indexContent -notmatch [regex]::Escape($id)) {
                Add-Finding 'ERROR' "$($col.Name)/$($file.Name) : ID '$id' exists on disk but has no row in CLAIM_INDEX.md."
            }
        }
    }
    foreach ($id in ([regex]::Matches($indexContent, '(CLM|EXP|DSC)-\d{4}') | ForEach-Object { $_.Value } | Select-Object -Unique)) {
        if (-not $knownIds.Contains($id)) {
            Add-Finding 'ERROR' "CLAIM_INDEX.md references '$id', which has no corresponding file on disk."
        }
    }
} else {
    Add-Finding 'ERROR' 'CLAIM_INDEX.md is missing entirely.'
}

Write-Host "=== Summary ===" -ForegroundColor Cyan
Write-Host "Claims found:        $($allFiles['claims'].Count)"
Write-Host "Experiments found:   $($allFiles['experiments'].Count)"
Write-Host "Discrepancies found: $($allFiles['discrepancies'].Count)"
Write-Host ''

$errors = @($findings | Where-Object { $_ -like '[ERROR]*' })
$warnings = @($findings | Where-Object { $_ -like '[WARNING]*' })

if ($findings.Count -eq 0) {
    Write-Host "No issues found." -ForegroundColor Green
} else {
    Write-Host "Errors:   $($errors.Count)" -ForegroundColor $(if ($errors.Count -gt 0) { 'Red' } else { 'Green' })
    Write-Host "Warnings: $($warnings.Count)" -ForegroundColor $(if ($warnings.Count -gt 0) { 'DarkYellow' } else { 'Green' })
    Write-Host ''
    $findings | ForEach-Object {
        $color = if ($_ -like '[ERROR]*') { 'Red' } else { 'DarkYellow' }
        Write-Host "  $_" -ForegroundColor $color
    }
}

Write-Host ''
Write-Host "Reminder: this script checks structure and hygiene, not truth. A claim can pass every check here and still be wrong - always open the cited primary evidence before relying on a claim." -ForegroundColor DarkGray
