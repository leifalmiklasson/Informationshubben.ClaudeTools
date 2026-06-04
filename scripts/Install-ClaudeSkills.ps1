<#
.SYNOPSIS
    Installs Informationshubben Claude skills to ~/.claude/commands/

.DESCRIPTION
    Creates symbolic links from ~/.claude/commands/ to this repo's commands/ folder.
    Because these are symlinks, a git pull in this repo instantly updates all skills
    for every repository — no reinstall needed.

    If symbolic links are unavailable (requires Developer Mode or Admin on Windows),
    the script falls back to copying files. In that case run Update-ClaudeSkills.ps1
    after each git pull to refresh the copies.

.PARAMETER Force
    Overwrite existing files or symlinks.

.PARAMETER CopyMode
    Copy files instead of creating symlinks. Use when Developer Mode is not enabled
    and running without admin rights.

.EXAMPLE
    .\Install-ClaudeSkills.ps1
    .\Install-ClaudeSkills.ps1 -Force
    .\Install-ClaudeSkills.ps1 -CopyMode
    .\Install-ClaudeSkills.ps1 -CopyMode -Force
#>
param(
    [switch]$Force,
    [switch]$CopyMode
)

$ErrorActionPreference = 'Stop'

$repoRoot      = Split-Path $PSScriptRoot -Parent
$commandsSrc   = Join-Path $repoRoot "commands"
$commandsDest  = Join-Path $env:USERPROFILE ".claude\commands"

# Ensure destination exists
New-Item -ItemType Directory -Force -Path $commandsDest | Out-Null

# Auto-detect whether symlinks are available (Developer Mode or Admin)
if (-not $CopyMode) {
    $probe     = Join-Path $commandsDest "_symlink_probe_"
    $probeTarget = (Get-ChildItem $commandsSrc -Filter "*.md" | Select-Object -First 1).FullName
    try {
        New-Item -ItemType SymbolicLink -Path $probe -Target $probeTarget -ErrorAction Stop | Out-Null
        Remove-Item $probe -Force
    } catch {
        Write-Warning "Symbolic links unavailable (enable Developer Mode or run as Admin)."
        Write-Warning "Falling back to copy mode. Run Update-ClaudeSkills.ps1 after each git pull."
        $CopyMode = $true
    }
}

$modeLabel = if ($CopyMode) { "COPY" } else { "LINK" }
$installed = 0
$skipped   = 0

foreach ($file in Get-ChildItem $commandsSrc -Filter "*.md") {
    $dest = Join-Path $commandsDest $file.Name

    if (Test-Path $dest) {
        if (-not $Force) {
            Write-Host ("  SKIP  " + $file.Name + "  (already exists — use -Force to overwrite)") -ForegroundColor Yellow
            $skipped++
            continue
        }
        Remove-Item $dest -Force
    }

    if ($CopyMode) {
        Copy-Item $file.FullName $dest
    } else {
        New-Item -ItemType SymbolicLink -Path $dest -Target $file.FullName | Out-Null
    }

    Write-Host ("  " + $modeLabel + "  " + $file.Name) -ForegroundColor Green
    $installed++
}

Write-Host ""
if ($CopyMode) {
    Write-Host ("Done. $installed installed as copies, $skipped skipped.") -ForegroundColor Cyan
    Write-Host "Run Update-ClaudeSkills.ps1 after each git pull to refresh." -ForegroundColor Yellow
} else {
    Write-Host ("Done. $installed installed as symlinks, $skipped skipped.") -ForegroundColor Cyan
    Write-Host "Symlinks are live — git pull in this repo updates all skills instantly." -ForegroundColor Cyan
}
