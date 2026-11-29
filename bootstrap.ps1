$ErrorActionPreference = "Stop"

# Strix Suite + Antigravity Multi-Agent Bots Windows Bootstrap
Write-Host "[bootstrap] 1/2 Installing Strix Suite binaries..." -ForegroundColor Cyan
irm "https://raw.githubusercontent.com/seven0070/strix-suite/main/install.ps1" | iex

Write-Host "[bootstrap] 2/2 Installing Antigravity Multi-Agent Bots..." -ForegroundColor Cyan
$BotsDir = Join-Path $env:USERPROFILE ".strix\bots"
if (Test-Path (Join-Path $BotsDir ".git")) {
    git -C $BotsDir pull --ff-only
} else {
    New-Item -ItemType Directory -Path (Split-Path $BotsDir -Parent) -Force | Out-Null
    git clone --depth 1 "https://github.com/seven0070/antigravity-multi-agent-bots.git" $BotsDir
}

$BinDir = Join-Path $env:USERPROFILE ".local\bin"
New-Item -ItemType Directory -Path $BinDir -Force | Out-Null
$CmdPath = Join-Path $BinDir "civilisation.cmd"
"@echo off`r`nwsl -d Ubuntu -- python3 `"$($BotsDir -replace '\\','/' -replace '^([A-Za-z]):', { '/mnt/' + $_.Groups[1].Value.ToLower() })/civilisation.py`" %*`r`n" | Set-Content -Path $CmdPath -NoNewline

Write-Host "[bootstrap] Done! Available: strix-browser, strix-box, strix-ctl, strix-claude, civilisation" -ForegroundColor Green
