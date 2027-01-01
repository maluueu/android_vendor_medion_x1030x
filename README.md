# MEDION X10302 vendor files

The working Android 8.1 graphics profile is `lenovo-k5fpr-o81`: Lenovo K4 Note
(k5fpr) Mali-T720 GLES, gralloc, HWC and their vendor dependency closure.
All 40 selected files, covering ARM and ARM64, come from
[mohancm/android_vendor_lenovo_k5fpr](https://github.com/mohancm/android_vendor_lenovo_k5fpr)
at commit `e499d187cb2a5c15f99c16551b5f8f2bc6ad9c1e`.
Every file is pinned by SHA-256 and source revision in `proprietary-files.txt`.

Run `python3 verify-blobs.py` before packaging. To reproduce the import, check
out that exact donor revision, then run:

```sh
bash import-files.sh lenovo-k5fpr-o81 /path/to/android_vendor_lenovo_k5fpr
```

The manifest format is `profile|source-relative-path|sha256|source-revision`.
The product makefile selects only the Lenovo profile and rejects other values.
The MEDION Android 7 files and their firmware labels remain archived as reference
inputs; they are not copied into the active GPU stack. Some donor binaries are
byte-identical to MEDION files, but the selected import source for all 40 is the
same pinned Lenovo checkout.

The 2027-01-01 RAM-boot audit matched every selected file on the running tablet
to this manifest, including both Mali libraries, both gralloc HALs, both HWC HALs,
`libion_mtk`, `libm4u`, `libged`, and GUI/UI extensions. AOSP `libion`, graphics
HIDL adapters and the device tree's source-built shims are additional build
components; they are not imported proprietary GPU blobs.

The source kernel needs Lenovo display/CMDQ ioctl compatibility. With the
80-byte session-info response, CMDQ DTS query conversion, VSYNC result copyback,
and packed 1456-byte SET_INPUT_BUFFER translator, SurfaceFlinger advances frames
and the owner sees the blue LineageOS boot animation. GPU reports Mali-T720,
GLES 3.1 `v1.r12p1`. Full Android setup and other hardware remain bring-up gates.
