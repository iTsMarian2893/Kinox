$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
if (-not (Get-Command node -ErrorAction SilentlyContinue)) { throw 'Node.js 22 LTS is required.' }
if (-not (Get-Command cargo -ErrorAction SilentlyContinue)) { throw 'Rust stable is required. Install it with rustup.' }
npm install
npm run tauri -- build --bundles nsis
if ($LASTEXITCODE -ne 0) { throw 'Tauri build failed.' }
Write-Host 'Installer output: src-tauri\target\release\bundle\nsis' -ForegroundColor Green
