THEOS_DEVICE_IP = 127.0.0.1
THEOS_DEVICE_PORT = 22
TARGET = iphone:15.0:9.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = WeChatiPadLogin
WeChatiPadLogin_FILES = Tweak.xm
WeChatiPadLogin_FRAMEWORKS = UIKit
WeChatiPadLogin_PRIVATE_FRAMEWORKS =

include $(THEOS)/makefiles/tweak.mk

# Include Settings.bundle in package
WeChatiPadLogin_STAGING = $(TWEAK_NAME).staging
WeChatiPadLogin_INSTALL_PATH = /Library/Application Support/WeChatiPadLogin
