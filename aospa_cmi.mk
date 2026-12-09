#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

ifeq (aospa_cmi,$(TARGET_PRODUCT))

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Inherit from the device configuration.
$(call inherit-product, device/xiaomi/cmi/device.mk)

# Inherit common AOSPA configuration.
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

# Prefer device-specific compatible AOSP WebView over Google WebViewGoogle64
# (rejected by Android 17 multiArch ABI check on arm64+arm devices).
PRODUCT_PACKAGES += CLOCmiWebView
PRODUCT_PACKAGES += CLOCmiWebViewProviderOverlay

PRODUCT_NAME := aospa_cmi
PRODUCT_DEVICE := cmi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Mi 10 Pro
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Boot animation resolution.
TARGET_BOOT_ANIMATION_RES := 1080

endif
