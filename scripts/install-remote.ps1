param(
    [string]$Repo = "Rilaptra/erzysh-acad",
    [string]$Version = "latest"
)

$ErrorActionPreference = "Stop"

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  ERZYSH-ACAD - 1-LINE REMOTE INSTALLER (GITHUB RELEASES)" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan

$apiUrl = if ($Version -eq "latest") {
    "https://api.github.com/repos/$Repo/releases/latest"
} else {
    $tag = if ($Version.StartsWith("v")) { $Version } else { "v$Version" }
    "https://api.github.com/repos/$Repo/releases/tags/$tag"
}

Write-Host "[1/3] Mengambil info rilis dari $Repo ($Version)..." -ForegroundColor Green
$release = Invoke-RestMethod -Uri $apiUrl -Headers @{ "User-Agent" = "erzysh-acad-installer" }
$asset = $release.assets | Where-Object { $_.name -like "*.bundle.zip" } | Select-Object -First 1

if (-not $asset) {
    Write-Error "Asset *.bundle.zip tidak ditemukan pada rilis $($release.tag_name)."
}

$tmpZip = Join-Path $env:TEMP $asset.name
Write-Host "[2/3] Mengunduh $($asset.name)..." -ForegroundColor Green
Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $tmpZip

$pluginsDir = Join-Path $env:APPDATA "Autodesk\ApplicationPlugins"
$bundleRoot = Join-Path $pluginsDir "ErzyshToolkit.bundle"
New-Item -ItemType Directory -Force -Path $pluginsDir | Out-Null

if (Test-Path $bundleRoot) {
    Remove-Item $bundleRoot -Recurse -Force
}

Write-Host "[3/3] Mengekstrak ke $bundleRoot ..." -ForegroundColor Green
Expand-Archive -Path $tmpZip -DestinationPath $pluginsDir -Force
Remove-Item $tmpZip -Force -ErrorAction SilentlyContinue
Get-ChildItem -Path $bundleRoot -Recurse | Unblock-File -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "(OK) ERZYSH Toolkit $($release.tag_name) berhasil dipasang!" -ForegroundColor Cyan
Write-Host "Buka ulang Civil 3D / AutoCAD 2024 untuk mengaktifkan tab ERZYSH." -ForegroundColor White
