# M811 changes (notice prepared 2026-12-26 by OpenAI Codex):
# OpenAI Codex - 2026-12-17, 2026-12-20, 2026-12-26
# DeepSeek Flash - 2026-12-18
# AI contributor: OpenAI Codex
# Experimental source kernel and factory board data. Offline validation only.
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a7
TARGET_BOARD_PLATFORM := msm8226
BOARD_USES_QCOM_HARDWARE := true
TARGET_NO_BOOTLOADER := true

# M811 experimental kernel binding. The checkout is linked at
# kernel/cmcc/m811 in the platform tree.
TARGET_KERNEL_SOURCE := kernel/cmcc/m811
TARGET_KERNEL_CONFIG := m811_experimental_defconfig
TARGET_KERNEL_CROSS_COMPILE_PREFIX := $(CURDIR)/prebuilts/gcc/linux-x86/arm/arm-eabi-4.8/bin/arm-eabi-

# Transitional, locally extracted factory QCDT. Regenerate with
# vendor/cmcc/m811/scripts/prepare.py; this is not a source-built device tree.
BOARD_KERNEL_PREBUILT_DT := $(CURDIR)/../m811-build-inputs/qcdt-stock.img

# Android boot header layout verified against the original boot images.
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_SEPARATED_DT := true
BOARD_MKBOOTIMG_ARGS := --kernel_offset 0x00008000 --ramdisk_offset 0x02000000
BOARD_MKBOOTIMG_ARGS += --second_offset 0x00f00000 --tags_offset 0x01e00000

# Factory kernel command line; build/core appends buildvariant=userdebug.
BOARD_KERNEL_CMDLINE := console=ttyHSL0,115200,n8 androidboot.console=ttyHSL0 androidboot.hardware=qcom user_debug=31 msm_rtb.filter=0x37 selinux=0

# Keep the stock ext4 filesystem length below the physical userdata limit.
TARGET_USERIMAGES_USE_EXT4 := true
BOARD_BOOTIMAGE_PARTITION_SIZE := 16777216
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 16777216
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 838860800
BOARD_CACHEIMAGE_PARTITION_SIZE := 134217728
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_PARTITION_SIZE := 2516582400
BOARD_FLASH_BLOCK_SIZE := 131072

# Include platform policy before any device-specific rules.
include device/qcom/sepolicy/sepolicy.mk
BOARD_SEPOLICY_DIRS += device/cmcc/m811/sepolicy

# Avoid automatic e2fsck -y on user-requested shutdown during bring-up.
TARGET_INIT_UMOUNT_AND_FSCK_IS_UNSAFE := true
