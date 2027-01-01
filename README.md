# MEDION X10302 vendor baseline

This initial vendor import contains the complete `/vendor` filesystem from the signed MEDION X10302 Android 7.0 factory package, firmware `X1030X_20170427_V2.5`. The checked-in files were extracted read-only from the locally decoded `system.ext4`; `proprietary-files.txt` records a SHA-256 for each regular file and the exact target for each symlink.

The stock graphics set is the traced gralloc, HWC, Mali GLES, and recursive vendor-side ELF dependency closure. The first commit preserves the full stock vendor partition so the next commit can show the pruning decision explicitly.
