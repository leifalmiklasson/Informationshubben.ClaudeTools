<#
.SYNOPSIS
    Pulls the latest skills from origin and installs any newly added ones.

.DESCRIPTION
    Runs git pull in this repo, then calls Install-ClaudeSkills.ps1 to create
    symlinks for any skill files that were added since the last install.

    If you installed with -CopyMode, pass -CopyMode here too so that existing
    copies are also refreshed with the latest content.

.PARAMETER CopyMode
    Re-copy all files after pulling. Use if you originally installed with -CopyMode.

.EXAMPLE
    .\Update-ClaudeSkills.ps1
    .\Update-ClaudeSkills.ps1 -CopyMode
#>
param(
    [switch]$CopyMode
)

$repoRoot = Split-Path $PSScriptRoot -Parent

Write-Host "Pulling latest from origin..." -ForegroundColor Cyan
git -C $repoRoot pull

Write-Host ""
Write-Host "Installing any new skills..." -ForegroundColor Cyan

if ($CopyMode) {
    & "$PSScriptRoot\Install-ClaudeSkills.ps1" -Force -CopyMode
} else {
    # Symlink mode: only install skills that are new (no -Force, existing symlinks are already up to date)
    & "$PSScriptRoot\Install-ClaudeSkills.ps1"
}
