TARGET := iphone:clang:latest:15.0
ARCHS = arm64

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = RobuxVisual

RobuxVisual_FILES = Tweak.xm
RobuxVisual_CFLAGS = -fobjc-arc
RobuxVisual_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
