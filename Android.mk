#
# Copyright (C) 2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),cmi)

# AOSPA ships Google WebViewGoogle64.apk, whose multiArch declaration is rejected
# by Android 17 on arm64+arm devices. Override with AOSP Chromium system WebView.
include $(CLEAR_VARS)
LOCAL_MODULE := CLOCmiWebView
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_SUFFIX := $(COMMON_ANDROID_PACKAGE_SUFFIX)
LOCAL_MODULE_TAGS := optional
LOCAL_PREBUILT_MODULE_FILE := external/chromium-webview/145.0.7632.218/arm64/webview.apk
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_PRODUCT_MODULE := true
LOCAL_OVERRIDES_PACKAGES := WebViewGoogle64 webview
LOCAL_DEX_PREOPT := false
include $(BUILD_PREBUILT)

include $(call all-makefiles-under,$(LOCAL_PATH))

ifeq ($(BOARD_KERNEL_SEPARATED_DTBO),true)
$(PRODUCT_OUT)/prebuilt_dtbo.img: PRIVATE_CLO_DTBO_DIR := $(PRODUCT_OUT)/obj/kernel/xiaomi/sm8250/arch/arm64/boot/dts/vendor/qcom
$(PRODUCT_OUT)/prebuilt_dtbo.img: PRIVATE_CLO_MKDTIMG := $(HOST_OUT_EXECUTABLES)/mkdtimg$(HOST_EXECUTABLE_SUFFIX)
$(PRODUCT_OUT)/prebuilt_dtbo.img: $(PRODUCT_OUT)/kernel $(HOST_OUT_EXECUTABLES)/mkdtimg$(HOST_EXECUTABLE_SUFFIX)
	$(hide) test -s $(PRIVATE_CLO_DTBO_DIR)/cmi-sm8250-overlay.dtbo
	$(hide) $(PRIVATE_CLO_MKDTIMG) create $@ --page_size=4096 $(PRIVATE_CLO_DTBO_DIR)/cmi-sm8250-overlay.dtbo
endif
endif
