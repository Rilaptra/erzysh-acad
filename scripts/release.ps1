param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$BumpOrVersion,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
Push-Location $RepoRoot

try {
    # 1. Cek git status bersih
    $dirty = git status --porcelain
    if ($dirty) {
        Write-Error "Working tree belum bersih! Commit atau stash perubahan dulu sebelum release."
    }

    # 2. Validasi LISP & XML sebelum bump
    if (Get-Command python -ErrorAction SilentlyContinue) {
        python scripts/validate-lisp.py
        if ($LASTEXITCODE -ne 0) { Write-Error "Validasi LISP/XML gagal!" }
    } elseif (Get-Command py -ErrorAction SilentlyContinue) {
        py scripts/validate-lisp.py
        if ($LASTEXITCODE -ne 0) { Write-Error "Validasi LISP/XML gagal!" }
    }

    # 3. Baca versi saat ini dari ErzyshRibbon.csproj
    $csprojPath = "src/ErzyshRibbon/ErzyshRibbon.csproj"
    $pkgPath    = "bundle/PackageContents.xml"
    $csprojTxt  = Get-Content $csprojPath -Raw

    if ($csprojTxt -notmatch '<Version>(\d+)\.(\d+)\.(\d+)</Version>') {
        Write-Error "Tag <Version>X.Y.Z</Version> tidak ditemukan di $csprojPath"
    }
    $maj = [int]$Matches[1]; $min = [int]$Matches[2]; $pat = [int]$Matches[3]

    $newVer = switch ($BumpOrVersion.ToLower()) {
        "major" { "$($maj + 1).0.0" }
        "minor" { "$maj.$($min + 1).0" }
        "patch" { "$maj.$min.$($pat + 1)" }
        default { $BumpOrVersion.TrimStart('v') }
    }

    if ($newVer -notmatch '^\d+\.\d+\.\d+$') {
        Write-Error "Format versi tidak valid: '$newVer'. Gunakan major | minor | patch | X.Y.Z"
    }

    $tag = "v$newVer"
    Write-Host "Merilis versi: $maj.$min.$pat -> $tag" -ForegroundColor Cyan

    if ($DryRun) {
        Write-Host "[DRY-RUN] Tidak ada file diubah atau di-push." -ForegroundColor Yellow
        exit 0
    }

    # 4. Update versi di .csproj & PackageContents.xml (CASE-SENSITIVE -creplace agar tidak merusak <?xml version="1.0"?>!)
    $utf8NoBom = New-Object System.Text.UTF8Encoding $false
    $csprojNew = $csprojTxt -creplace '<Version>[^<]+</Version>', "<Version>$newVer</Version>"
    [System.IO.File]::WriteAllText((Resolve-Path $csprojPath).Path, $csprojNew, $utf8NoBom)

    $pkgTxt = Get-Content $pkgPath -Raw
    $pkgNew = ($pkgTxt -creplace 'AppVersion="[^"]+"', "AppVersion=`"$newVer`"") -creplace '(?<=\s)Version="[^"]+"', "Version=`"$newVer`""
    [System.IO.File]::WriteAllText((Resolve-Path $pkgPath).Path, $pkgNew, $utf8NoBom)

    # 5. Validasi ulang XML setelah bump sebelum commit!
    if (Get-Command python -ErrorAction SilentlyContinue) {
        python scripts/validate-lisp.py
        if ($LASTEXITCODE -ne 0) { Write-Error "Validasi pasca-bump gagal!" }
    } elseif (Get-Command py -ErrorAction SilentlyContinue) {
        py scripts/validate-lisp.py
        if ($LASTEXITCODE -ne 0) { Write-Error "Validasi pasca-bump gagal!" }
    }

    # 6. Commit, Tag, Push -> memicu GitHub Actions release.yml
    git add $csprojPath $pkgPath
    git commit -m "chore(release): $tag"
    git tag -a $tag -m "Release $tag"
    git push origin main --follow-tags

    Write-Host ""
    Write-Host "(OK) Tag $tag berhasil di-push! GitHub Actions akan otomatis build & publish Release." -ForegroundColor Green
    Write-Host "Pantau progress di: https://github.com/Rilaptra/erzysh-acad/actions" -ForegroundColor Cyan
} finally {
    Pop-Location
}
