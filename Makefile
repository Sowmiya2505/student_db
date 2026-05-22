# Compiler
CC = gcc

# Directories
SRC_DIR = src
APP_DIR = apps
INC_DIR = include
BUILD_DIR = build
BIN_DIR = bin

# Flags
DEBUG_FLAGS = -g -Wall
RELEASE_FLAGS = -O2 -Wall

# Default mode
CFLAGS = $(DEBUG_FLAGS)

# Source files
SRC_FILES = $(wildcard $(SRC_DIR)/*.c)

# Object files
SRC_OBJS = $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRC_FILES))

# Executables
TARGETS = \
$(BIN_DIR)/add_student \
$(BIN_DIR)/search_student \
$(BIN_DIR)/display_student

# Default target
all: $(TARGETS)

# Add executable
$(BIN_DIR)/add_student: $(BUILD_DIR)/add_main.o $(SRC_OBJS)
	$(CC) $(CFLAGS) $^ -o $@

# Search executable
$(BIN_DIR)/search_student: $(BUILD_DIR)/search_main.o $(SRC_OBJS)
	$(CC) $(CFLAGS) $^ -o $@

# Display executable
$(BIN_DIR)/display_student: $(BUILD_DIR)/display_main.o $(SRC_OBJS)
	$(CC) $(CFLAGS) $^ -o $@

# Compile src files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) $(CFLAGS) -I$(INC_DIR) -MMD -c $< -o $@

# Compile app files
$(BUILD_DIR)/%.o: $(APP_DIR)/%.c
	$(CC) $(CFLAGS) -I$(INC_DIR) -MMD -c $< -o $@

# Debug mode
debug:
	make CFLAGS="$(DEBUG_FLAGS)"

# Release mode
release:
	make CFLAGS="$(RELEASE_FLAGS)"

# Run target
run:
	./bin/display_student

# Clean
clean:
	rm -f $(BUILD_DIR)/*.o
	rm -f $(BUILD_DIR)/*.d
	rm -f $(BIN_DIR)/*

# Dependency files
-include $(BUILD_DIR)/*.d
