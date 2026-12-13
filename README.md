# Fwifi

Fwifi adalah fondasi proyek Rust untuk **Realtime LAN Scanner**. Saat ini proyek hanya berisi kerangka Hello World dan belum mengimplementasikan logika pemindaian jaringan.

## Instalasi Rust

Instal Rust menggunakan `rustup`, toolchain resmi untuk memasang dan mengelola Rust:

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

Ikuti instruksi instalasi, lalu muat ulang lingkungan shell jika diperlukan:

```bash
source "$HOME/.cargo/env"
```

Verifikasi instalasi:

```bash
rustc --version
cargo --version
```

## Menambahkan Target Linux Musl

Untuk menghasilkan binary Linux yang portable dan statis, tambahkan target musl berikut:

```bash
rustup target add x86_64-unknown-linux-musl
```

Target ini membantu menghasilkan binary yang dapat berjalan di berbagai distro Linux tanpa memerlukan library dinamis sistem pada saat runtime. Pastikan linker/toolchain musl tersedia di sistem jika proses build memerlukannya.

## Kompilasi

Build biasa dalam mode debug:

```bash
cargo build
```

Build versi rilis portable/statis:

```bash
cargo build --release --target x86_64-unknown-linux-musl
```

Konfigurasi `[profile.release]` pada `Cargo.toml` mengoptimalkan ukuran binary dengan optimasi ukuran, LTO, satu codegen unit, panic abort, dan stripping simbol.

Binary hasil build statis berada di:

```text
target/x86_64-unknown-linux-musl/release/
```

Executable proyeknya adalah `target/x86_64-unknown-linux-musl/release/fwifi`.

## Perintah Make

Makefile menyediakan shortcut berikut:

```bash
make build         # Build debug biasa
make build-static  # Build release untuk target Linux musl
make clean         # Hapus hasil build Cargo
make run           # Jalankan program dalam mode debug
```

## Struktur Proyek

```text
Fwifi/
├── Cargo.toml
├── Makefile
├── README.md
├── AGENT.md
└── src/
    └── main.rs
```

Proyek ini sengaja belum memiliki dependency eksternal maupun logika scanner.
