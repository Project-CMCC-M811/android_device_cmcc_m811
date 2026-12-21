# AI contributor: OpenAI Codex
# Native portrait panel on the LT7423 V1 sample.
TARGET_SCREEN_WIDTH := 720
TARGET_SCREEN_HEIGHT := 1280
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xhdpi
PRODUCT_PROPERTY_OVERRIDES += ro.sf.lcd_density=320
# Use the factory HWC composition path. GPU-only composition of this A305
# framebuffer produces row-shifted output; MDP composition renders correctly.
PRODUCT_PROPERTY_OVERRIDES += \
    debug.sf.fb_always_on=1 \
    debug.sf.hw=1 \
    debug.egl.hw=1 \
    debug.composition.type=c2d \
    persist.hwc.mdpcomp.enable=true \
    debug.mdpcomp.logs=0

# Early mounts for the M811 experimental boot image.
PRODUCT_COPY_FILES += \
    device/cmcc/m811/rootdir/init.qcom.rc:root/init.qcom.rc \
    device/cmcc/m811/rootdir/ueventd.qcom.rc:root/ueventd.qcom.rc \
    device/cmcc/m811/rootdir/fstab.qcom:root/fstab.qcom

# CAF msm8974 family sources provide the msm8226 hardware modules.
PRODUCT_PACKAGES += \
    gralloc.msm8226 \
    hwcomposer.msm8226 \
    memtrack.msm8226

# The CAF lights HAL applies Android brightness to lcd-backlight. Without it
# the kernel never learns the bootloader-enabled backlight state, so screen-off
# cannot turn the PWM backlight off.
PRODUCT_PACKAGES += lights.msm8226

# Private, verified LT7423 libraries and A305B firmware. Never commit the binaries.
PRODUCT_COPY_FILES += \
    $(CURDIR)/../m811-build-inputs/graphics/vendor/lib/egl/libEGL_adreno.so:system/vendor/lib/egl/libEGL_adreno.so \
    $(CURDIR)/../m811-build-inputs/graphics/vendor/lib/egl/libGLESv1_CM_adreno.so:system/vendor/lib/egl/libGLESv1_CM_adreno.so \
    $(CURDIR)/../m811-build-inputs/graphics/vendor/lib/egl/libGLESv2_adreno.so:system/vendor/lib/egl/libGLESv2_adreno.so \
    $(CURDIR)/../m811-build-inputs/graphics/vendor/lib/egl/eglsubAndroid.so:system/vendor/lib/egl/eglsubAndroid.so \
    $(CURDIR)/../m811-build-inputs/graphics/vendor/lib/egl/libq3dtools_adreno.so:system/vendor/lib/egl/libq3dtools_adreno.so \
    $(CURDIR)/../m811-build-inputs/graphics/vendor/lib/libadreno_utils.so:system/vendor/lib/libadreno_utils.so \
    $(CURDIR)/../m811-build-inputs/graphics/vendor/lib/libgsl.so:system/vendor/lib/libgsl.so \
    $(CURDIR)/../m811-build-inputs/graphics/vendor/lib/libsc-a3xx.so:system/vendor/lib/libsc-a3xx.so \
    $(CURDIR)/../m811-build-inputs/graphics/vendor/lib/libllvm-a3xx.so:system/vendor/lib/libllvm-a3xx.so \
    $(CURDIR)/../m811-build-inputs/graphics/lib/libstlport.so:system/lib/libstlport.so \
    $(CURDIR)/../m811-build-inputs/graphics/etc/firmware/a330_pfp.fw:system/etc/firmware/a330_pfp.fw \
    $(CURDIR)/../m811-build-inputs/graphics/etc/firmware/a330_pm4.fw:system/etc/firmware/a330_pm4.fw
