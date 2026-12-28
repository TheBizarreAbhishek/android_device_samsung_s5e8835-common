# VoLTE / IMS Integration on Samsung Exynos 1380 (`s5e8835`)

## Recommended: Official LineageOS 24.0 `generic-ims`
This common tree now integrates **[`LineageOS/android_hardware_lineage_generic-ims`](https://github.com/LineageOS/android_hardware_lineage_generic-ims)** (`lineage-24.0`, used on Exynos sibling `s5e8535`/`a14x` by `devhunter1`), providing:
- `ImsStack` + `Iwlan` + `QualifiedNetworksService` + `CarrierSettings` + `ImsMedia`
- Automatically inherited via `common.mk` once `hardware/lineage/generic-ims` is synced (already added to `lineage.dependencies` and `configs/local_manifest.xml`).

## Fallback: Open-Source `PhhIms`
If testing a non-LineageOS AOSP ROM or comparing stacks:
1. Sync [`phhusson/ims`](https://github.com/phhusson/ims) to `packages/apps/PhhIms`.
2. Build with `WITH_PHH_IMS=true brunch m35x`.
3. Create an APN with **Name:** `IMS`, **APN:** `ims`, **APN type:** `ims`.
4. If calls connect with a silent mic, apply the `MODE_IN_COMMUNICATION` audio-routing fix from [`zombienerd8000/voLTE-exynos`](https://github.com/zombienerd8000/voLTE-exynos).

## Kernel Check
**Bizarre Kernel (`bizarre_defconfig`) already enables all required IPsec/XFRM options:**
- `CONFIG_XFRM=y`, `CONFIG_XFRM_USER=y`, `CONFIG_XFRM_INTERFACE=y`
- `CONFIG_INET_ESP=y`, `CONFIG_INET6_ESP=y`, `CONFIG_NET_KEY=y`
