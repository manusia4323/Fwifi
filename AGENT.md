# AGENT.md — Memori Permanen Proyek

## Identitas Proyek

- **Nama Proyek:** Fwifi (Realtime LAN Scanner)
- **Lokasi:** `/root/hack/Fwifi`
- **Bahasa:** Rust
- **Rust Edition:** 2021
- **Versi saat ini:** `0.1.0`

## Tujuan Proyek

Fwifi bertujuan menjadi scanner jaringan lokal yang sangat cepat, ringan, dan real-time menggunakan Rust. Fitur scanner belum diimplementasikan. Pada tahap sekarang, repository hanya menyiapkan fondasi lingkungan pengembangan dan build.

## Arsitektur Saat Ini

Arsitektur saat ini sengaja minimal:

- Hanya terdapat kerangka proyek binary Rust dasar.
- Entry point berada di `src/main.rs`.
- `src/main.rs` hanya memiliki fungsi `main()` yang mencetak pesan kesiapan environment:
  `Fwifi - Environment Ready.`
- Belum ada logika scanner jaringan.
- Belum ada logika ARP.
- Belum ada tabel jaringan atau tampilan real-time.
- Belum ada library eksternal atau dependency crate.
- Build release dioptimalkan untuk ukuran binary dan portability menggunakan konfigurasi pada `Cargo.toml`.
- Target build portable yang dituju adalah `x86_64-unknown-linux-musl`.

## Aturan Koding (WAJIB DIPATUHI)

1. Gunakan Rust Edition 2021.
2. Selalu optimalkan ukuran binary. Pertahankan dan hormati konfigurasi `[profile.release]` di `Cargo.toml`:
   - `opt-level = "z"`
   - `lto = true`
   - `codegen-units = 1`
   - `panic = "abort"`
   - `strip = true`
3. Jangan menambahkan dependency atau crate sebelum diminta secara eksplisit oleh pemilik proyek.
4. Jangan menambahkan fungsi selain `main()` ke `src/main.rs` selama fase kerangka dasar ini.
5. Jangan membuat atau menyisipkan logika scanner, ARP, probing jaringan, tabel jaringan, atau fitur runtime lain sebelum diminta secara eksplisit.
6. Pertahankan proyek agar dapat dibuild dengan Cargo dan siap dikompilasi menggunakan target `x86_64-unknown-linux-musl`.
7. Perubahan pada struktur atau konfigurasi proyek harus tetap konsisten dengan tujuan build statis/portable.
8. Jangan menganggap dependency yang disebut di roadmap sudah terpasang. Dependency hanya boleh ditambahkan setelah ada instruksi eksplisit untuk fase tersebut.
9. Dokumentasikan perubahan setup atau build yang relevan pada `README.md` jika diperlukan.

## Rencana Masa Depan (Roadmap)

### Fase 1 — Selesai

Setup environment dan build statis:

- Membuat struktur proyek Cargo dasar.
- Menetapkan Rust Edition 2021.
- Menyiapkan konfigurasi release untuk binary berukuran kecil.
- Menyiapkan instruksi target `x86_64-unknown-linux-musl`.
- Menyediakan Makefile untuk build, build statis, clean, dan run.

### Fase 2 — Belum Dimulai

Menambahkan library `r-lanlib` dan `tokio` untuk kebutuhan ARP scanning.

Dependency tersebut **belum boleh ditambahkan** sebelum diminta secara eksplisit. Implementasi fase ini juga belum ada.

### Fase 3 — Belum Dimulai

Membuat tampilan tabel real-time menggunakan `crossterm`.

Dependency dan implementasi untuk fase ini **belum boleh ditambahkan** sebelum diminta secara eksplisit.

## Instruksi Untuk AI di Sesi Baru

> Saat sesi baru dimulai, SELALU baca file `AGENT.md` ini terlebih dahulu sebelum melakukan perubahan kode apa pun. Pahami konteks proyek dari file ini.

Sebelum mengubah file apa pun, AI harus:

1. Membaca `AGENT.md` dari root proyek.
2. Memeriksa keadaan `Cargo.toml` dan struktur proyek saat ini.
3. Memastikan permintaan perubahan sesuai dengan fase roadmap dan aturan dependency.
4. Tidak mengimplementasikan fitur yang belum diminta.
5. Menjaga `src/main.rs` tetap hanya memiliki `main()` selama proyek masih berada pada fase kerangka dasar.

## Batasan Fase Saat Ini

Fase saat ini adalah **Fase 1 — Setup environment & build statis**. Jangan melanjutkan ke Fase 2 atau Fase 3 secara otomatis. Proyek harus tetap kosong dari logika jaringan dan dependency eksternal sampai ada instruksi baru yang jelas.
