ROOTLESS ?= 0
ARCHS = arm64 arm64e
INSTALL_TARGET_PROCESSES = SpringBoard
TARGET = iphone:clang:26.5:15.0
PACKAGE_VERSION = 2.0.6

# Rootless / Rootful settings
ifeq ($(ROOTLESS),1)
	THEOS_PACKAGE_SCHEME = rootless
endif

include $(THEOS)/makefiles/common.mk

FRAMEWORK_NAME = GSCore
GSCore_FILES = $(shell find Sources/GSCore -name '*.swift') $(shell find Sources/GSCoreC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
GSCore_SWIFTFLAGS = -ISources/GSCoreC/include
GSCore_SWIFTFLAGS += -enable-library-evolution -emit-module-interface
GSCore_CFLAGS = -fobjc-arc -ISources/GSCoreC/include
GSCore_INSTALL_PATH = /Library/Frameworks

include $(THEOS_MAKE_PATH)/framework.mk

# Assemble the multi-arch .swiftmodule directory bundle into the framework
# before it's rsynced to $(THEOS)/lib (for dev consumption) and staged into
# the .deb. Theos emits one interface per arch; consumers
# resolve `import GSCore` by looking inside Modules/GSCore.swiftmodule/ for
# the target-triple-named file matching their build arch. Ship the textual
# .swiftinterface, not the .swiftmodule, which only the exact compiler that
# built it can read.
before-GSCore-stage::
	@rm -rf $(THEOS_OBJ_DIR)/GSCore.framework/Modules/GSCore.swiftmodule
	@mkdir -p $(THEOS_OBJ_DIR)/GSCore.framework/Modules/GSCore.swiftmodule
	@cp $(THEOS_OBJ_DIR)/arm64/GSCore.swiftinterface  $(THEOS_OBJ_DIR)/GSCore.framework/Modules/GSCore.swiftmodule/arm64-apple-ios.swiftinterface
	@cp $(THEOS_OBJ_DIR)/arm64e/GSCore.swiftinterface $(THEOS_OBJ_DIR)/GSCore.framework/Modules/GSCore.swiftmodule/arm64e-apple-ios.swiftinterface
