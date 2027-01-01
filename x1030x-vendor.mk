# MEDION X10302 vendor files.
X1030X_VENDOR_PATH := vendor/medion/x1030x
X1030X_GRAPHICS_STACK ?= lenovo-k5fpr-o81

ifeq ($(X1030X_GRAPHICS_STACK),lenovo-k5fpr-o81)
X1030X_GRAPHICS_FILES := \
    vendor/lib/egl/libGLES_mali.so \
    vendor/lib/hw/gralloc.mt6753.so \
    vendor/lib/hw/hwcomposer.mt6753.so \
    vendor/lib/libbwc.so \
    vendor/lib/libdpframework.so \
    vendor/lib/libged.so \
    vendor/lib/libgpu_aux.so \
    vendor/lib/libgralloc_extra.so \
    vendor/lib/libgui_ext.so \
    vendor/lib/libion_mtk.so \
    vendor/lib/libm4u.so \
    vendor/lib/libmp4enc_sa.ca7.so \
    vendor/lib/libmtk_drvb.so \
    vendor/lib/libperfservicenative.so \
    vendor/lib/libpq_prot.so \
    vendor/lib/libpqservice.so \
    vendor/lib/libui_ext.so \
    vendor/lib/libvc1dec_sa.ca7.so \
    vendor/lib/libvcodec_oal.so \
    vendor/lib/libvcodec_utility.so \
    vendor/lib/libvcodecdrv.so \
    vendor/lib/libvp8dec_sa.ca7.so \
    vendor/lib64/egl/libGLES_mali.so \
    vendor/lib64/hw/gralloc.mt6753.so \
    vendor/lib64/hw/hwcomposer.mt6753.so \
    vendor/lib64/libbwc.so \
    vendor/lib64/libdpframework.so \
    vendor/lib64/libged.so \
    vendor/lib64/libgpu_aux.so \
    vendor/lib64/libgralloc_extra.so \
    vendor/lib64/libgui_ext.so \
    vendor/lib64/libion_mtk.so \
    vendor/lib64/libm4u.so \
    vendor/lib64/libmtk_drvb.so \
    vendor/lib64/libperfservicenative.so \
    vendor/lib64/libpq_prot.so \
    vendor/lib64/libpqservice.so \
    vendor/lib64/libui_ext.so \
    vendor/lib64/libvcodec_utility.so \
    vendor/lib64/libvcodecdrv.so
X1030X_GRAPHICS_SOURCE := proprietary/lenovo-k5fpr
else
X1030X_GRAPHICS_FILES := \
    vendor/lib/egl/libGLES_mali.so \
    vendor/lib/hw/gralloc.mt6753.so \
    vendor/lib/hw/hwcomposer.mt6735.so \
    vendor/lib/libaed.so \
    vendor/lib/libbwc.so \
    vendor/lib/libdpframework.so \
    vendor/lib/libged.so \
    vendor/lib/libgralloc_extra.so \
    vendor/lib/libgui_ext.so \
    vendor/lib/libion_mtk.so \
    vendor/lib/libm4u.so \
    vendor/lib/libmp4enc_sa.ca7.so \
    vendor/lib/libmrdump.so \
    vendor/lib/libmtk_drvb.so \
    vendor/lib/libperfservicenative.so \
    vendor/lib/libpq_prot.so \
    vendor/lib/libpqservice.so \
    vendor/lib/librrc.so \
    vendor/lib/libui_ext.so \
    vendor/lib/libvc1dec_sa.ca7.so \
    vendor/lib/libvcodec_oal.so \
    vendor/lib/libvcodec_utility.so \
    vendor/lib/libvcodecdrv.so \
    vendor/lib/libvp8dec_sa.ca7.so \
    vendor/lib64/egl/libGLES_mali.so \
    vendor/lib64/hw/gralloc.mt6753.so \
    vendor/lib64/hw/hwcomposer.mt6735.so \
    vendor/lib64/libbwc.so \
    vendor/lib64/libdpframework.so \
    vendor/lib64/libged.so \
    vendor/lib64/libgralloc_extra.so \
    vendor/lib64/libgui_ext.so \
    vendor/lib64/libion_mtk.so \
    vendor/lib64/libm4u.so \
    vendor/lib64/libmrdump.so \
    vendor/lib64/libmtk_drvb.so \
    vendor/lib64/libperfservicenative.so \
    vendor/lib64/libpq_prot.so \
    vendor/lib64/libpqservice.so \
    vendor/lib64/librrc.so \
    vendor/lib64/libui_ext.so \
    vendor/lib64/libvcodec_utility.so \
    vendor/lib64/libvcodecdrv.so
X1030X_GRAPHICS_SOURCE := proprietary
endif

PRODUCT_COPY_FILES += \
    $(foreach file,$(X1030X_GRAPHICS_FILES),$(X1030X_VENDOR_PATH)/$(X1030X_GRAPHICS_SOURCE)/$(file):$(TARGET_COPY_OUT_VENDOR)/$(patsubst vendor/%,%,$(file)))
