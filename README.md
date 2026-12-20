# Infinix Hot 12 Pro (X668C) GPU Boost

A simple systemless Magisk module that enables the vendor GPU boost profile on **Infinix Hot 12 Pro (`X668C`)** (compatible with both Stock XOS and GSI ROMs).

## How it works

This module sets the vendor GPU performance flag on boot via `system.prop`:

```ini
ro.vendor.gpu.boost=1
```

This allows the Mali-G57 GPU (Unisoc T616) to sustain higher clock frequencies under load for smoother frame rates in games and UI rendering.

## Requirements

* **Device:** Infinix Hot 12 Pro (`X668C` / Unisoc T616) — **do not flash on other revisions**
* **ROM:** Stock XOS or Android 12+ GSI
* **Root:** Magisk **26.4+** (tested and working on Magisk 28.1)

## Installation

1. Download the latest `infinix-x668c-gpu-boost-v1.0.zip` from the Releases page.
2. Open the **Magisk** app -> go to **Modules** -> tap **Install from storage**.
3. Select the downloaded `.zip` archive.
4. **Reboot** your device.

## Verification

To verify that the property is active after rebooting, run the following command in Termux or ADB shell:

```sh
getprop ro.vendor.gpu.boost
```

Expected output:
```text
1
```

## License

Distributed under the [MIT License](LICENSE). See `LICENSE` for more information.
