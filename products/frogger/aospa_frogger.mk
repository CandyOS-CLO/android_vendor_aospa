#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

ifeq (aospa_frogger,$(TARGET_PRODUCT))

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Inherit from the device configuration.
$(call inherit-product, device/nothing/frogger/device.mk)

# Inherit from the AOSPA configuration.
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

PRODUCT_BRAND := Nothing
PRODUCT_DEVICE := frogger
PRODUCT_MANUFACTURER := Nothing
PRODUCT_MODEL := A069
PRODUCT_NAME := aospa_frogger
PRODUCT_SYSTEM_DEVICE := Frogger
PRODUCT_SYSTEM_NAME := Frogger

# Bootanimation resolution
TARGET_BOOT_ANIMATION_RES := 1080

# Build identity of the stock release this device tree is based on (C5.0-261023-2145).
# ro.build.fingerprint stays unset: init derives it, including the region name.
STOCK_BUILD_ID := CQ2A.260522.002-CP2A.260605.016
STOCK_BUILD_NUMBER := 2610232145

BUILD_FINGERPRINT := $(PRODUCT_BRAND)/Frogger/Frogger:17/$(STOCK_BUILD_ID)/$(STOCK_BUILD_NUMBER):$(TARGET_BUILD_VARIANT)/release-keys
BUILD_SYSTEM_FINGERPRINT := $(BUILD_FINGERPRINT)

PRODUCT_BUILD_PROP_OVERRIDES += \
    AospaDevice=frogger \
    BuildDesc="qssi_64-$(TARGET_BUILD_VARIANT) 17 $(STOCK_BUILD_ID) $(STOCK_BUILD_NUMBER) release-keys" \
    BuildFlavor=qssi_64-$(TARGET_BUILD_VARIANT) \
    BuildId=$(STOCK_BUILD_ID) \
    BuildNumber=$(STOCK_BUILD_NUMBER) \
    DeviceName=Frogger \
    DeviceProduct=Frogger \
    SystemDevice=Frogger \
    SystemName=Frogger

PRODUCT_GMS_CLIENTID_BASE := android-nothing

PRODUCT_ENFORCE_PACKAGES_EXIST := true

endif
