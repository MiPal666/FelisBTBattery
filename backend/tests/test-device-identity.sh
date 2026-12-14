#!/bin/sh
# Real libdbus messages in memory; no bus connection or system services.
set -eu
backend=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
pkg-config --exists glib-2.0 dbus-1 || { echo "Missing development headers: glib-2.0 dbus-1" >&2; exit 77; }
cat > "$tmp/test.c" <<'C'
#include <glib.h>
#include <dbus/dbus.h>
#include <string.h>
#define PLUGIN_NAME "test"
#define ofono_warn(...) ((void)0)
C
awk '/^static char \*device_suffix_from_remote\(/ { on=1 } /^static void provider_register\(/ { on=0 } on' "$backend/src/felisbtbattery.part2.inc" >> "$tmp/test.c"
cat >> "$tmp/test.c" <<'C'
static void append_object(DBusMessageIter *objects, const char *path, const char *iface)
{
    DBusMessageIter object, interfaces, entry, props;
    g_assert_true(dbus_message_iter_open_container(objects, DBUS_TYPE_DICT_ENTRY, NULL, &object));
    g_assert_true(dbus_message_iter_append_basic(&object, DBUS_TYPE_OBJECT_PATH, &path));
    g_assert_true(dbus_message_iter_open_container(&object, DBUS_TYPE_ARRAY, "{sa{sv}}", &interfaces));
    g_assert_true(dbus_message_iter_open_container(&interfaces, DBUS_TYPE_DICT_ENTRY, NULL, &entry));
    g_assert_true(dbus_message_iter_append_basic(&entry, DBUS_TYPE_STRING, &iface));
    g_assert_true(dbus_message_iter_open_container(&entry, DBUS_TYPE_ARRAY, "{sv}", &props));
    g_assert_true(dbus_message_iter_close_container(&entry, &props));
    g_assert_true(dbus_message_iter_close_container(&interfaces, &entry));
    g_assert_true(dbus_message_iter_close_container(&object, &interfaces));
    g_assert_true(dbus_message_iter_close_container(objects, &object));
}
static void check(const char *remote, const char *expected, const char *path1,
                  const char *iface1, const char *path2, const char *iface2)
{
    DBusMessage *m = dbus_message_new(DBUS_MESSAGE_TYPE_METHOD_RETURN);
    DBusMessageIter root, objects;
    char *device = NULL, *adapter = NULL;
    g_assert_nonnull(m);
    dbus_message_iter_init_append(m, &root);
    g_assert_true(dbus_message_iter_open_container(&root, DBUS_TYPE_ARRAY, "{oa{sa{sv}}}", &objects));
    if (path1) append_object(&objects, path1, iface1);
    if (path2) append_object(&objects, path2, iface2);
    g_assert_true(dbus_message_iter_close_container(&root, &objects));
    g_assert_cmpint(find_device_in_managed_objects(m, remote, &device, &adapter), ==, expected != NULL);
    g_assert_cmpstr(device, ==, expected);
    if (expected) {
        char *parent = g_path_get_dirname(expected);
        g_assert_cmpstr(adapter, ==, parent);
        g_free(parent);
    } else g_assert_null(adapter);
    g_free(device); g_free(adapter); dbus_message_unref(m);
}
int main(void)
{
    const char *mac = "aa:BB:01:02:03:04";
    const char *p0 = "/org/bluez/hci0/dev_AA_BB_01_02_03_04";
    const char *p1 = "/org/bluez/hci1/dev_AA_BB_01_02_03_04";
    const char *dev = "org.bluez.Device1";
    check(mac, p0, p0, dev, NULL, NULL);
    g_print("PASS: canonical address and single adapter\n");
    check("AA:BB:01:02:03:GG", NULL, p0, dev, NULL, NULL);
    check("AA:BB:01:02:03:04:05", NULL, p0, dev, NULL, NULL);
    check(NULL, NULL, p0, dev, NULL, NULL);
    g_print("PASS: malformed addresses rejected\n");
    check(mac, NULL, "/org/bluez/hci0/service001/dev_AA_BB_01_02_03_04", dev, NULL, NULL);
    check(mac, NULL, p0, "org.bluez.Battery1", NULL, NULL);
    g_print("PASS: non-Device1 objects and nested paths rejected\n");
    check(mac, NULL, p0, dev, p1, dev);
    check(mac, p1, p0, "org.bluez.Battery1", p1, dev);
    g_print("PASS: ambiguous devices rejected, unrelated objects ignored\n");
    DBusMessage *m = dbus_message_new(DBUS_MESSAGE_TYPE_METHOD_RETURN);
    char *device = NULL, *adapter = NULL;
    g_assert_false(find_device_in_managed_objects(m, mac, &device, &adapter));
    dbus_message_unref(m);
    g_print("PASS: invalid reply signature rejected\n");
    return 0;
}
C
${CC:-cc} -std=gnu99 -Wall -Wextra -Werror $(pkg-config --cflags glib-2.0 dbus-1) -o "$tmp/test" "$tmp/test.c" $(pkg-config --libs glib-2.0 dbus-1)
"$tmp/test"
