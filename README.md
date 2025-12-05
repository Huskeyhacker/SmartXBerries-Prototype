# SmartXBerries Prototype

An automated spice gooseberry vending machine prototype. Dispenses single berries on demand using weight sensing and servo-controlled dispensing.

## Project Overview

This project combines:
- ESP32 microcontroller
- HX711 load cell amplifier for weight sensing
- IR sensor for berry detection
- Servo motor for dispensing mechanism
- Custom mechanical chute design

## Getting Started

### Hardware Requirements

- **Microcontroller**: ESP32 development board
- **Sensors**:
  - HX711 load cell amplifier + load cell
  - IR obstacle/proximity sensor
- **Actuators**:
  - SG90 servo motor (or better)
  - 100µF capacitor for servo power stabilization
- **Power**: 5V power supply (USB or external)
- **Mechanical**:
  - 3D printed parts (chute, gate, enclosure)
  - Mounting hardware

### Software Requirements

- **PCB Design**: KiCad 7 or newer
- **Firmware Development**:
  - PlatformIO (recommended), or
  - Arduino IDE with ESP32 board support
- **3D Modeling**: Fusion 360, FreeCAD, or similar CAD software

### Quick Start

1. **Clone the repository**
   ```bash
   git clone https://github.com/Huskeyhacker/SmartXBerries-Prototype
   cd SmartXBerries-Prototype
   ```

2. **Install KiCad 7+**
   - Download from [kicad.org](https://www.kicad.org/)
   - Open project files in `/hardware/pcb/`

3. **Install PlatformIO or Arduino IDE**
   - PlatformIO: [platformio.org/install](https://platformio.org/platformio-ide)
   - Arduino IDE: Add ESP32 board support via Board Manager

4. **Test your ESP32**
   - Connect ESP32 via USB
   - Open `/firmware/main.cpp`
   - Upload and verify basic functionality

5. **Explore the project**
   - Check `/docs/journals/` for build progress
   - Review hardware designs in `/hardware/`
   - Read individual README files in each folder

## Project Structure

```
SmartXBerries-Prototype/
├─ hardware/          # Physical design files
│   ├─ pcb/          # KiCad schematics and PCB layouts
│   └─ mechanical/   # 3D models and CAD files
├─ backend/          # Server and API code (future)
├─ docs/             # Documentation
│   └─ journals/     # Daily development logs
├─ firmware/         # ESP32 embedded code
└─ LICENSE.TXT       # MIT License
```

## Current Status

⚠️ **Early prototype stage** — Most components are in active development.

Check the `/docs/journals/` folder for the latest progress updates.

## License

MIT License - See LICENSE.TXT for details.

**Attribution**: All credits reserved to FAITHXDESIGNS, Muhammad U. — See ATTRIBUTION.md for branding requirements.
