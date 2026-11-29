# Changelog

All notable changes to **erzysh-acad** will be documented in this file.

## [4.1.0] - 2026-11-30
### Added
- **Data-Driven Native Ribbon (`ErzyshRibbon.dll`)** untuk Autodesk Civil 3D / AutoCAD 2024 dengan auto-refresh live saat `RL` (Hot-Reload) dari blok `;; @RIBBON-START ... ;; @RIBBON-END` di `ERZYSH4.lsp`.
- **Smart Auto-Plot Studio (`EZPLOT`)**: mode Single, Batch Per-Objek (urut Atas->Bawah, Kiri->Kanan), & Batch Loop, temp bounding box layer `Defpoints`, auto-crop sesuai rasio, format JPG/PNG (Solid & Transparan)/PDF/WEBP, 4 tingkat resolusi, serta tombol **Pick Teks**.
- **Smart View Manager (`EZV`)** & **UTM-Safe Zoom Object (`EZVO`)** anti-mental untuk gambar georeferensi/UTM di Civil 3D.
- **GitHub Actions CI/CD** (`ci.yml` & `release.yml`) dengan validasi LISP/XML otomatis, build .NET via NuGet `AutoCAD.NET 24.3.0`, auto-packaging `.bundle.zip`, serta 1-line remote installer.
