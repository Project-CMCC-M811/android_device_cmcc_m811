# AI contributor: OpenAI Codex
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/cmcc/m811/device.mk)
$(call inherit-product, vendor/cm/config/common_full_phone.mk)

PRODUCT_NAME := lineage_m811
PRODUCT_DEVICE := m811
PRODUCT_MODEL := M811
PRODUCT_BRAND := CMCC
PRODUCT_MANUFACTURER := CMDC
