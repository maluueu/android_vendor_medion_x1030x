# MEDION X10302 vendor files

The default Android 8.1 graphics candidate is the hash-pinned Lenovo K4fpr Oreo stack. Set `X1030X_GRAPHICS_STACK := stock` to compare against the X10302 Android 7.0 graphics files from `X1030X_20170427_V2.5`.

The third commit adds an optional Android 8.1 graphics stack from the Lenovo K4fpr Oreo vendor tree, pinned to commit `e499d187cb2a5c15f99c16551b5f8f2bc6ad9c1e`. Its Mali GLES, gralloc, HWC, and recursive vendor-side ELF dependency closure is selected by default through `X1030X_GRAPHICS_STACK := lenovo-k5fpr-o81` in the vendor product makefile. The source manifest records and verifies every SHA-256.

`extract-files.sh` verifies the stock manifest against the MEDION system image. `import-files.sh lenovo-k5fpr-o81 /path/to/android_vendor_lenovo_k5fpr` verifies the donor stack against its pinned hashes.
