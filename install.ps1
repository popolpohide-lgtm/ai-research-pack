# AI Research Pack - ローカルインストーラ (Windows / PowerShell)
# スキルとサブエージェントを .claude フォルダにコピーします。
#
# 既定（全プロジェクト共通）:
#   powershell -ExecutionPolicy Bypass -File .\install.ps1
# コピー先を指定（プロジェクト単位など）:
#   powershell -ExecutionPolicy Bypass -File .\install.ps1 -Dest "C:\Users\user\Documents\000claude\.claude"

param(
  [string]$Dest = (Join-Path $env:USERPROFILE ".claude")
)

$ErrorActionPreference = "Stop"
$src = $PSScriptRoot

New-Item -ItemType Directory -Force -Path (Join-Path $Dest "skills") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $Dest "agents") | Out-Null

Copy-Item -Recurse -Force (Join-Path $src "skills\*") (Join-Path $Dest "skills")
Copy-Item -Recurse -Force (Join-Path $src "agents\*") (Join-Path $Dest "agents")

Write-Host ""
Write-Host "インストール完了: $Dest" -ForegroundColor Green
Write-Host "  - skills/deep-research"
Write-Host "  - skills/game-tech-research"
Write-Host "  - agents/web-researcher.md"
Write-Host ""
Write-Host "そのフォルダで Claude Code を開き、/reload-skills を実行してください。"
