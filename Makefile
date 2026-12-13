.PHONY: build build-static clean run

build:
	cargo build

build-static:
	cargo build --release --target x86_64-unknown-linux-musl

clean:
	cargo clean

run:
	cargo run
