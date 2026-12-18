#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

ifeq (aospa_asteroids,$(TARGET_PRODUCT))

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Inherit from the device configuration.
$(call inherit-product, device/nothing/asteroids/device.mk)

# Inherit from the AOSPA configuration.
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

PRODUCT_BRAND := Nothing
PRODUCT_DEVICE := asteroids
PRODUCT_MANUFACTURER := Nothing
PRODUCT_MODEL := A059
PRODUCT_NAME := aospa_asteroids
PRODUCT_SYSTEM_DEVICE := Asteroids
PRODUCT_SYSTEM_NAME := Asteroids

# Bootanimation resolution
TARGET_BOOT_ANIMATION_RES := 1080

# Build identity of the stock release this device tree is based on (C5.0-261209-1815).
# ro.build.fingerprint stays unset: init derives it, including the region and Pro name.
STOCK_BUILD_ID := CQ2A.260522.002-CP2A.260605.016
STOCK_BUILD_NUMBER := 2612091815

BUILD_FINGERPRINT := $(PRODUCT_BRAND)/Asteroids/Asteroids:17/$(STOCK_BUILD_ID)/$(STOCK_BUILD_NUMBER):$(TARGET_BUILD_VARIANT)/release-keys
BUILD_SYSTEM_FINGERPRINT := $(BUILD_FINGERPRINT)

PRODUCT_BUILD_PROP_OVERRIDES += \
    AospaDevice=asteroids \
    BuildDesc="qssi_64-$(TARGET_BUILD_VARIANT) 17 $(STOCK_BUILD_ID) $(STOCK_BUILD_NUMBER) release-keys" \
    BuildFlavor=qssi_64-$(TARGET_BUILD_VARIANT) \
    BuildId=$(STOCK_BUILD_ID) \
    BuildNumber=$(STOCK_BUILD_NUMBER) \
    DeviceName=Asteroids \
    DeviceProduct=Asteroids \
    SystemDevice=Asteroids \
    SystemName=Asteroids

PRODUCT_GMS_CLIENTID_BASE := android-nothing

PRODUCT_ENFORCE_PACKAGES_EXIST := true

endif
