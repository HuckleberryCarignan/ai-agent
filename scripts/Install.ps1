# Install agents and skills globally for the current user
# Windows PowerShell version


$ErrorActionPreference = "Stop"


$RepoRoot = Split-Path -Parent $PSScriptRoot
$ClaudeHome = Join-Path $env:USERPROFILE ".claude"


Write-Host "Installing AI Agent Base globally..." -ForegroundColor Cyan
Write-Host ""


# Create directories
New-Item -ItemType Directory -Path "$ClaudeHome\agents" -Force | Out-Null
New-Item -ItemType Directory -Path "$ClaudeHome\skills" -Force | Out-Null


# Copy agents
Write-Host "→ Installing agents..." -ForegroundColor Yellow
$AgentsSource = Join-Path $RepoRoot ".claude\agents"
if (Test-Path $AgentsSource) {
    Copy-Item "$AgentsSource\*.md" "$ClaudeHome\agents\" -Force
    $AgentCount = (Get-ChildItem "$ClaudeHome\agents\*.md").Count
    Write-Host "  ✓ Installed $AgentCount agents" -ForegroundColor Green
} else {
    Write-Host "  ⚠ No agents found in .claude/agents/ - run sync-agents.py first" -ForegroundColor Yellow
}


# Copy skills
Write-Host ""
Write-Host "→ Installing skills..." -ForegroundColor Yellow
$SkillsSource = Join-Path $RepoRoot ".claude\skills"
if (Test-Path $SkillsSource) {
    $SkillDirs = Get-ChildItem $SkillsSource -Directory
    foreach ($SkillDir in $SkillDirs) {
        $SkillName = $SkillDir.Name
        $DestPath = Join-Path $ClaudeHome "skills\$SkillName"
        Copy-Item $SkillDir.FullName $DestPath -Recurse -Force
        Write-Host "  ✓ Installed skill: $SkillName" -ForegroundColor Green
    }
} else {
    Write-Host "  ⚠ No skills found in .claude/skills/" -ForegroundColor Yellow
}


Write-Host ""
Write-Host "✓ Installation complete" -ForegroundColor Green
Write-Host ""
Write-Host "Installed to: $ClaudeHome"
Write-Host ""


Write-Host "Available agents:"
if (Test-Path "$ClaudeHome\agents\*.md") {
    Get-ChildItem "$ClaudeHome\agents\*.md" | ForEach-Object {
        Write-Host "  - $($_.BaseName)"
    }
} else {
    Write-Host "  (none)"
}


Write-Host ""
Write-Host "Available skills:"
if (Test-Path "$ClaudeHome\skills\*") {
    Get-ChildItem "$ClaudeHome\skills" -Directory | ForEach-Object {
        Write-Host "  - $($_.Name)"
    }
} else {
    Write-Host "  (none)"
}


Write-Host ""
Write-Host "Usage:"
Write-Host "  /agents              - List available agents"
Write-Host "  /summarize [filter]  - Summarize content with optional perspective filter"
Write-Host ""