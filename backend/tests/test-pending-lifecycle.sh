#!/bin/sh
# Exercise the real lifecycle functions with deterministic stand-ins for oFono,
# GLib and libdbus. No system bus, Bluetooth devices or service restarts.
set -eu
backend=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cat > "$tmp/test.c" <<'C'
#include <assert.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#define FALSE 0
#define TRUE 1
#define PLUGIN_NAME "test"
#define PROVIDER_ROOT "/test"
typedef struct { int value; } DBusMessage;
typedef struct { int cancelled, unrefs, stolen; DBusMessage reply; } DBusPendingCall;
typedef int DBusConnection;
typedef struct GSList { void *data; struct GSList *next; } GSList;
struct battery_ctx {
    int refs, exposed;
    void *em;
    char *remote, *device_path, *adapter_path, *battery_path, *source;
    DBusPendingCall *resolve_pending;
};
static GSList *contexts;
static DBusPendingCall *provider_pending;
static char *provider_adapter;
static enum { PROVIDER_NONE, PROVIDER_PENDING, PROVIDER_REGISTERED } provider_state;
static int bluez_up, stock_hfp_ready, stock_hfp_check_id, tap_driver_registered;
static int bluez_watch_id, tap_driver, removed, unregisters;
static DBusConnection *bus_conn;
static struct { int bluez_disconnect_count, driver_unregister_count; char *last_remote, *last_device_path, *last_source; } diagnostics;
static void dbus_pending_call_cancel(DBusPendingCall *p) { assert(!p->cancelled && !p->unrefs); p->cancelled++; }
static void dbus_pending_call_unref(DBusPendingCall *p) { assert(!p->unrefs); p->unrefs++; }
static DBusMessage *dbus_pending_call_steal_reply(DBusPendingCall *p) { assert(!p->cancelled && !p->unrefs && !p->stolen); p->stolen++; return &p->reply; }
static void g_atomic_int_inc(int *v) { ++*v; }
static int g_atomic_int_dec_and_test(int *v) { assert(*v > 0); return --*v == 0; }
#define g_free free
static GSList *g_slist_remove(GSList *head, void *data) {
    GSList **p = &head;
    while (*p && (*p)->data != data) p = &(*p)->next;
    assert(*p);
    GSList *node = *p; *p = node->next; free(node); return head;
}
static void emit_interfaces_removed(struct battery_ctx *ctx) { assert(!ctx->resolve_pending); removed++; }
static void g_source_remove(int id) { assert(id); }
static void ofono_handsfree_card_driver_unregister(int *driver) { assert(driver == &tap_driver); }
static void ofono_info(const char *s) { (void)s; }
static void g_dbus_remove_watch(DBusConnection *c, int id) { assert(c && id); }
static void unregister_provider(void) { assert(!provider_pending); unregisters++; }
static void dbus_connection_unregister_object_path(DBusConnection *c, const char *path) { assert(c && path); }
C
awk '/^static struct battery_ctx \*ctx_ref\(/ { on=1 } /^static void send_final\(/ { on=0 } on' "$backend/src/felisbtbattery.part1.inc" >> "$tmp/test.c"
cat >> "$tmp/test.c" <<'C'
/* One reference per installed handler; destroy notify releases it. */
static void ofono_emulator_remove_handler(void *em, const char *prefix) {
    (void)prefix; ctx_unref(em);
}
C
awk '/^static void bluez_disconnect_cb\(/ { on=1 } /^static void unregister_provider\(/ { on=0 } /^static void felisbtbattery_exit\(/ { on=1 } /^OFONO_PLUGIN_DEFINE\(/ { on=0 } on' "$backend/src/felisbtbattery.part4.inc" >> "$tmp/test.c"
cat >> "$tmp/test.c" <<'C'
static struct battery_ctx *new_context(DBusPendingCall *p) {
    struct battery_ctx *ctx = calloc(1, sizeof(*ctx));
    GSList *node = malloc(sizeof(*node));
    assert(ctx && node);
    ctx->refs = 3; ctx->em = ctx; ctx->resolve_pending = p;
    ctx->device_path = strdup("device"); ctx->adapter_path = strdup("adapter");
    ctx->battery_path = strdup("battery"); ctx->exposed = 1;
    node->data = ctx; node->next = contexts; contexts = node;
    return ctx;
}
int main(void) {
    DBusPendingCall old = {0}, current = {0}, resolve = {0}, reg = {0};
    DBusPendingCall *slot = &old;
    cancel_pending(&slot); cancel_pending(&slot);
    assert(!slot && old.cancelled == 1 && old.unrefs == 1);
    slot = &current;
    assert(!finish_pending(&slot, &old) && slot == &current && !current.unrefs);
    assert(finish_pending(&slot, &current) == &current.reply);
    assert(!slot && current.stolen == 1 && current.unrefs == 1);
    puts("PASS: cancellation, stale reply and completion ownership");

    struct battery_ctx *ctx = new_context(&resolve);
    ctx_unref(ctx); ctx_unref(ctx);
    assert(contexts && !resolve.cancelled);
    ctx_unref(ctx);
    assert(!contexts && resolve.cancelled == 1 && resolve.unrefs == 1 && removed == 1);
    puts("PASS: last handler destroys context and cancels lookup");

    resolve = (DBusPendingCall){0};
    ctx = new_context(&resolve); provider_pending = &reg;
    provider_state = PROVIDER_PENDING; provider_adapter = strdup("adapter");
    bluez_up = stock_hfp_ready = tap_driver_registered = stock_hfp_check_id = 1;
    bluez_disconnect_cb(NULL, NULL);
    assert(!provider_pending && !provider_adapter && provider_state == PROVIDER_NONE);
    assert(!bluez_up && !stock_hfp_ready && !tap_driver_registered && !stock_hfp_check_id);
    assert(!ctx->resolve_pending && !ctx->exposed && !ctx->device_path && !ctx->adapter_path && !ctx->battery_path);
    assert(resolve.cancelled == 1 && reg.cancelled == 1 && resolve.unrefs == 1 && reg.unrefs == 1);
    puts("PASS: BlueZ loss cancels requests and invalidates cached paths");

    DBusPendingCall resolve2 = {0}, reg2 = {0};
    new_context(&resolve2); provider_pending = &reg2;
    provider_state = PROVIDER_PENDING; provider_adapter = strdup("adapter");
    DBusConnection bus = 1; bus_conn = &bus; bluez_watch_id = 1;
    felisbtbattery_exit();
    assert(!contexts && !provider_pending && !bus_conn && !bluez_watch_id && !provider_adapter);
    assert(resolve2.cancelled == 1 && reg2.cancelled == 1 && resolve2.unrefs == 1 && reg2.unrefs == 1);
    assert(unregisters == 1 && removed == 2);
    puts("PASS: exit drains two contexts with pending calls");
    return 0;
}
C
${CC:-cc} -std=gnu99 -Wall -Wextra -Werror -o "$tmp/test" "$tmp/test.c"
# Bound the regression test itself in case teardown stops making progress.
timeout 10 "$tmp/test"
