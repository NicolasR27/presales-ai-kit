# Installs the presales skills for Claude Code and/or Gemini CLI on Windows. Safe to run twice.
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
$mark = "<!-- presales-ai-kit -->"
$home_ = $env:USERPROFILE
$claude = Join-Path $home_ ".claude"
$gemini = Join-Path $home_ ".gemini"

if ((Get-Command claude -ErrorAction SilentlyContinue) -or (Test-Path $claude)) {
  New-Item -ItemType Directory -Force -Path (Join-Path $claude "skills") | Out-Null
  Copy-Item -Recurse -Force "skills\*" (Join-Path $claude "skills")
  $f = Join-Path $claude "CLAUDE.md"
  if (-not (Test-Path $f) -or -not (Select-String -Quiet -Path $f -Pattern "presales-ai-kit")) {
    Add-Content -Path $f -Value "`n$mark"
    Get-Content RULES.md | Add-Content -Path $f
  }
  $m = Join-Path $claude "presales-memory.md"
  if (-not (Test-Path $m)) { Copy-Item MEMORY.md $m }
  Write-Host "OK  Claude Code: 8 skills in $claude\skills, rules in $f, memory in $m"
}
if ((Get-Command gemini -ErrorAction SilentlyContinue) -or (Test-Path $gemini)) {
  New-Item -ItemType Directory -Force -Path $gemini | Out-Null
  $f = Join-Path $gemini "GEMINI.md"
  if (-not (Test-Path $f) -or -not (Select-String -Quiet -Path $f -Pattern "presales-ai-kit")) {
    Add-Content -Path $f -Value "`n$mark"
    Get-Content ALL-IN-ONE.md | Add-Content -Path $f
  }
  Write-Host "OK  Gemini CLI: playbooks + rules in $f"
}
Write-Host "Done. Restart your AI tool."
