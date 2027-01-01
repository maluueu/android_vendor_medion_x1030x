# MEDION X10302 vendor files

The selected Mali-T720 GLES, gralloc, HWC and dependencies come from Lenovo K4
Note (k5fpr), Android 8.1. All 40 files come from
[mohancm/android_vendor_lenovo_k5fpr](https://github.com/mohancm/android_vendor_lenovo_k5fpr)
at revision `e499d187cb2a5c15f99c16551b5f8f2bc6ad9c1e`.

The active build keeps those 40 Lenovo files at `proprietary/vendor/...`.
`blob-provenance.json` retains donor revision and per-file SHA-256 hashes.

The full MEDION Android 7.0 stock `/vendor` baseline from
`X1030X_20170427_V2.5` is also imported at `proprietary/stock/vendor/...` using
658 SHA-1-pinned entries in `device/medion/x1030x/proprietary-files-stock.txt`.
That archive is not referenced by the generated `x1030x-vendor.mk`; the active
Lenovo GPU stack is unchanged. The separate namespace preserves the complete
stock source while we select Wi-Fi, radio, lights and other device files.

From the Android root:

```sh
python3 vendor/medion/x1030x/verify-blobs.py
python3 vendor/medion/x1030x/verify-stock-blobs.py
bash device/medion/x1030x/extract-files.sh /path/to/donor-checkout
bash device/medion/x1030x/setup-makefiles.sh
```

To recreate the stock archive, use read-only `debugfs` to extract `/vendor`
from the local stock `system.ext4`, then run
`device/medion/x1030x/extract-stock-files.sh /path/to/debugfs/root`. Its output
stays outside the active build list.

The 2027-01-01 RAM-boot audit matched every selected file on the running tablet
to the recorded hashes, including both Mali libraries, both gralloc HALs, both HWC HALs,
`libion_mtk`, `libm4u`, `libged`, and GUI/UI extensions. AOSP `libion`, graphics
HIDL adapters and the device tree's source-built shims are additional build
components; they are not imported proprietary GPU blobs.

The source kernel needs Lenovo display/CMDQ ioctl compatibility. With the
80-byte session-info response, CMDQ DTS query conversion, VSYNC result copyback,
and packed 1456-byte SET_INPUT_BUFFER translator, SurfaceFlinger advances frames
and the owner sees the blue LineageOS boot animation. GPU reports Mali-T720,
GLES 3.1 `v1.r12p1`. Full Android setup and other hardware remain bring-up gates.
