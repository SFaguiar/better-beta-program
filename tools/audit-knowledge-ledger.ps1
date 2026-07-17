<#
.SYNOPSIS
    Read-only auditor for better-beta-program/docs/knowledge.

.DESCRIPTION
    Validates the documentary structure and internal consistency of the Better
    Beta knowledge ledger. It checks record IDs, required sections, controlled
    vocabularies, index coherence, internal ID references, relative Markdown
    links, basic evidence metadata, obvious sensitive-data patterns, and claim
    history updates for files changed relative to Git HEAD. New files that are not yet present in HEAD are skipped safely.

    Compatible with Windows PowerShell 5.1 and PowerShell 7+.

    This script does not certify that a claim is true, does not execute
    Minecraft, and does not prove that external evidence exists.

.PARAMETER Detailed
    Prints additional context and skipped checks.

.PARAMETER WorkspaceRoot
    May point either to the workspace that contains better-beta-program or
    directly to the better-beta-program repository root.

.PARAMETER SkipGitHistoryCheck
    Skips only the Git-based check that a modified claim also changed its
    Historico section.

.EXITCODES
    0 - no ERROR findings
    1 - one or more ERROR findings
    2 - the auditor itself failed before completing
#>

[CmdletBinding()]
param(
    [switch]$Detailed,
    [string]$WorkspaceRoot,
    [switch]$SkipGitHistoryCheck
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$script:ValidClaimStatuses = @(
    'OBSERVED_ONCE',
    'REPRODUCED',
    'PROVEN_WITHIN_SCOPE',
    'STRONG_INFERENCE',
    'INCONCLUSIVE',
    'REFUTED',
    'SUPERSEDED',
    'NOT_APPLICABLE'
)

$script:ValidRecordTypes = @(
    'CONTROLLED_EXPERIMENT',
    'RETROSPECTIVE_EVIDENCE_REVIEW'
)

$script:ValidConclusions = @(
    'SUPPORTS',
    'DOES_NOT_SUPPORT',
    'INCONCLUSIVE'
)

$script:CollectionDefinitions = @(
    [pscustomobject]@{ Name = 'claims';        Prefix = 'CLM' },
    [pscustomobject]@{ Name = 'experiments';   Prefix = 'EXP' },
    [pscustomobject]@{ Name = 'discrepancies'; Prefix = 'DSC' }
)

$script:ClaimRequiredSections = @(
    'Afirmação',
    'Status epistemológico',
    'Escopo',
    'O que esta afirmação não diz',
    'Evidência primária',
    'Evidência contrária ou tensionadora',
    'Raciocínio derivado',
    'Condições de refutação',
    'Limitações',
    'Relações',
    'Histórico'
)

$script:ExperimentRequiredSections = @(
    'Tipo de registro',
    'Pergunta',
    'Hipótese',
    'Hipótese alternativa',
    'Ambiente',
    'Pré-condições',
    'Procedimento reproduzível',
    'Resultado esperado',
    'Resultado observado',
    'Evidências',
    'Limitações',
    'Conclusão',
    'Claims afetadas'
)

$script:DiscrepancyRequiredSections = @(
    'Fonte A',
    'Fonte B',
    'Natureza da divergência',
    'Versões e commits',
    'Evidência',
    'Interpretações possíveis',
    'O que está comprovado',
    'O que permanece inconclusivo',
    'Resolução adotada',
    'Condição para reabrir'
)

$script:Findings = New-Object System.Collections.ArrayList
$script:AuditorScriptRoot = $PSScriptRoot
$script:KnownIds = @{}
$script:SeenIds = @{}
$script:AllFiles = @{}

function Add-Finding {
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('ERROR', 'WARNING')]
        [string]$Severity,

        [Parameter(Mandatory = $true)]
        [string]$Message
    )

    [void]$script:Findings.Add([pscustomobject]@{
        Severity = $Severity
        Message  = $Message
    })
}

function Get-SequenceCount {
    param([AllowNull()]$Value)

    if ($null -eq $Value) {
        return [int]0
    }

    $count = 0
    foreach ($item in $Value) {
        $count++
    }
    return [int]$count
}

