#!/bin/sh
# Test GNU make's dependency graph without building or loading the oFono plugin.
set -eu

backend=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/src" "$tmp/bin"
cp "$backend/Makefile" "$tmp/Makefile"
printf '#!/bin/sh\nexit 0\n' > "$tmp/bin/pkg-config"
chmod +x "$tmp/bin/pkg-config"
export PATH="$tmp/bin:$PATH"

for src in "$backend"/src/felisbtbattery.c "$backend"/src/*.inc; do
    test -f "$src"
    touch -t 202001010000 "$tmp/src/$(basename "$src")"
done
touch -t 202001020000 "$tmp/felisbtbattery.so"

expect_status() {
    expected=$1
    actual=0
    make -s -q -C "$tmp" felisbtbattery.so || actual=$?
    if [ "$actual" -ne "$expected" ]; then
        printf 'FAIL: expected make -q status %s, got %s\n' "$expected" "$actual" >&2
        exit 1
    fi
}

expect_status 0
for src in "$tmp"/src/felisbtbattery.c "$tmp"/src/*.inc; do
    touch -t 202001030000 "$src"
    expect_status 1
    touch -t 202001010000 "$src"
    expect_status 0
    printf 'PASS: %s triggers rebuild only when newer\n' "$(basename "$src")"
done
make -s -C "$tmp" clean
expect_status 1
printf 'PASS: clean requires rebuild\n'
