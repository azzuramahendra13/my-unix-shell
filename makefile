# ==========================================
# Project Configuration
# ==========================================
MODE ?= debug
CC   := gcc

# Directories
SRC_DIR   := src
INC_DIR   := include
BUILD_DIR := build/$(MODE)

# Output Names
IMP_LIB   := libtstdll.a
TARGET    := $(BUILD_DIR)/App.exe

# ==========================================
# Flags (The "Secret Sauce")
# ==========================================
# -MMD -MP: Auto-generate dependency info
# -I$(INC_DIR): Look in /include for headers
COMMON_FLAGS := -Wall -Wextra -I$(INC_DIR) -MMD -MP

ifeq ($(MODE), release)
    # Release: Fast, Small, No Debug info, NDEBUG macro defined
    CFLAGS  := $(COMMON_FLAGS) -O2 -DNDEBUG
else
    # Debug: Slow, Symbols for GDB, DEBUG macro defined
    CFLAGS  := $(COMMON_FLAGS) -O0 -g -DDEBUG
endif

# ==========================================
# File Discovery
# ==========================================
# Find all .c files in src/ and determine their .o and .d paths in build/
SRCS := $(wildcard $(SRC_DIR)/*.c)
OBJS := $(SRCS:$(SRC_DIR)/%.c=$(BUILD_DIR)/%.o)
DEPS := $(OBJS:.o=.d)

# ==========================================
# Build Rules
# ==========================================

# Default target
all: $(TARGET)

# Link the DLL
$(TARGET): $(OBJS) | $(BUILD_DIR)
	$(CC) -o $@ $^ $(LDFLAGS)

# Compile Source Files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

# Create the build directory if it doesn't exist
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Include the .d files so header changes trigger recompilation
-include $(DEPS)

# Clean up
.PHONY: clean
clean:
	rm -rf build/

# Print status
info:
	@echo "Mode:    $(MODE)"
	@echo "Target:  $(TARGET)"
	@echo "Sources: $(SRCS)"

run:
	$(TARGET)
