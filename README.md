# MEDION X10302 vendor files

The selected Mali-T720 GLES, gralloc, HWC and dependencies come from Lenovo K4
Note (k5fpr), Android 8.1. All 40 files come from
[mohancm/android_vendor_lenovo_k5fpr](https://github.com/mohancm/android_vendor_lenovo_k5fpr)
at revision `e499d187cb2a5c15f99c16551b5f8f2bc6ad9c1e`.

The device tree owns `proprietary-files.txt` (standard SHA-1 pins),
`extract-files.sh` and `setup-makefiles.sh`. The latter generates this vendor
repo's makefiles using LineageOS 15.1 `extract_utils`. Files live at
`proprietary/vendor/...`; there is one selected set and no build-time profile.
`blob-provenance.json` retains donor revision and per-file SHA-256 hashes.
Historical MEDION inputs are recorded separately in
`proprietary-files-stock-reference.txt` and Git history, never selected by the build.

From the Android root:

```sh
python3 vendor/medion/x1030x/verify-blobs.py
bash device/medion/x1030x/extract-files.sh /path/to/donor-checkout
bash device/medion/x1030x/setup-makefiles.sh
```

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
