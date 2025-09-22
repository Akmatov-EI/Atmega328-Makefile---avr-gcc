# === Project Settings ===
PROJECT = TEMPLATE_AVR
MCU = atmega328p
F_CPU = 16000000UL

# Compiler flags
CFLAGS = -Wall -Wextra -O2 -fdata-sections -ffunction-sections -mmcu=$(MCU) -DF_CPU=$(F_CPU)
LDFLAGS = -Wl,--gc-sections -mmcu=$(MCU)

# Include paths
INC_FLAGS = -I. -IHAL_driver_inc

# Build directory
OBJ_DIR = build

# Explicitly list all source files (Windows paths with backslash)
OBJ_FILES = \
	$(OBJ_DIR)\main.o \
	$(OBJ_DIR)\Systick.o \
	$(OBJ_DIR)\HAL_driver_src\ADC.o \
	$(OBJ_DIR)\HAL_driver_src\GPIO.o \
	$(OBJ_DIR)\HAL_driver_src\I2c.o \
	$(OBJ_DIR)\HAL_driver_src\MP3_TF16P.o \
	$(OBJ_DIR)\HAL_driver_src\UART.o

# Output files
TARGET = $(OBJ_DIR)\$(PROJECT).hex
ELF_FILE = $(OBJ_DIR)\$(PROJECT).elf

# Avrdude settings for USBasp programmer
AVRDUDE = avrdude
AVRDUDE_PROGRAMMER = usbasp
# Uncomment next line if needed: -P usb
AVRDUDE_FLAGS = -p $(MCU) -c $(AVRDUDE_PROGRAMMER)

# Tools
CC = avr-gcc
OBJCOPY = avr-objcopy
SIZE = avr-size

# === Targets ===
.PHONY: all clean flash program size setup

all: setup $(TARGET)

# Setup: create build directories
setup:
	@echo "[SETUP] Creating directories..."
	@if not exist "$(OBJ_DIR)" mkdir "$(OBJ_DIR)"
	@if not exist "$(OBJ_DIR)\HAL_driver_src" mkdir "$(OBJ_DIR)\HAL_driver_src"
	@echo "[SETUP] Directories ready."

# Compile rules (explicit, no patterns)

$(OBJ_DIR)\main.o: main.c
	@echo "[CC] Compiling $<"
	$(CC) $(INC_FLAGS) $(CFLAGS) -c $< -o $@

$(OBJ_DIR)\Systick.o: Systick.c
	@echo "[CC] Compiling $<"
	$(CC) $(INC_FLAGS) $(CFLAGS) -c $< -o $@

$(OBJ_DIR)\HAL_driver_src\ADC.o: HAL_driver_src\ADC.c
	@echo "[CC] Compiling $<"
	$(CC) $(INC_FLAGS) $(CFLAGS) -c $< -o $@

$(OBJ_DIR)\HAL_driver_src\GPIO.o: HAL_driver_src\GPIO.c
	@echo "[CC] Compiling $<"
	$(CC) $(INC_FLAGS) $(CFLAGS) -c $< -o $@

$(OBJ_DIR)\HAL_driver_src\I2c.o: HAL_driver_src\I2c.c
	@echo "[CC] Compiling $<"
	$(CC) $(INC_FLAGS) $(CFLAGS) -c $< -o $@

$(OBJ_DIR)\HAL_driver_src\MP3_TF16P.o: HAL_driver_src\MP3_TF16P.c
	@echo "[CC] Compiling $<"
	$(CC) $(INC_FLAGS) $(CFLAGS) -c $< -o $@

$(OBJ_DIR)\HAL_driver_src\UART.o: HAL_driver_src\UART.c
	@echo "[CC] Compiling $<"
	$(CC) $(INC_FLAGS) $(CFLAGS) -c $< -o $@

# Link ELF
$(ELF_FILE): $(OBJ_FILES)
	@echo "[LD] Linking $@"
	$(CC) $(LDFLAGS) -o $@ $^
	@echo "[LD] ELF build complete: $@"

# Generate HEX
$(TARGET): $(ELF_FILE)
	@echo "[OBJCOPY] Generating HEX: $@"
	$(OBJCOPY) -O ihex $< $@
	@echo "[OBJCOPY] HEX file ready: $@"
	@echo "[SIZE] Firmware size:"
	$(SIZE) $@

# Flash with USBasp
flash: $(TARGET)
	@echo "[FLASH] Programming MCU via USBasp..."
	$(AVRDUDE) $(AVRDUDE_FLAGS) -U flash:w:$(TARGET)
	@echo "[FLASH] Programming complete."

program: flash

# Show size
size: $(TARGET)
	@echo "[SIZE] Firmware size:"
	$(SIZE) $(TARGET)

# Clean build
clean:
	@echo "[CLEAN] Removing object files and outputs..."
	@if exist "$(OBJ_DIR)\*.o" del /Q "$(OBJ_DIR)\*.o"
	@if exist "$(OBJ_DIR)\HAL_driver_src\*.o" del /Q "$(OBJ_DIR)\HAL_driver_src\*.o"
	@if exist "$(TARGET)" del "$(TARGET)"
	@if exist "$(ELF_FILE)" del "$(ELF_FILE)"
	@echo "[CLEAN] Cleanup finished."