export THEOS ?= $(HOME)/theos
THEOS_PACKAGE_SCHEME = rootless
TARGET = iphone:clang:16.5:15.0
ARCHS = arm64

include $(THEOS)/makefiles/common.mk

LIBRARY_NAME = FBiOSVersion
FBiOSVersion_FILES = Tweak.m fishhook.c
FBiOSVersion_FRAMEWORKS = UIKit Foundation
FBiOSVersion_CFLAGS = -fobjc-arc
FBiOSVersion_INSTALL_PATH = /Library/MobileSubstrate/DynamicLibraries

include $(THEOS_MAKE_PATH)/library.mk

internal-stage::
	$(ECHO_NOTHING)cp FBiOSVersion.plist "$(THEOS_STAGING_DIR)/Library/MobileSubstrate/DynamicLibraries/"$(ECHO_END)
