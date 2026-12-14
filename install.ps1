<#
.SYNOPSIS
  Copy the four skills into your Claude Code personal skills folder.
.DESCRIPTION
  Stops if any of the four is already installed. With -Force, moves the existing folders
  to a timestamped backup beside the skills folder first. Nothing else is changed.
#>
param(
    [string]$Destination = (Join-Path $HOME '.claude/skills'),
    [switch]$Force
)
$ErrorActionPreference = 'Stop'
$names = 'repo-review', 'feature', 'inspect', 'closeout'
$source = Join-Path $PSScriptRoot 'skills'

$existing = @($names | Where-Object { Test-Path -LiteralPath (Join-Path $Destination $_) })
if ($existing.Count -gt 0 -and -not $Force) {
    Write-Host "Already installed in ${Destination}: $($existing -join ', ')"
    Write-Host "Nothing was changed. Run again with -Force to back those up and replace them."
    exit 1
}

New-Item -ItemType Directory -Force $Destination | Out-Null
if ($existing.Count -gt 0) {
    $backup = Join-Path (Split-Path -Parent ([IO.Path]::GetFullPath($Destination))) ('skills-backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
    New-Item -ItemType Directory $backup | Out-Null
    foreach ($n in $existing) { Move-Item -LiteralPath (Join-Path $Destination $n) -Destination (Join-Path $backup $n) }
    Write-Host "Backed up to $backup"
}
foreach ($n in $names) { Copy-Item -LiteralPath (Join-Path $source $n) -Destination (Join-Path $Destination $n) -Recurse }
Write-Host "Installed $($names -join ', ') into $Destination"
Write-Host "Start a new Claude Code session, then type /repo-review <repository>."
