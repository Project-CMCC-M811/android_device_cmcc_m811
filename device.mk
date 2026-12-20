# AI contributor: OpenAI Codex
# Native portrait panel on the LT7423 V1 sample.
TARGET_SCREEN_WIDTH := 720
TARGET_SCREEN_HEIGHT := 1280
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xhdpi
PRODUCT_PROPERTY_OVERRIDES += ro.sf.lcd_density=320

# Early mounts for the M811 experimental boot image.
PRODUCT_COPY_FILES += \
    device/cmcc/m811/rootdir/init.qcom.rc:root/init.qcom.rc \
    device/cmcc/m811/rootdir/fstab.qcom:root/fstab.qcom
