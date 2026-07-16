[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$tracked = @(& git -C $root ls-files)
if ($LASTEXITCODE -ne 0) { throw 'git ls-files failed' }

$forbiddenExtensions = @('.jar', '.class', '.bundle', '.7z', '.rar')
$forbiddenNames = @('accounts.json', 'level.dat', 'servers.dat', 'options.txt')
$violations = foreach ($relative in $tracked) {
    $name = [IO.Path]::GetFileName($relative)
    $extension = [IO.Path]::GetExtension($relative).ToLowerInvariant()
    if ($forbiddenExtensions -contains $extension -or $forbiddenNames -contains $name.ToLowerInvariant()) { $relative }
}
if ($violations) {
    $violations | ForEach-Object { Write-Error "Forbidden tracked file: $_" }
    exit 1
}
Write-Host "Repository policy check passed for $($tracked.Count) tracked files."
