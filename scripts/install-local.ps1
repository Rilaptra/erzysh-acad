param(
    [string]$Config = "Release",
    [switch]$UseLocalAcad,
    [string]$AcadDir = "C:\Program Files\Autodesk\AutoCAD 2024"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  ERZYSH-ACAD - LOCAL BUILD & BUNDLE INSTALLER" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan

if (-not (Get-Command dotnet -ErrorAction SilentlyContinue)) {
    Write-Error "dotnet CLI tidak ditemukan! Pastikan .NET SDK sudah terinstal."
}

$csproj = Join-Path $RepoRoot "src\ErzyshRibbon\ErzyshRibbon.csproj"
Write-Host "[1/3] Building ErzyshRibbon.dll ($Config)..." -ForegroundColor Green

if ($UseLocalAcad) {
    dotnet build $csproj -c $Config "-p:UseLocalAcad=true" "-p:AcadDir=$AcadDir"
} else {
    dotnet build $csproj -c $Config
}
if ($LASTEXITCODE -ne 0) {
    Write-Error "Build gagal!"
}

$dllPath = Join-Path $RepoRoot "src\ErzyshRibbon\bin\$Config\net48\ErzyshRibbon.dll"
$lspPath = Join-Path $RepoRoot "lisp\ERZYSH4.lsp"
$pkgPath = Join-Path $RepoRoot "bundle\PackageContents.xml"

$bundleRoot  = Join-Path $env:APPDATA "Autodesk\ApplicationPlugins\ErzyshToolkit.bundle"
$contentsDir = Join-Path $bundleRoot "Contents"

Write-Host "[2/3] Deploying bundle to: $bundleRoot" -ForegroundColor Green
New-Item -ItemType Directory -Force -Path $contentsDir | Out-Null

Copy-Item $pkgPath (Join-Path $bundleRoot "PackageContents.xml") -Force
Copy-Item $dllPath (Join-Path $contentsDir "ErzyshRibbon.dll") -Force
Copy-Item $lspPath (Join-Path $contentsDir "ERZYSH4.lsp") -Force

Get-ChildItem -Path $bundleRoot -Recurse | Unblock-File -ErrorAction SilentlyContinue

Write-Host "[3/3] Selesai! Buka Civil 3D 2024 dan klik 'Always Load' jika diminta." -ForegroundColor Green
