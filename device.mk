# M811 changes (notice prepared 2026-12-26 by OpenAI Codex):
# OpenAI Codex - 2026-12-17, 2026-12-20, 2026-12-26, 2026-12-27
# DeepSeek Flash - 2026-12-21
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

# Android 7.1 starts UsbService only when a supported USB role is declared.
# Use the existing accessory gadget. Do not advertise unverified USB host mode.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:system/etc/permissions/android.hardware.usb.accessory.xml

# OpenAI Codex. Use Android's software codecs until hardware decode is validated.
PRODUCT_COPY_FILES += \
    device/cmcc/m811/media_codecs.xml:system/etc/media_codecs.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_audio.xml:system/etc/media_codecs_google_audio.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_video.xml:system/etc/media_codecs_google_video.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_tv.xml:system/etc/media_codecs_google_tv.xml

# CAF msm8974 family sources provide the msm8226 hardware modules.
PRODUCT_PACKAGES += \
    gralloc.msm8226 \
    hwcomposer.msm8226 \
    memtrack.msm8226

$(call inherit-product, vendor/cmcc/m811/m811-vendor.mk)
