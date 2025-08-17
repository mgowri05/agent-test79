TOPDIR := $(shell git rev-parse --show-toplevel)
TOOLCHAIN_DIR := $(TOPDIR)/toolchain

## APP_NAME is mandatory
APP_NAME := agent-test79
VERSION_PREFIX := 0.0.1
VERSION := $(VERSION_PREFIX)-$(shell git -C $(TOPDIR) rev-parse --short HEAD)$(shell git -C $(TOPDIR) diff --quiet || echo '-dirty')

# Set the directory where the Dockerfile is located
# DOCKER_DIR defaults to $(TOPDIR)
DOCKER_DIR := $(TOPDIR)


# include this for all other applications or if the default behaviour
include $(TOOLCHAIN_DIR)/make/build.mk

## Use 'make help' to see the available targets.
### Only works if either dataproduct.mk or build.mk is included.
