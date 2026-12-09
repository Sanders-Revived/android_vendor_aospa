#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

ifeq (aospa_sanders,$(TARGET_PRODUCT))

# Qualcomm common is evaluated while resolving the product, before BoardConfig.
TARGET_BOARD_PLATFORM := msm8953
TARGET_KERNEL_VERSION := 4.9

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Inherit from sanders device configuration.
$(call inherit-product, device/motorola/sanders/device.mk)

# Inherit from common AOSPA configuration.
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

PRODUCT_BRAND := motorola
PRODUCT_DEVICE := sanders
PRODUCT_MANUFACTURER := motorola
PRODUCT_MODEL := Moto G (5S) Plus
PRODUCT_NAME := aospa_sanders

PRODUCT_GMS_CLIENTID_BASE := android-motorola

# Boot animation resolution.
TARGET_BOOT_ANIMATION_RES := 1080

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildFingerprint="motorola/sanders/sanders:8.1.0/OPSS28.65-36-11-4/b6557:user/release-keys" \
    BuildDesc="sanders-user 8.1.0 OPSS28.65-36-11-4 b6557 release-keys" \
    DeviceName=sanders

endif
