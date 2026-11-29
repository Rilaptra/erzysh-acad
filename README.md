# erzysh-acad — ERZYSH Toolkit & Native Ribbon untuk Civil 3D / AutoCAD 2024

Suite otomatisasi **AutoLISP (`ERZYSH4.lsp`)** + **Data-Driven Native Ribbon (`.NET C#`)** untuk **Autodesk Civil 3D 2024** & **AutoCAD 2024**, lengkap dengan **Autodesk `.bundle` AutoLoader** dan pipeline **GitHub Actions CI/CD**.

## Fitur Utama

- **Data-Driven Native Ribbon (`ERZYSH` Tab)**: Edit blok `;; @RIBBON-START ... ;; @RIBBON-END` di `lisp/ERZYSH4.lsp` lalu klik **Hot-Reload (`RL`)** — tombol Ribbon langsung berubah *live* tanpa `dotnet build` dan tanpa restart Civil 3D.
- **View & Auto-Plot (`EZPLOT`, `EZV`, `EZVO`)**: Plot Single/Batch dengan *temp bounding box* layer `Defpoints`, crop presisi rasio bounding box, format **JPG / PNG (Solid & Transparan) / PDF / WEBP**, 4 tier resolusi (960px–4096px), **Pick Teks**, Named View Manager, dan Zoom Object anti-mental di koordinat UTM/Geolocation.
- **Drafting & Layout (`EZL`, `EZB`, `EZP`, `EZS`, `EZT`, `EZR`, `EZN`, `EZF`, `EZC`, `EZVA`)**: Otomatisasi layout, viewport, penomoran halaman, regex replace, dan audit viewport.
- **Bridge 2D & 3D + SAP2000 Studio (`EZAG`, `EZA`, `EZTZ`, `EZH`, `EZ3D`, `EZDG`, `EZB3D`, `EZSAP`)**.

---

## Instalasi Cepat (1 Baris — Tanpa Perlu `.NET SDK`)

Setelah kamu mem-publish minimal 1 GitHub Release, di laptop mana pun cukup tutup Civil 3D lalu jalankan di PowerShell:

```powershell
irm https://raw.githubusercontent.com/Rilaptra/erzysh-acad/main/scripts/install-remote.ps1 | iex
```

---

## Setup Pertama Kali ke GitHub (`Rilaptra/erzysh-acad`)

1. Ekstrak isi paket `erzysh-acad/` ke folder lokal kamu (mis. `C:\SHEVA\Project\AutoCad\erzysh-acad`).
2. Inisialisasi git dan push ke remote:
   ```powershell
   git init -b main
   git remote add origin https://github.com/Rilaptra/erzysh-acad.git
   git add .
   git commit -m "feat: initial erzysh-acad toolkit, data-driven ribbon, and CI/CD"
   git push -u origin main
   ```
3. Cek tab **Actions** di GitHub — workflow **`CI`** otomatis memvalidasi sintaks LISP, manifest `@RIBBON`, XML, dan mem-build `ErzyshRibbon.dll` di runner `windows-latest` menggunakan paket resmi NuGet `AutoCAD.NET 24.3.0`.

---

## Workflow Pengembangan Harian

### A. Build & Pasang Lokal
```powershell
.\scripts\install-local.ps1
```
*(Gunakan `.\scripts\install-local.ps1 -UseLocalAcad` jika ingin build offline memakai DLL di `C:\Program Files\Autodesk\AutoCAD 2024`.)*

### B. Update Fitur / Tombol Ribbon (Tanpa Compile C# Lagi!)
1. Edit `lisp/ERZYSH4.lsp` (termasuk blok `;; @RIBBON-START ... ;; @RIBBON-END`).
2. Salin ke `%APPDATA%\Autodesk\ApplicationPlugins\ErzyshToolkit.bundle\Contents\ERZYSH4.lsp` (atau jalankan `RL` yang mengarah ke file kerjamu).
3. Klik **Hot-Reload (`RL`)** di Ribbon Civil 3D → perintah LISP + tombol Ribbon langsung diperbarui secara *live*.

### C. Publish Release Baru (1 Perintah — Ship Style)
```powershell
# Bump otomatis: patch | minor | major | atau versi eksplisit (mis. 4.2.0)
.\scriptselease.ps1 patch
```
Script `scripts/release.ps1` otomatis:
1. Memastikan working tree bersih dan memvalidasi `ERZYSH4.lsp` + XML.
2. Memperbarui versi di `src/ErzyshRibbon/ErzyshRibbon.csproj` dan `bundle/PackageContents.xml`.
3. Membuat commit `chore(release): vX.Y.Z`, tag `vX.Y.Z`, dan push `--follow-tags`.
4. **GitHub Actions (`release.yml`)** otomatis mem-build DLL, membungkus `ErzyshToolkit-vX.Y.Z.bundle.zip` + `ERZYSH4.lsp` + `SHA256SUMS.txt`, dan mempublikasikan **GitHub Release**!
