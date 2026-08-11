#
# Copyright 2017 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
#
# Only the below variable(s) need to be changed!
#

# -----------------------------------------------------------------------------
# 1. Base Android Configuration 
# -----------------------------------------------------------------------------
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Identifier for common folder
COMMON_SOC := sm84xx

# Define hardware platform
PRODUCT_PLATFORM := taro

# -----------------------------------------------------------------------------
# 2. Device Definitions
# -----------------------------------------------------------------------------
PRODUCT_RELEASE_NAME := Pong
DEVICE_PATH := device/nothing/$(PRODUCT_RELEASE_NAME)
COMMON_PATH := $(DEVICE_PATH)

# -----------------------------------------------------------------------------
# 3. Inherit Device Configuration
# -----------------------------------------------------------------------------
$(call inherit-product, $(DEVICE_PATH)/device.mk)

# -----------------------------------------------------------------------------
# 4. Inherit OrangeFox OF_* Config
# -----------------------------------------------------------------------------
$(call inherit-product, $(DEVICE_PATH)/fox_Pong.mk)

# -----------------------------------------------------------------------------
# 5. Inherit Common TWRP / OrangeFox Configuration
# -----------------------------------------------------------------------------
$(call inherit-product, vendor/twrp/config/common.mk)

# -----------------------------------------------------------------------------
# 6. Device Identifiers
# -----------------------------------------------------------------------------
PRODUCT_DEVICE := $(PRODUCT_RELEASE_NAME)
PRODUCT_NAME := twrp_$(PRODUCT_RELEASE_NAME)
PRODUCT_BRAND := Nothing
PRODUCT_MODEL := A065
PRODUCT_MANUFACTURER := Nothing

