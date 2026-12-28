# Samsung Exynos 1380 (`s5e8835`) Common LineageOS Device Tree

Common LineageOS 24.0 (Android 17) device tree for **Samsung Exynos 1380 (`s5e8835`)** devices (Galaxy M35 5G, A54 5G, A35 5G, F54 5G, M54 5G, Tab S9 FE).

> **Status:** Initial bringup scaffold generated from live **SM-M356B (`M356BXXSAEZK3`)** hardware and aligned with `OpenCoreMicha/android_device_samsung_s5e8835-common`. Proprietary blobs and full SELinux policy are intentionally left to extract/complete during bringup.

## Key Features
- **Universal `s5e8835` base:** `erd8835`, `armv8-2a-dotprod`, `cortex-a76`, boot header v4, recovery header v2, dynamic `group_basic` partitions.
- **Bizarre Kernel ready:** Defaults `TARGET_KERNEL_SOURCE := kernel/samsung/s5e8835` & `TARGET_KERNEL_CONFIG ?= bizarre_defconfig` (with `XFRM`/`ESP`/`INET6_ESP` already enabled).
- **VoLTE / IMS Scaffolding:** Open-source [`phhusson/ims`](https://github.com/phhusson/ims) permissions, `android.hardware.telephony.ims.xml`, debug overrides, and Exynos silent-mic guide ([`configs/ims/README.md`](configs/ims/README.md)).
