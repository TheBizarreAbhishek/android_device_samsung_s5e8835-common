# VoLTE / IMS Integration on Samsung Exynos 1380 (`s5e8835`)

This common tree ships **open-source IMS scaffolding** (`android.hardware.telephony.ims.xml`, `persist.dbg.volte_avail_ovr=1`, `persist.sys.phh.ims.floss=true`, and `privapp-permissions-phh-ims.xml`).

## Kernel Check
**Bizarre Kernel (`bizarre_defconfig`) already enables all required IPsec/XFRM options:**
- `CONFIG_XFRM=y`, `CONFIG_XFRM_USER=y`, `CONFIG_XFRM_INTERFACE=y`
- `CONFIG_INET_ESP=y`, `CONFIG_INET6_ESP=y`, `CONFIG_NET_KEY=y`

## Enabling `PhhIms` in Your Build
1. Add [`phhusson/ims`](https://github.com/phhusson/ims) to your local manifest at `packages/apps/PhhIms` (or install `floss-ims.apk` post-boot).
2. Build with:
   ```sh
   WITH_PHH_IMS=true brunch m35x
   ```
3. After booting, create an APN with **Name:** `IMS`, **APN:** `ims`, **APN type:** `ims`.

## Fixing Exynos Silent Microphone on VoLTE Calls
If calls connect but the other party cannot hear you, Samsung's audio HAL forces `MODE_IN_CALL` instead of routing mic audio through `AudioFlinger`. Integrate the helper from [`zombienerd8000/voLTE-exynos`](https://github.com/zombienerd8000/voLTE-exynos) (`AudioModeHelper` forcing `MODE_IN_COMMUNICATION` during active VoLTE calls).
