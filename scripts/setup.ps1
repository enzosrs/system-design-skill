<#
.SYNOPSIS
    One-command setup for system-design-skill (system-designer-pro).
.DESCRIPTION
    Installs the skill (SKILL.md + references) into Antigravity (~/.agents/skills)
    and any detected AI agent directories (~/.claude, ~/.cursor, ~/.codex).
#>
[CmdletBinding()]
param(
    [switch]$AllClients,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$SkillName = "system-designer-pro"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

function Get-TargetSkillDirs {
    $candidates = @(
        @{ Name = "Antigravity / Universal"; Root = (Join-Path $env:USERPROFILE ".agents"); Always = $true },
        @{ Name = "Claude Code";             Root = (Join-Path $env:USERPROFILE ".claude"); Always = $false },
        @{ Name = "Cursor";                  Root = (Join-Path $env:USERPROFILE ".cursor"); Always = $false },
        @{ Name = "OpenAI Codex";            Root = (Join-Path $env:USERPROFILE ".codex");  Always = $false }
    )
    $targets = @()
    foreach ($c in $candidates) {
        if ($AllClients -or $c.Always -or (Test-Path $c.Root)) {
            $targets += [pscustomobject]@{
                Agent = $c.Name
                Path  = (Join-Path (Join-Path $c.Root "skills") $SkillName)
            }
        }
    }
    return $targets
}

function Copy-CleanSkill {
    param([string]$Source, [string]$Dest)
    if ($DryRun) {
        Write-Host "  [DRY-RUN] Would install skill -> $Dest" -ForegroundColor Yellow
        return
    }
    if (Test-Path $Dest) { Remove-Item -Recurse -Force $Dest }
    New-Item -ItemType Directory -Force -Path $Dest | Out-Null
    Get-ChildItem -Path $Source -Force | Where-Object { $_.Name -ne ".git" } | ForEach-Object {
        Copy-Item -Path $_.FullName -Destination (Join-Path $Dest $_.Name) -Recurse -Force
    }
    Write-Host "  [INSTALLED] $Dest" -ForegroundColor Green
}

Write-Host "=== Setting up System Designer Pro ($SkillName) ===" -ForegroundColor Cyan
$targets = Get-TargetSkillDirs
foreach ($t in $targets) {
    Write-Host "Target: $($t.Agent)" -ForegroundColor Gray
    Copy-CleanSkill -Source $RepoRoot -Dest $t.Path
}

Write-Host "`n=== External Tools ===" -ForegroundColor Cyan
Write-Host "  [OK] Zero external binaries or MCP servers required." -ForegroundColor Green
Write-Host "`nSetup complete! Activate by asking your agent to use 'system-designer-pro'." -ForegroundColor Cyan
