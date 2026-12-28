#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_SOC),s5e8835)
include $(call all-makefiles-under,$(LOCAL_PATH))
endif
