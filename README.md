# BUMDes Pundung Wangi — Native Flutter Windows Desktop

Aplikasi akuntansi & administrasi **BUMDes Pundung Wangi** (Desa Kepundungan, Kec. Srono, Banyuwangi) berbasis **Flutter Windows Desktop** (native Dart + SQLite FFI + PDF/Printing + Backup/Restore JSON).

## Fitur Utama
- **Database SQLite Lokal (`sqflite_common_ffi`)** tersimpan aman di folder data aplikasi Windows (`getApplicationSupportDirectory`).
- **Rekap Jurnal** dengan pengurutan kronologis berdasarkan tanggal (`YYYY-MM-DD`).
- **Kwitansi Kolektif** fleksibel (`No`, `Nama`, `Keterangan` preset/custom, `Nilai`, `Tarif`, `Jumlah`) dengan baris `SUM` otomatis di bawah kolom `Nilai`.
- **Neraca Ringkas** (termasuk `Aset Lainnya` dan pemisahan unit).
- **Backup & Restore JSON** dengan validasi skema.
- **Cetak / Preview PDF** (`pdf` + `printing`) dan **QR Code** (`qr_flutter`).
- **GitHub Actions CI/CD** otomatis build `.exe` Windows release di `.github/workflows/build_windows.yml`.

## Cara Pakai di GitHub (Tinggal Upload)
1. Ekstrak seluruh isi folder `bumdes_desktop` ke repository GitHub baru (atau root repo).
2. Pastikan branch utama bernama `main` atau `master`.
3. Buka tab **Actions** → pilih workflow **Build Windows EXE** → jalankan atau tunggu otomatis selesai setelah push.
4. Unduh artifact `bumdes-pundung-wangi-windows-release.zip`.

## Build Lokal & Installer
```powershell
flutter pub get
flutter analyze
flutter build windows --release
```
Gunakan script `installer/bumdes_setup.iss` dengan **Inno Setup** untuk membuat installer `.exe` standar tanpa menghapus database saat update.
