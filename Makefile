SHELL := /usr/bin/env bash

BUILD_TYPE ?= Debug
BUILD_DIR ?= build/$(BUILD_TYPE)
SOURCE_DIRS := apps libs
CPP_FILES := $(shell find $(SOURCE_DIRS) -type f \( -name "*.cpp" -o -name "*.h" -o -name "*.hpp" \))
CPP_SOURCES := $(shell find $(SOURCE_DIRS) -type f -name "*.cpp")
JOBS ?= $(shell nproc)
CONAN := python3 -m conans.conan
CONANFILE ?= external/conanfile.txt
TOOLCHAIN_FILE := $(BUILD_DIR)/conan_toolchain.cmake
INSTALL_DIR ?= $(CURDIR)/bin
INSTALL_SHARE_DIR := $(INSTALL_DIR)/share/quasardb
INSTALL_DOCS_DIR := $(INSTALL_SHARE_DIR)/docs

.PHONY: help all setup deps configure build test format check-format check ci clean install

help:
	@echo "Targets:"
	@echo "  make setup         # Install system dependencies (Ubuntu/Debian)"
	@echo "  make deps          # Install project dependencies (Conan)"
	@echo "  make configure     # Configuring CMake"
	@echo "  make build         # Build project"
	@echo "  make test          # Run CTest"
	@echo "  make format        # Apply clang-format"
	@echo "  make check-format  # Validate C++ formatting"
	@echo "  make check         # Validate formatting and configure CMake"
	@echo "  make ci            # check + test"
	@echo "  make install       # Install binaries and docs"
	@echo "Variables: BUILD_TYPE=Debug/Release (default Debug)"
	@echo "          INSTALL_DIR=path (default ./bin)"

all: check test

setup:
	bash scripts/setup.sh

deps:
	$(CONAN) profile detect --force
	$(CONAN) install $(CONANFILE) -of $(BUILD_DIR) -s build_type=$(BUILD_TYPE) --build=missing

configure: deps
	cmake -S . -B $(BUILD_DIR) -G Ninja \
    	-DCMAKE_TOOLCHAIN_FILE=$(TOOLCHAIN_FILE) \
    	-DCMAKE_BUILD_TYPE=$(BUILD_TYPE) \
    	-DCMAKE_INSTALL_PREFIX=$(INSTALL_DIR) \
    	-DCMAKE_EXPORT_COMPILE_COMMANDS=ON

build: configure
	cmake --build $(BUILD_DIR) -j $(JOBS)

install: build
	cmake --install $(BUILD_DIR)

test: build
	ctest --test-dir $(BUILD_DIR) -j $(JOBS) --output-on-failure

format:
	@if [ -n "$(CPP_FILES)" ]; then clang-format -i $(CPP_FILES); fi

check-format:
	@if [ -n "$(CPP_FILES)" ]; then clang-format --dry-run --Werror $(CPP_FILES); fi

check: check-format configure
	@#if [ -n "$(CPP_SOURCES)" ]; then clang-tidy -p $(BUILD_DIR) $(CPP_SOURCES); fi

ci: check test

clean:
	rm -rf build