function Normalize-Key {
    param([AllowNull()][string]$Text)

    if ([string]::IsNullOrWhiteSpace($Text)) {
        return ''
    }

    $decomposed = $Text.Normalize([System.Text.NormalizationForm]::FormD)
    $builder = New-Object System.Text.StringBuilder

    foreach ($character in $decomposed.ToCharArray()) {
        $category = [System.Globalization.CharUnicodeInfo]::GetUnicodeCategory($character)
        if ($category -ne [System.Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($character)
        }
    }

    $normalized = $builder.ToString().Normalize([System.Text.NormalizationForm]::FormC)
    $normalized = $normalized.ToLowerInvariant()
    $normalized = [regex]::Replace($normalized, '[^a-z0-9]+', ' ')
    return $normalized.Trim()
}

function Read-Utf8File {
    param([Parameter(Mandatory = $true)][string]$Path)

    return [System.IO.File]::ReadAllText($Path, [System.Text.Encoding]::UTF8)
}

function Get-MarkdownSectionMap {
    param([Parameter(Mandatory = $true)][string]$Content)

    $sections = @{}
    $duplicates = New-Object System.Collections.ArrayList
    $lines = [regex]::Split($Content, '\r?\n')
    $currentKey = $null
    $currentHeading = $null
    $buffer = New-Object 'System.Collections.Generic.List[string]'

    foreach ($line in $lines) {
        $headingMatch = [regex]::Match($line, '^##\s+(.+?)\s*$')

        if ($headingMatch.Success) {
            if ($null -ne $currentKey) {
                $body = ($buffer.ToArray() -join "`n").Trim()
                if ($sections.ContainsKey($currentKey)) {
                    [void]$duplicates.Add($currentHeading)
                } else {
                    $sections[$currentKey] = [pscustomobject]@{
                        Heading = $currentHeading
                        Body    = $body
                    }
                }
            }

            $currentHeading = $headingMatch.Groups[1].Value.Trim()
            $currentKey = Normalize-Key -Text $currentHeading
            $buffer.Clear()
            continue
        }

        if ($null -ne $currentKey) {
            $buffer.Add([string]$line)
        }
    }

    if ($null -ne $currentKey) {
        $body = ($buffer.ToArray() -join "`n").Trim()
        if ($sections.ContainsKey($currentKey)) {
            [void]$duplicates.Add($currentHeading)
        } else {
            $sections[$currentKey] = [pscustomobject]@{
                Heading = $currentHeading
                Body    = $body
            }
        }
    }

    return [pscustomobject]@{
        Sections   = $sections
        Duplicates = @($duplicates)
    }
}

function Get-SectionBody {
    param(
        [Parameter(Mandatory = $true)][hashtable]$Sections,
        [Parameter(Mandatory = $true)][string]$Heading
    )

    $key = Normalize-Key -Text $Heading
    if ($Sections.ContainsKey($key)) {
        return [string]$Sections[$key].Body
    }
    return $null
}

function Test-MeaningfulSection {
    param([AllowNull()][string]$Body)

    if ([string]::IsNullOrWhiteSpace($Body)) {
        return $false
    }

    foreach ($line in [regex]::Split($Body, '\r?\n')) {
        $trimmed = $line.Trim()
        if ([string]::IsNullOrWhiteSpace($trimmed)) {
            continue
        }
        if ($trimmed -match '^```') {
            continue
        }
        if ($trimmed -match '^<[^>]+>$') {
            continue
        }
        if ($trimmed -match '^[-*]\s*[^:]+:\s*(?:nenhuma|n/?a|-)?\s*$') {
            continue
        }
        if ($trimmed -match '^[-*]\s*[^:]+:\s*$') {
            continue
        }
        return $true
    }

    return $false
}

function Assert-RequiredSections {
    param(
        [Parameter(Mandatory = $true)][string]$RelPath,
        [Parameter(Mandatory = $true)][hashtable]$Sections,
        [Parameter(Mandatory = $true)][string[]]$RequiredHeadings
    )

    foreach ($heading in $RequiredHeadings) {
        $body = Get-SectionBody -Sections $Sections -Heading $heading
        if (-not (Test-MeaningfulSection -Body $body)) {
            Add-Finding -Severity 'ERROR' -Message ("{0} : section '{1}' is missing or empty." -f $RelPath, $heading)
        }
    }
}

function Get-VocabularyMatches {
    param(
        [AllowNull()][string]$Text,
        [Parameter(Mandatory = $true)][string[]]$Vocabulary
    )

    $result = New-Object System.Collections.ArrayList

    if (-not [string]::IsNullOrWhiteSpace($Text)) {
        foreach ($item in $Vocabulary) {
            $escaped = [regex]::Escape($item)
            if ([regex]::IsMatch($Text, "(?<![A-Z0-9_])$escaped(?![A-Z0-9_])")) {
                if (-not $result.Contains($item)) {
                    [void]$result.Add($item)
                }
            }
        }
    }

    return @($result)
}

function Remove-FencedCodeBlocks {
    param([AllowNull()][string]$Content)

    if ($null -eq $Content) {
        return ''
    }

    return [regex]::Replace($Content, '(?ms)^```.*?^```\s*$', '')
}

function Test-RelativeMarkdownLinks {
    param(
        [Parameter(Mandatory = $true)][System.IO.FileInfo]$File,
        [Parameter(Mandatory = $true)][string]$Content,
        [Parameter(Mandatory = $true)][string]$RelPath
    )

    $searchable = Remove-FencedCodeBlocks -Content $Content
    $linkMatches = [regex]::Matches($searchable, '\[[^\]]+\]\(([^)]+)\)')

    foreach ($linkMatch in $linkMatches) {
        $rawTarget = $linkMatch.Groups[1].Value.Trim()
        if ([string]::IsNullOrWhiteSpace($rawTarget)) {
            continue
        }

        if ($rawTarget.StartsWith('<') -and $rawTarget.EndsWith('>')) {
            $rawTarget = $rawTarget.Substring(1, $rawTarget.Length - 2).Trim()
        }

        if ($rawTarget.StartsWith('#') -or $rawTarget -match '(?i)^(https?|mailto|file):') {
            continue
        }

        $target = $rawTarget
        $titleMatch = [regex]::Match($rawTarget, '^(\S+)(?:\s+["''][^"'']*["''])$')
        if ($titleMatch.Success) {
            $target = $titleMatch.Groups[1].Value
        }

        $pathOnly = ($target -split '#', 2)[0]
        if ([string]::IsNullOrWhiteSpace($pathOnly)) {
            continue
        }

        try {
            $decoded = [uri]::UnescapeDataString($pathOnly)
            $candidate = Join-Path -Path $File.DirectoryName -ChildPath $decoded
            $fullPath = [System.IO.Path]::GetFullPath($candidate)
            if (-not (Test-Path -LiteralPath $fullPath)) {
                Add-Finding -Severity 'ERROR' -Message ("{0} : relative Markdown link does not resolve: {1}" -f $RelPath, $rawTarget)
            }
        } catch {
            Add-Finding -Severity 'ERROR' -Message ("{0} : relative Markdown link could not be parsed: {1}" -f $RelPath, $rawTarget)
        }
    }
}

function Test-SensitiveContent {
    param(
        [Parameter(Mandatory = $true)][string]$Content,
        [Parameter(Mandatory = $true)][string]$RelPath
    )

    $personalPathPattern = '(?i)(?:[A-Z]:\\Users\\|/home/)(?!%USERPROFILE%|\$env:USERPROFILE|\$HOME)[^\\/\s`]+'
    if ($Content -match $personalPathPattern) {
        Add-Finding -Severity 'ERROR' -Message ("{0} : contains an absolute personal user path." -f $RelPath)
    }

    $credentialPattern = '(?i)(?:api[_-]?key|access[_-]?token|client[_-]?secret|password)\s*[:=]\s*[^\s<>{}]+|BEGIN (?:RSA|OPENSSH|EC|PRIVATE) KEY'
    if ($Content -match $credentialPattern) {
        Add-Finding -Severity 'ERROR' -Message ("{0} : contains a credential-like pattern." -f $RelPath)
    }
}

function Test-EvidenceMetadata {
    param(
        [Parameter(Mandatory = $true)][string]$RelPath,
        [AllowNull()][string]$Evidence,
        [string]$SectionName = 'evidence'
    )

    if ([string]::IsNullOrWhiteSpace($Evidence)) {
        return
    }

    if ($Evidence -notmatch '(?i)(arquivo|caminho|log|commit|blob|mapping|documento|classe|m.todo|descriptor|screenshot|artefato)') {
        Add-Finding -Severity 'WARNING' -Message ("{0} : {1} does not appear to identify an artifact or code location." -f $RelPath, $SectionName)
    }

    if ($Evidence -notmatch '(?i)(commit|vers.o|tag|HEAD|SHA-256|hash|Beta\s*1\.7\.3|b1\.7\.3|\b\d+\.\d+(?:\.\d+)?(?:-[A-Za-z0-9.]+)?)') {
        Add-Finding -Severity 'WARNING' -Message ("{0} : {1} does not appear to identify a version, commit, tag, or hash." -f $RelPath, $SectionName)
    }

    $mentionsLocalEvidence = $Evidence -match '(?i)(n.o versionado|log local|artefato local|fora do Git)'
    $acknowledgesMissingHash = $Evidence -match '(?i)SHA-256.{0,100}(n.o registrado|ausente|n.o preservado|indispon.vel)'
    $containsConcreteSha256 = $Evidence -match '(?i)\b[0-9a-f]{64}\b'

    if ($mentionsLocalEvidence -and -not $acknowledgesMissingHash -and -not $containsConcreteSha256) {
        Add-Finding -Severity 'WARNING' -Message ("{0} : local/non-versioned evidence has neither a concrete SHA-256 nor an explicit missing-hash statement." -f $RelPath)
    }
}

function Test-ReferencedIds {
    param(
        [Parameter(Mandatory = $true)][string]$RelPath,
        [AllowNull()][string]$Text,
        [string]$Context = 'relation'
    )

    if ([string]::IsNullOrWhiteSpace($Text)) {
        return
    }

    foreach ($reference in [regex]::Matches($Text, '(?:CLM|EXP|DSC)-\d{4}')) {
        $id = $reference.Value.ToUpperInvariant()
        if (-not $script:KnownIds.ContainsKey($id)) {
            Add-Finding -Severity 'ERROR' -Message ("{0} : {1} references missing ID {2}." -f $RelPath, $Context, $id)
        }
    }
}

function Invoke-GitText {
    param([Parameter(Mandatory = $true)][string[]]$Arguments)

    # Git uses non-zero exit codes for ordinary query results, such as asking for
    # a path that is not present in HEAD. Those results are audit data, not
    # auditor failures. Temporarily prevent native stderr/non-zero exits from
    # becoming terminating PowerShell errors, and return the exit code to the
    # caller for explicit handling.
    $previousErrorActionPreference = $ErrorActionPreference
    $nativeOutput = @()
    $exitCode = 127

    try {
        $ErrorActionPreference = 'Continue'
        $nativeOutput = @(& git @Arguments 2>&1)
        if ($null -ne $LASTEXITCODE) {
            $exitCode = [int]$LASTEXITCODE
        }
    } catch {
        # A failure to launch Git is different from Git returning a non-zero
        # result. Preserve the message and let the caller decide whether the
        # corresponding check must be skipped.
        $nativeOutput = @($_.Exception.Message)
        $exitCode = 127
    } finally {
        $ErrorActionPreference = $previousErrorActionPreference
    }

    $lines = New-Object System.Collections.ArrayList
    foreach ($line in $nativeOutput) {
        [void]$lines.Add([string]$line)
    }

    return [pscustomobject]@{
        ExitCode = [int]$exitCode
        Lines    = @($lines)
        Text     = (@($lines) -join "`n")
    }
}

function Test-ClaimHistoryUpdate {
    param(
        [Parameter(Mandatory = $true)][string]$RepoRoot,
        [Parameter(Mandatory = $true)][string]$GitPath,
        [Parameter(Mandatory = $true)][string]$RelPath,
        [AllowNull()][string]$CurrentHistory,
        [Parameter(Mandatory = $true)][bool]$GitAvailable
    )

    if ($SkipGitHistoryCheck -or -not $GitAvailable) {
        return
    }

    $statusResult = Invoke-GitText -Arguments @('-C', $RepoRoot, 'status', '--porcelain', '--', $GitPath)
    if ($statusResult.ExitCode -ne 0) {
        Add-Finding -Severity 'WARNING' -Message ("{0} : Git status check failed; history comparison skipped (exit {1})." -f $RelPath, $statusResult.ExitCode)
        return
    }

    if ((Get-SequenceCount -Value $statusResult.Lines) -eq 0) {
        return
    }

    # A newly created or newly staged file legitimately exists on disk but not
    # in HEAD. Query the HEAD tree first; unlike `git show HEAD:path`, ls-tree
    # returns success with an empty result when the path is absent.
    $headPathResult = Invoke-GitText -Arguments @('-C', $RepoRoot, 'ls-tree', '-r', '--name-only', 'HEAD', '--', $GitPath)
    if ($headPathResult.ExitCode -ne 0) {
        Add-Finding -Severity 'WARNING' -Message ("{0} : could not inspect the HEAD tree; history comparison skipped (exit {1})." -f $RelPath, $headPathResult.ExitCode)
        return
    }

    if ((Get-SequenceCount -Value $headPathResult.Lines) -eq 0) {
        if ($Detailed) {
            Write-Host ("  New file is not present in HEAD; history comparison skipped: {0}" -f $RelPath) -ForegroundColor DarkGray
        }
        return
    }

    $oldResult = Invoke-GitText -Arguments @('-C', $RepoRoot, 'show', "HEAD:$GitPath")
    if ($oldResult.ExitCode -ne 0) {
        Add-Finding -Severity 'WARNING' -Message ("{0} : file is present in HEAD, but its previous content could not be read; history comparison skipped (exit {1})." -f $RelPath, $oldResult.ExitCode)
        return
    }

    $oldParsed = Get-MarkdownSectionMap -Content $oldResult.Text
    $oldHistory = Get-SectionBody -Sections $oldParsed.Sections -Heading 'Histórico'

    if ([string]$oldHistory -eq [string]$CurrentHistory) {
        Add-Finding -Severity 'WARNING' -Message ("{0} : content changed but the Histórico section did not change." -f $RelPath)
    }
}

function Resolve-AuditRoots {
    param([AllowNull()][string]$RequestedRoot)

    if ([string]::IsNullOrWhiteSpace($RequestedRoot)) {
        $repositoryRoot = [System.IO.Path]::GetFullPath((Join-Path -Path $script:AuditorScriptRoot -ChildPath '..'))
        return [pscustomobject]@{
            RepoRoot      = $repositoryRoot
            WorkspaceRoot = Split-Path -Parent $repositoryRoot
        }
    }

    if (-not (Test-Path -LiteralPath $RequestedRoot)) {
        throw ("WorkspaceRoot does not exist: {0}" -f $RequestedRoot)
    }

    $resolvedInput = (Resolve-Path -LiteralPath $RequestedRoot).Path
    $directLedger = Join-Path -Path $resolvedInput -ChildPath 'docs\knowledge'
    $nestedRepo = Join-Path -Path $resolvedInput -ChildPath 'better-beta-program'
    $nestedLedger = Join-Path -Path $nestedRepo -ChildPath 'docs\knowledge'

    if (Test-Path -LiteralPath $directLedger) {
        return [pscustomobject]@{
            RepoRoot      = $resolvedInput
            WorkspaceRoot = Split-Path -Parent $resolvedInput
        }
    }

    if (Test-Path -LiteralPath $nestedLedger) {
        return [pscustomobject]@{
            RepoRoot      = $nestedRepo
            WorkspaceRoot = $resolvedInput
        }
    }

    throw ("Could not locate better-beta-program/docs/knowledge from: {0}" -f $resolvedInput)
}

function Audit-RecordFile {
    param(
        [Parameter(Mandatory = $true)]$Definition,
        [Parameter(Mandatory = $true)][System.IO.FileInfo]$File,
        [Parameter(Mandatory = $true)][string]$KnowledgeRoot,
        [Parameter(Mandatory = $true)][string]$RepoRoot,
        [Parameter(Mandatory = $true)][bool]$GitAvailable
    )

    $relPath = ("docs/knowledge/{0}/{1}" -f $Definition.Name, $File.Name)
    $gitPath = $relPath.Replace('\', '/')
    $expectedPattern = ("^{0}-\d{{4}}$" -f $Definition.Prefix)

    if ($File.BaseName -notmatch $expectedPattern) {
        Add-Finding -Severity 'ERROR' -Message ("{0} : filename must match {1}-XXXX.md." -f $relPath, $Definition.Prefix)
        return
    }

    $id = $File.BaseName.ToUpperInvariant()
    if ($script:SeenIds.ContainsKey($id)) {
        Add-Finding -Severity 'ERROR' -Message ("{0} : duplicate ID {1}; first seen at {2}." -f $relPath, $id, $script:SeenIds[$id])
    } else {
        $script:SeenIds[$id] = $relPath
    }

    $content = Read-Utf8File -Path $File.FullName
    if ([string]::IsNullOrWhiteSpace($content)) {
        Add-Finding -Severity 'ERROR' -Message ("{0} : file is empty." -f $relPath)
        return
    }

    if ($content -notmatch ("(?m)^#\s+{0}(?:\s+|$)" -f [regex]::Escape($id))) {
        Add-Finding -Severity 'ERROR' -Message ("{0} : top heading does not contain its file ID." -f $relPath)
    }

    Test-SensitiveContent -Content $content -RelPath $relPath
    Test-RelativeMarkdownLinks -File $File -Content $content -RelPath $relPath

    $parsed = Get-MarkdownSectionMap -Content $content
    foreach ($duplicateHeading in $parsed.Duplicates) {
        Add-Finding -Severity 'ERROR' -Message ("{0} : duplicate level-2 heading '{1}'." -f $relPath, $duplicateHeading)
    }

    if ($Definition.Name -eq 'claims') {
        Assert-RequiredSections -RelPath $relPath -Sections $parsed.Sections -RequiredHeadings $script:ClaimRequiredSections

        $statusBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Status epistemológico'
        $statusMatches = @(Get-VocabularyMatches -Text $statusBody -Vocabulary $script:ValidClaimStatuses)
        if ((Get-SequenceCount -Value $statusMatches) -ne 1) {
            Add-Finding -Severity 'ERROR' -Message ("{0} : status section must contain exactly one valid claim status; found {1}." -f $relPath, (Get-SequenceCount -Value $statusMatches))
        }

        if ([regex]::IsMatch($content, '(?<![A-Z0-9_])PROVEN(?![A-Z0-9_])')) {
            Add-Finding -Severity 'ERROR' -Message ("{0} : bare PROVEN is forbidden; use PROVEN_WITHIN_SCOPE or a lower status." -f $relPath)
        }

        $scopeBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Escopo'
        if (-not [string]::IsNullOrWhiteSpace($scopeBody) -and $scopeBody -notmatch '(?i)(Minecraft|Loader|API|StationAPI|Java|lado|client|servidor|server|commit|vers.o|sistema)') {
            Add-Finding -Severity 'WARNING' -Message ("{0} : scope section does not appear to identify version, platform, side, or environment." -f $relPath)
        }

        $evidenceBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Evidência primária'
        Test-EvidenceMetadata -RelPath $relPath -Evidence $evidenceBody -SectionName 'primary evidence'

        if ((Get-SequenceCount -Value $statusMatches) -eq 1 -and $statusMatches[0] -eq 'REFUTED') {
            $contraryBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Evidência contrária ou tensionadora'
            if (-not (Test-MeaningfulSection -Body $contraryBody)) {
                Add-Finding -Severity 'ERROR' -Message ("{0} : REFUTED claim lacks positive contrary evidence." -f $relPath)
            }
        }

        $relationsBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Relações'
        Test-ReferencedIds -RelPath $relPath -Text $relationsBody -Context 'relation'

        $historyBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Histórico'
        Test-ClaimHistoryUpdate -RepoRoot $RepoRoot -GitPath $gitPath -RelPath $relPath -CurrentHistory $historyBody -GitAvailable $GitAvailable
        return
    }

    if ($Definition.Name -eq 'experiments') {
        Assert-RequiredSections -RelPath $relPath -Sections $parsed.Sections -RequiredHeadings $script:ExperimentRequiredSections

        $typeBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Tipo de registro'
        $typeMatches = @(Get-VocabularyMatches -Text $typeBody -Vocabulary $script:ValidRecordTypes)
        if ((Get-SequenceCount -Value $typeMatches) -ne 1) {
            Add-Finding -Severity 'ERROR' -Message ("{0} : record type must contain exactly one allowed value; found {1}." -f $relPath, (Get-SequenceCount -Value $typeMatches))
        }

        $conclusionBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Conclusão'
        $conclusionMatches = @(Get-VocabularyMatches -Text $conclusionBody -Vocabulary $script:ValidConclusions)
        if ((Get-SequenceCount -Value $conclusionMatches) -ne 1) {
            Add-Finding -Severity 'ERROR' -Message ("{0} : conclusion must contain exactly one allowed value; found {1}." -f $relPath, (Get-SequenceCount -Value $conclusionMatches))
        }

        if ((Get-SequenceCount -Value $typeMatches) -eq 1 -and $typeMatches[0] -eq 'RETROSPECTIVE_EVIDENCE_REVIEW') {
            if ($content -notmatch '(?i)(nenhuma nova execu..o|revis.o retrospectiva|releitura|n.o descreve uma nova execu..o)') {
                Add-Finding -Severity 'ERROR' -Message ("{0} : retrospective review must state that no new execution occurred." -f $relPath)
            }
        }

        $environmentBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Ambiente'
        if (-not [string]::IsNullOrWhiteSpace($environmentBody) -and $environmentBody -notmatch '(?i)(sistema|Java|Loader|StationAPI|commit|lado|client|servidor|server)') {
            Add-Finding -Severity 'WARNING' -Message ("{0} : environment section does not identify the relevant runtime context." -f $relPath)
        }

        $evidenceBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Evidências'
        Test-EvidenceMetadata -RelPath $relPath -Evidence $evidenceBody -SectionName 'record evidence'

        $affectedBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Claims afetadas'
        Test-ReferencedIds -RelPath $relPath -Text $affectedBody -Context 'affected claim'
        return
    }

    if ($Definition.Name -eq 'discrepancies') {
        Assert-RequiredSections -RelPath $relPath -Sections $parsed.Sections -RequiredHeadings $script:DiscrepancyRequiredSections

        $versionsBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Versões e commits'
        if (-not [string]::IsNullOrWhiteSpace($versionsBody) -and $versionsBody -notmatch '(?i)(commit|tag|vers.o|HEAD|[0-9a-f]{7,40}|\d+\.\d+)') {
            Add-Finding -Severity 'WARNING' -Message ("{0} : versions/commits section does not appear to identify a version or revision." -f $relPath)
        }

        $evidenceBody = Get-SectionBody -Sections $parsed.Sections -Heading 'Evidência'
        Test-EvidenceMetadata -RelPath $relPath -Evidence $evidenceBody -SectionName 'discrepancy evidence'
        Test-ReferencedIds -RelPath $relPath -Text $content -Context 'discrepancy'
    }
}

function Audit-LedgerLevelFiles {
    param(
        [Parameter(Mandatory = $true)][string]$KnowledgeRoot,
        [Parameter(Mandatory = $true)][string]$IndexPath,
        [Parameter(Mandatory = $true)][string]$ReadmePath,
        [Parameter(Mandatory = $true)][string]$TemplateRoot
    )

    if (-not (Test-Path -LiteralPath $ReadmePath)) {
        Add-Finding -Severity 'ERROR' -Message 'docs/knowledge/README.md is missing.'
    } else {
        $readmeFile = Get-Item -LiteralPath $ReadmePath
        $readmeContent = Read-Utf8File -Path $ReadmePath
        Test-RelativeMarkdownLinks -File $readmeFile -Content $readmeContent -RelPath 'docs/knowledge/README.md'
        Test-SensitiveContent -Content $readmeContent -RelPath 'docs/knowledge/README.md'
    }

    $requiredTemplates = @(
        [pscustomobject]@{ Name = 'CLAIM_TEMPLATE.md';       Required = $script:ClaimRequiredSections },
        [pscustomobject]@{ Name = 'EXPERIMENT_TEMPLATE.md';  Required = $script:ExperimentRequiredSections },
        [pscustomobject]@{ Name = 'DISCREPANCY_TEMPLATE.md'; Required = $script:DiscrepancyRequiredSections }
    )

    foreach ($template in $requiredTemplates) {
        $templatePath = Join-Path -Path $TemplateRoot -ChildPath $template.Name
        if (-not (Test-Path -LiteralPath $templatePath)) {
            Add-Finding -Severity 'ERROR' -Message ("docs/knowledge/templates/{0} is missing." -f $template.Name)
            continue
        }

        $templateContent = Read-Utf8File -Path $templatePath
        $templateParsed = Get-MarkdownSectionMap -Content $templateContent
        foreach ($heading in $template.Required) {
            $key = Normalize-Key -Text $heading
            if (-not $templateParsed.Sections.ContainsKey($key)) {
                Add-Finding -Severity 'ERROR' -Message ("docs/knowledge/templates/{0} lacks section '{1}'." -f $template.Name, $heading)
            }
        }
    }

    if (-not (Test-Path -LiteralPath $IndexPath)) {
        Add-Finding -Severity 'ERROR' -Message 'docs/knowledge/CLAIM_INDEX.md is missing.'
        return
    }

    $indexFile = Get-Item -LiteralPath $IndexPath
    $indexContent = Read-Utf8File -Path $IndexPath
    Test-RelativeMarkdownLinks -File $indexFile -Content $indexContent -RelPath 'docs/knowledge/CLAIM_INDEX.md'
    Test-SensitiveContent -Content $indexContent -RelPath 'docs/knowledge/CLAIM_INDEX.md'

    foreach ($id in @($script:KnownIds.Keys | Sort-Object)) {
        if ($indexContent -notmatch ("(?<![A-Z0-9-]){0}(?![A-Z0-9-])" -f [regex]::Escape($id))) {
            Add-Finding -Severity 'ERROR' -Message ("{0} exists on disk but is missing from CLAIM_INDEX.md." -f $id)
        }
    }

    foreach ($reference in [regex]::Matches($indexContent, '(?:CLM|EXP|DSC)-\d{4}')) {
        $id = $reference.Value.ToUpperInvariant()
        if (-not $script:KnownIds.ContainsKey($id)) {
            Add-Finding -Severity 'ERROR' -Message ("CLAIM_INDEX.md references missing file {0}." -f $id)
        }
    }

    $indexClaimStatuses = @{}
    foreach ($line in [regex]::Split($indexContent, '\r?\n')) {
        $idMatch = [regex]::Match($line, '(?<![A-Z0-9-])(CLM-\d{4})(?![A-Z0-9-])')
        if (-not $idMatch.Success) {
            continue
        }

        $id = $idMatch.Groups[1].Value.ToUpperInvariant()
        $rowStatuses = @(Get-VocabularyMatches -Text $line -Vocabulary $script:ValidClaimStatuses)
        $rowStatusCount = Get-SequenceCount -Value $rowStatuses

        if ($rowStatusCount -gt 1) {
            Add-Finding -Severity 'ERROR' -Message ("CLAIM_INDEX.md gives multiple statuses for {0} on one row." -f $id)
            continue
        }

        if ($rowStatusCount -eq 1) {
            if ($indexClaimStatuses.ContainsKey($id) -and $indexClaimStatuses[$id] -ne $rowStatuses[0]) {
                Add-Finding -Severity 'ERROR' -Message ("CLAIM_INDEX.md gives conflicting statuses for {0}." -f $id)
            } else {
                $indexClaimStatuses[$id] = $rowStatuses[0]
            }
        }
    }

    foreach ($id in @($script:KnownIds.Keys | Where-Object { $_ -match '^CLM-' } | Sort-Object)) {
        $claimPath = Join-Path -Path $KnowledgeRoot -ChildPath ("claims\{0}.md" -f $id)
        if (-not (Test-Path -LiteralPath $claimPath)) {
            continue
        }

        $claimContent = Read-Utf8File -Path $claimPath
        $claimParsed = Get-MarkdownSectionMap -Content $claimContent
        $statusBody = Get-SectionBody -Sections $claimParsed.Sections -Heading 'Status epistemológico'
        $actualStatuses = @(Get-VocabularyMatches -Text $statusBody -Vocabulary $script:ValidClaimStatuses)

        if ((Get-SequenceCount -Value $actualStatuses) -eq 1) {
            if (-not $indexClaimStatuses.ContainsKey($id)) {
                Add-Finding -Severity 'ERROR' -Message ("CLAIM_INDEX.md does not expose a unique status for {0}." -f $id)
            } elseif ($indexClaimStatuses[$id] -ne $actualStatuses[0]) {
                Add-Finding -Severity 'ERROR' -Message ("CLAIM_INDEX.md says {0} is {1}, but the claim says {2}." -f $id, $indexClaimStatuses[$id], $actualStatuses[0])
            }
        }
    }
}

function Invoke-KnowledgeLedgerAudit {
    $roots = Resolve-AuditRoots -RequestedRoot $WorkspaceRoot
    $repoRoot = $roots.RepoRoot
    $knowledgeRoot = Join-Path -Path $repoRoot -ChildPath 'docs\knowledge'
    $indexPath = Join-Path -Path $knowledgeRoot -ChildPath 'CLAIM_INDEX.md'
    $readmePath = Join-Path -Path $knowledgeRoot -ChildPath 'README.md'
    $templateRoot = Join-Path -Path $knowledgeRoot -ChildPath 'templates'

    if (-not (Test-Path -LiteralPath $knowledgeRoot)) {
        throw ("Knowledge ledger not found: {0}" -f $knowledgeRoot)
    }

    $gitAvailable = $false
    if (-not $SkipGitHistoryCheck -and (Get-Command git -ErrorAction SilentlyContinue)) {
        $gitProbe = Invoke-GitText -Arguments @('-C', $repoRoot, 'rev-parse', '--is-inside-work-tree')
        $gitAvailable = ($gitProbe.ExitCode -eq 0 -and $gitProbe.Text.Trim() -eq 'true')
    }

    if ($Detailed) {
        $gitCheckLabel = 'skipped'
        if ($gitAvailable) {
            $gitCheckLabel = 'enabled'
        }
        Write-Host ("Repository: {0}" -f $repoRoot) -ForegroundColor DarkGray
        Write-Host ("Ledger:     {0}" -f $knowledgeRoot) -ForegroundColor DarkGray
        Write-Host ("Git check:  {0}" -f $gitCheckLabel) -ForegroundColor DarkGray
    }

    foreach ($definition in $script:CollectionDefinitions) {
        $directory = Join-Path -Path $knowledgeRoot -ChildPath $definition.Name
        $files = @()

        if (Test-Path -LiteralPath $directory) {
            $files = @(Get-ChildItem -LiteralPath $directory -Filter '*.md' -File | Sort-Object Name)
        } else {
            Add-Finding -Severity 'ERROR' -Message ("docs/knowledge/{0} directory is missing." -f $definition.Name)
        }

        $script:AllFiles[$definition.Name] = @($files)

        foreach ($file in $files) {
            if ($file.BaseName -match ("^{0}-\d{{4}}$" -f $definition.Prefix)) {
                $id = $file.BaseName.ToUpperInvariant()
                if ($script:KnownIds.ContainsKey($id)) {
                    Add-Finding -Severity 'ERROR' -Message ("Duplicate record ID {0}: {1} and {2}." -f $id, $script:KnownIds[$id], $file.FullName)
                } else {
                    $script:KnownIds[$id] = $file.FullName
                }
            }
        }
    }

    foreach ($definition in $script:CollectionDefinitions) {
        foreach ($file in $script:AllFiles[$definition.Name]) {
            Audit-RecordFile -Definition $definition -File $file -KnowledgeRoot $knowledgeRoot -RepoRoot $repoRoot -GitAvailable $gitAvailable
        }
    }

    Audit-LedgerLevelFiles -KnowledgeRoot $knowledgeRoot -IndexPath $indexPath -ReadmePath $readmePath -TemplateRoot $templateRoot

    $errors = @($script:Findings | Where-Object { $_.Severity -eq 'ERROR' })
    $warnings = @($script:Findings | Where-Object { $_.Severity -eq 'WARNING' })

    Write-Host ''
    Write-Host '=== Knowledge ledger audit ===' -ForegroundColor Cyan
    Write-Host ("Claims:        {0}" -f (Get-SequenceCount -Value $script:AllFiles['claims']))
    Write-Host ("Records:       {0}" -f (Get-SequenceCount -Value $script:AllFiles['experiments']))
    Write-Host ("Discrepancies: {0}" -f (Get-SequenceCount -Value $script:AllFiles['discrepancies']))
    Write-Host ("Errors:        {0}" -f (Get-SequenceCount -Value $errors))
    Write-Host ("Warnings:      {0}" -f (Get-SequenceCount -Value $warnings))
    Write-Host ''

    if ((Get-SequenceCount -Value $script:Findings) -eq 0) {
        Write-Host 'No structural or internal-consistency issues found by the implemented rules.' -ForegroundColor Green
    } else {
        foreach ($finding in $script:Findings) {
            $color = 'DarkYellow'
            if ($finding.Severity -eq 'ERROR') {
                $color = 'Red'
            }
            Write-Host ("  [{0}] {1}" -f $finding.Severity, $finding.Message) -ForegroundColor $color
        }
    }

    Write-Host ''
    Write-Host 'This audit checks documentary structure and internal consistency, not truth.' -ForegroundColor DarkGray
    Write-Host 'Open the primary evidence before relying on any claim.' -ForegroundColor DarkGray

    if ((Get-SequenceCount -Value $errors) -gt 0) {
        return [int]1
    }
    return [int]0
}

try {
    $resultCode = Invoke-KnowledgeLedgerAudit
    exit $resultCode
} catch {
    Write-Host ''
    Write-Host '[FATAL] The auditor itself failed before completing.' -ForegroundColor Red
    Write-Host ("[FATAL] {0}" -f $_.Exception.Message) -ForegroundColor Red
    if ($Detailed) {
        Write-Host $_.ScriptStackTrace -ForegroundColor DarkGray
    }
    exit 2
}
