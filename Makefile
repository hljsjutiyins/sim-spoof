TARGET := iphone:clang:latest:15.0
ARCHS = arm64
include $(THEOS)/makefiles/common.mk
TWEAK_NAME = SIMSpoof
SIMSpoof_FILES = Tweak.x
SIMSpoof_CFLAGS = -fobjc-arc
SIMSpoof_FRAMEWORKS = CoreTelephony Foundation
include $(THEOS_MAKE_PATH)/tweak.mk
