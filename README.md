# MEDION X10302 vendor files

The selected Mali-T720 GLES, gralloc, HWC and dependencies come from Lenovo K4
Note (k5fpr), Android 8.1. All 40 files come from
[mohancm/android_vendor_lenovo_k5fpr](https://github.com/mohancm/android_vendor_lenovo_k5fpr)
at revision `e499d187cb2a5c15f99c16551b5f8f2bc6ad9c1e`.

The vendor tree contains the full MEDION Android 7.0 stock `/vendor` baseline
from `X1030X_20170427_V2.5` plus 40 selected Lenovo graphics files. The single
`device/medion/x1030x/proprietary-files.txt` manifest records every active path
and SHA-1 pin, including the Lenovo graphics entries that override matching
stock paths. The Lineage extractor preserves an existing blob when its hash
matches the manifest, so extracting the stock baseline does not replace the
working Lenovo GPU stack. Source and revision for those 40 files are recorded
above; the manifest is the only file-hash source of truth.

From the Android root:

```sh
python3 vendor/medion/x1030x/verify-blobs.py
bash device/medion/x1030x/extract-files.sh /path/to/stock-debugfs-root
bash device/medion/x1030x/setup-makefiles.sh
```

Use read-only `debugfs` to extract `/vendor` from the local stock `system.ext4`
to create the source directory passed to `extract-files.sh`. To refresh donor
graphics from a different local source, make sure the pinned donor blobs are
already present in `proprietary/vendor`; matching SHA-1 files are preserved by
extract-utils.

The 2027-01-01 RAM-boot audit matched every selected GPU file on the running tablet
to the recorded hashes, including both Mali libraries, both gralloc HALs, both HWC HALs,
`libion_mtk`, `libm4u`, `libged`, and GUI/UI extensions. AOSP `libion`, graphics
HIDL adapters and the device tree's source-built shims are additional build
components; they are not imported proprietary GPU blobs.

The source kernel needs Lenovo display/CMDQ ioctl compatibility. With the
80-byte session-info response, CMDQ DTS query conversion, VSYNC result copyback,
and packed 1456-byte SET_INPUT_BUFFER translator, SurfaceFlinger advances frames
and the owner sees the blue LineageOS boot animation. GPU reports Mali-T720,
GLES 3.1 `v1.r12p1`. Full Android setup and other hardware remain bring-up gates.
