ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:18.0
INSTALL_TARGET_PROCESSES = SpringBoard mediaserverd

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = VcamLite
VcamLite_FILES = VcamLite.m
VcamLite_CFLAGS = -fobjc-arc -std=c11 -Wno-deprecated-declarations -Wno-unused-function
VcamLite_FRAMEWORKS = Foundation UIKit AVFoundation CoreVideo CoreMedia VideoToolbox PhotosUI QuartzCore
VcamLite_LDFLAGS = -Wl,-undefined,dynamic_lookup

include $(THEOS_MAKE_PATH)/tweak.mk
