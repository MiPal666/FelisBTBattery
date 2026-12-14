#!/bin/sh
# Execute the actual RPM scriptlets against a fake systemctl. No services touched.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
spec="$root/rpm/harbour-felisbtbattery.spec"
awk '/^%post$/ {on=1; next} /^%/ {on=0} on' "$spec" > "$tmp/post"
awk '/^%postun$/ {on=1; next} /^%/ {on=0} on' "$spec" > "$tmp/postun"
mkdir "$tmp/bin"
cat > "$tmp/bin/systemctl" <<'SH'
#!/bin/sh
echo "$*" >> "$CALLS"
case "$*" in
    "try-restart ofono.service") exit "$OFONO_RC";;
    "is-active --quiet ofono.service") exit "$ACTIVE_RC";;
    "try-restart bluetooth.service") exit "$BLUEZ_RC";;
    *) exit 99;;
esac
SH
chmod +x "$tmp/bin/systemctl"
export PATH="$tmp/bin:$PATH" CALLS="$tmp/calls"
run() {
    export OFONO_RC="$3" ACTIVE_RC="$4" BLUEZ_RC="$5"
    : > "$CALLS"
    sh "$tmp/$1" "$2" 2>"$tmp/errors"
}
both='try-restart ofono.service
is-active --quiet ofono.service
try-restart bluetooth.service'
run post 2 0 0 0
test "$(cat "$CALLS")" = "$both"
test ! -s "$tmp/errors"
echo 'PASS: active oFono upgrade preserves restart order'
run post 1 0 3 0
test "$(cat "$CALLS")" = 'try-restart ofono.service
is-active --quiet ofono.service'
echo 'PASS: inactive oFono skips Bluetooth restart'
run post 2 1 0 0
test "$(cat "$CALLS")" = 'try-restart ofono.service'
grep -q 'oFono restart failed' "$tmp/errors"
echo 'PASS: failed oFono restart reported; Bluetooth untouched'
run post 2 0 0 1
test "$(cat "$CALLS")" = "$both"
grep -q 'Bluetooth restart failed' "$tmp/errors"
echo 'PASS: failed Bluetooth restart reported'
run postun 1 0 0 0
test ! -s "$CALLS"
echo 'PASS: upgrade removal does not restart services again'
run postun 0 0 0 0
test "$(cat "$CALLS")" = "$both"
echo 'PASS: final removal preserves restart order'
