#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

COMMON_PATH := device/samsung/s5e8835-common

# Architecture (Exynos 1380: 4x Cortex-A78 + 4x Cortex-A55)
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-2a-dotprod
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := cortex-a76

# Bootloader / Platform
TARGET_BOARD_PLATFORM := erd8835
TARGET_BOOTLOADER_BOARD_NAME := s5e8835
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true
TARGET_SOC := s5e8835
TARGET_USES_64_BIT_BINDER := true

# Kernel (GKI 5.15 — compatible with Bizarre Kernel s5e8835 source)
BOARD_KERNEL_IMAGE_NAME := Image
TARGET_KERNEL_SOURCE := kernel/samsung/s5e8835
TARGET_KERNEL_CONFIG ?= bizarre_defconfig
TARGET_KERNEL_ADDITIONAL_FLAGS += \
    TARGET_SOC=$(TARGET_SOC) \
    PLATFORM_VERSION=13 \
    ANDROID_MAJOR_VERSION=t

# Boot Image Headers (matches stock SM-M356B M356BXXSAEZK3 layout)
BOARD_BOOT_HEADER_VERSION := 4
BOARD_INIT_BOOT_HEADER_VERSION := 4
BOARD_KERNEL_BASE := 0x10000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_CMDLINE := loop.max_part=7
BOARD_BOOTCONFIG := buildtime_bootconfig=enable
BOARD_RAMDISK_USE_LZ4 := true
BOARD_DTB_CFG := $(COMMON_PATH)/configs/kernel/dtb.cfg
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_KERNEL_SEPARATED_DTBO := true
BOARD_MKBOOTIMG_ARGS := \
    --header_version $(BOARD_BOOT_HEADER_VERSION) \
    --kernel_offset 0x00008000 \
    --ramdisk_offset 0x00000000 \
    --tags_offset 0x00000000 \
    --dtb_offset 0x01f00000

# Recovery (Header v2 on Samsung s5e8835)
BOARD_INCLUDE_RECOVERY_DTBO := true
BOARD_RECOVERY_PIXEL_FORMAT := RGBX_8888
BOARD_RECOVERY_MKBOOTIMG_ARGS := \
    --header_version 2 \
    --kernel_offset 0x00008000 \
    --ramdisk_offset 0x00000000 \
    --tags_offset 0x00000000 \
    --dtb_offset 0x00000000 \
    --cmdline "bootconfig buildtime_bootconfig=enable loop.max_part=7"
TARGET_RECOVERY_FSTAB := $(COMMON_PATH)/rootdir/etc/fstab.s5e8835

# Dynamic Partitions
BOARD_SUPER_PARTITION_GROUPS := group_basic
BOARD_GROUP_BASIC_PARTITION_LIST := system system_ext product vendor vendor_dlkm system_dlkm odm

# Partition Sizes (common fixed images across s5e8835 phones)
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE := 16777216
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 33554432
BOARD_DTBOIMG_PARTITION_SIZE := 8388608
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 100663296
BOARD_CACHEIMAGE_PARTITION_SIZE := 367001600
BOARD_FLASH_BLOCK_SIZE := 262144 # (BOARD_KERNEL_PAGESIZE * 64)
BOARD_USES_METADATA_PARTITION := true
BOARD_ROOT_EXTRA_FOLDERS := efs cpefs metadata

# Filesystems
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_ODMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
TARGET_COPY_OUT_SYSTEM_EXT := system_ext
TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
TARGET_COPY_OUT_SYSTEM_DLKM := system_dlkm
TARGET_COPY_OUT_ODM := odm
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# AVB (disabled/verification-off for custom ROM boot)
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS := --flags 3
BOARD_AVB_RECOVERY_ALGORITHM := NONE
BOARD_AVB_RECOVERY_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := 0
BOARD_AVB_RECOVERY_ROLLBACK_INDEX_LOCATION := 1

# Properties
TARGET_SYSTEM_PROP += $(COMMON_PATH)/system.prop
TARGET_VENDOR_PROP += $(COMMON_PATH)/vendor.prop
TARGET_PRODUCT_PROP += $(COMMON_PATH)/product.prop

# VINTF
DEVICE_MANIFEST_FILE += $(COMMON_PATH)/manifest.xml

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += $(COMMON_PATH)/sepolicy/vendor
include device/samsung_slsi/sepolicy/BoardConfig.mk

# Samsung SLSI-Linaro Graphics / Media config (optional include when synced)
-include hardware/samsung_slsi-linaro/config/BoardConfig8835.mk

# GMS reserved size (if building with GApps)
-include vendor/lineage/config/BoardConfigReservedSize.mk

# Common vendor blobs (optional until extracted)
-include vendor/samsung/s5e8835-common/BoardConfigVendor.mk
