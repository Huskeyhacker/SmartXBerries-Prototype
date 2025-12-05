# Firmware

This folder contains the embedded firmware for the ESP32 microcontroller.

## Planned files

- `main.cpp` — Main firmware code
- `config.h` — Configuration and pin definitions
- `sensor.cpp/h` — IR sensor and load cell drivers
- `servo.cpp/h` — Servo control logic
- `display.cpp/h` — OLED/LCD display interface
- `wifi.cpp/h` — WiFi and network connectivity
- `platformio.ini` — PlatformIO project configuration

## Features to implement

- Read weight from HX711 load cell
- Detect berry with IR sensor
- Control servo for dispensing
- Display status on screen
- WiFi connectivity for remote monitoring
- Calibration routines
- Error handling and recovery

## Development setup

- Install PlatformIO or Arduino IDE
- Select ESP32 board
- Upload via USB
