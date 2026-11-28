export TARGET := iphone:clang:9.3:4.0
ARCHS := armv7
INSTALL_TARGET_PROCESSES := Thr0wback

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME := Thr0wback

Thr0wback_FILES := main.m AppDelegate.m RootViewController.m
Thr0wback_FRAMEWORKS := UIKit
Thr0wback_CFLAGS := -fno-objc-arc -fno-modules -Wno-error -Wno-deprecated-declarations -Wno-deprecated-module-dot-map
Thr0wback_LDFLAGS := -Wl,-ld_classic
Thr0wback_RESOURCE_DIRS := Resources

include $(THEOS_MAKE_PATH)/application.mk
