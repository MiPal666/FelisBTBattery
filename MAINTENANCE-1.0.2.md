# Maintenance 1.0.2 – verification record

Baseline: v1.0.1, commit e2f6f0ed47754ec4befb48c29c5873f8895dcc58.
Target: Sailfish OS 5.2.0.22, ofono 1.29+git13.1-1.19.1.jolla,
BlueZ 5.87+git3-1.17.1.jolla, OHM A2DP Fix 0.3.1-1.
Reference oFono source: sailfishos/ofono tag 1.29+git13.1,
commit 043388ac8dce112d33a81d84a0863f3340fb5f62.
Installed RPM-specific patches have not been independently compared.

## Audit disposition after device testing

| ID | Status and remaining verification |
|---|---|
| BTB-01 | Fixed dependency graph. Six checks passed on Kočička. SDK built successfully; old RPM contains 0.2.0 despite 0.2.1 source, new RPM and running plugin report 0.2.2. |
| BTB-02/03/04 | Pending calls owned by context/provider and cancelled on destruction, shutdown and BlueZ loss. Four isolated C checks passed on Kočička, including an earlier ASan/UBSan run. Normal disconnect/reconnect, oFono shutdown/restart and BlueZ restart passed on device. Pending-call race scenarios remain isolated tests only. |
| BTB-05 | Existing HFP behavior intentionally unchanged. Stock +BIEV checks private ddr_active; the plugin does not. No private ABI access introduced. Apple accessory reporting and calls passed; BIEV battery reports not exercised (counter zero). |
| BTB-06 | Canonical address, path, signature and Device1 validation; reject ambiguous matches. Five real in-memory libdbus checks passed on Kočička. Single-adapter design retained; no full multi-adapter support. |
| BTB-07 | Installed D-Bus policy matches reference; root and defaultuser diagnostic access confirmed. No additional authorization introduced; negative test as nobody returned AccessDenied. |
| BTB-08 | Explicit stack protection, FORTIFY, full RELRO, non-executable stack flags. Actual ARM64 ELF: GNU_STACK RW, GNU_RELRO, BIND_NOW, stack protector symbols verified. FORTIFY compile flag present; no independent fortified-call symbol evidence. Existing HFP readiness polling unchanged. |
| BTB-09 | Preserve oFono then BlueZ restart order (historical battery handshake requirement). Skip Bluetooth restart when oFono is inactive or its restart fails; show failures. All six scriptlet fixture checks passed independently on Kočička; upgrade, downgrade, reinstall and removal reported successful. Skipping unchanged-plugin upgrades deferred. |
| BTB-10 | One global GUI connection operation, reject stale path/state and obsolete completion. Qt build and normal GUI connection/disconnection and repeated taps passed. Async model refresh deferred. |
| BTB-11 | Plain text for external strings; operation errors survive automatic refresh. Qt build and normal GUI tests passed; explicit error-injection and markup cases not exercised. |
| BTB-12 | Nine planned functional groups passed by device operator. RPM upgrade, downgrade, reinstall, removal and integrity verified; functionality during downgrade not separately tested. Pairing, other hardware/protocols and deliberately timed in-flight races not independently verified. |

## Offline tests (no running Bluetooth or oFono required)

From the repository root:

```sh
sh backend/tests/test-make-dependencies.sh
sh backend/tests/test-pending-lifecycle.sh
sh backend/tests/test-device-identity.sh
sh backend/tests/test-rpm-scriptlets.sh
CC='gcc -fsanitize=address,undefined -fno-omit-frame-pointer' sh backend/tests/test-pending-lifecycle.sh
```

The device-identity test needs pkg-config, GLib and libdbus development
headers. Lifecycle tests use extracted production functions and stand-ins;
passing them does not establish integration correctness.

## Release gate

- Build 1.0.2-1 with the Sailfish SDK. Plugin diagnostics and RPM virtual
  Provides should report internal backend version 0.2.2.
- Verify ARM64 ELF, dependencies, RPM metadata and scriptlets.
- Verify availability and SHA-256 of the original 1.0.1-1 release RPM:
  12d4c647fd3997d9241d28fe98c67163c53a8945aa9f1cc879f91bae5fd2bfe7.
- Before any service restart or installation, ensure no call is in progress
  and a tested rollback path is available.
- On device: GUI/cover, battery reporting, HFP/BIEV and Apple XAPL/IPHONEACCEV
  as supported by available hardware; connection, disconnection, repeated
  taps, reconnect and pairing; BlueZ/oFono restart and diagnostics; incoming
  and outgoing calls; A2DP with OHM fix; installation, upgrade, removal and
  rollback. Record unavailable hardware cases as unverified, not passed.
- Do not merge or publish until the device regression results are reviewed.

No stock ofonod replacement, global D-Bus policy change or Sailjail weakening.

## Device verification – 2026-12-14

Tested source commit: `544d757d257a8e6ab375d8dbdcfc9b0cbf792150` (subsequent documentation changes do not alter executable sources). SDK target SailfishOS-5.1.0.11-aarch64; target device Sailfish OS 5.2.0.22. Operator: Michal. Package 1.0.2-1, internal plugin 0.2.2. Original rollback RPM SHA-256 verified on host and phone. No additional runtime services; new ELF loader requirements are provided by installed glibc. Package unsigned, locally built. RPM verification after final installation produced no differences.

| Test | Result |
|---|---|
| 01 GUI-independent plugin | PASS; GUI process absent, plugin diagnostics available |
| 02 Disconnect | PASS; ContextCount 1 to 0 |
| 03 Reconnect without GUI | PASS; ContextCount 1, ProbeCount 2, BatteryReportCount 4 |
| 04 GUI operation and repeated taps | PASS, operator confirmed |
| 05 A2DP and OHM fix | PASS, operator confirmed |
| 06 Incoming/outgoing calls and audio transition | PASS, operator confirmed |
| 07 BlueZ restart | PASS; driver/provider registration 2/2, resolution 7/7, no handler registration failures, GUI confirmed on repeat |
| 08 oFono restart | PASS; both services active, new context and battery report without extra BlueZ restart |
| 09 Removal and reinstall | PASS, operator confirmed |

Offline checks: 21/21 on Kočička, previous lifecycle ASan/UBSan 4/4. The final warning-level journal only retained 16:49:18–16:51:07, not the requested two hours. BlueZ reported A2DP busy/fallback busy, AVRCP uinput creation failure for MAJOR IV, and a missing matching connection. These originate in BlueZ service.c, policy.c, avctp.c and adapter.c; no causal link to the plugin established. No plugin-specific warning in this limited excerpt. No functional regression reported. BIEV battery reports, pairing of a new device, broader hardware compatibility, exact in-flight cancellation races on device and functional rollback during the downgrade remain unverified. No claim of exhaustive security verification.
