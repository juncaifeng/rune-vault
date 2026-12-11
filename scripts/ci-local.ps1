<#
  本地复现 GitHub Actions 的检查顺序。
  用法：pwsh -File scripts/ci-local.ps1
#>
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$app = Join-Path $root "apps\desktop"

Push-Location $app
try {
    Write-Host "== rustfmt ==" -ForegroundColor Cyan
    cargo fmt --all --check

    Write-Host "== metadata --locked ==" -ForegroundColor Cyan
    cargo metadata --locked --format-version 1 > $null

    Write-Host "== clippy ==" -ForegroundColor Cyan
    cargo clippy --locked --all-targets

    Write-Host "== tests ==" -ForegroundColor Cyan
    cargo test --locked
} finally {
    Pop-Location
}

Write-Host "== render smoke ==" -ForegroundColor Cyan
pwsh -File (Join-Path $PSScriptRoot "verify.ps1")
