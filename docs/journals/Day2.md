# Day 2 — Sensors kinda working, servo is annoying

spent most of today just trying to get the HX711 to give me consistent readings. it works but wow there's a lot of noise.

## Progress

- Got the HX711 connected to ESP32 pins 16 and 17. used the HX711 library from Arduino and it actually compiled first try (rare)
- Calibration is weird. I used a 100g weight I had lying around and followed a tutorial. the readings jump around ±5g which seems... not great?
- IR sensor test: pointed it at a marble, a coin, and a gooseberry. detects them all but the range is like 2-4cm max. gonna need to position it carefully

## Servo pain

the SG90 servo is so annoying. when I power it from the ESP32's 5V pin it makes the whole board reboot sometimes. I think it's drawing too much current?

added a 100µF capacitor across the servo power lines and that helped a bit. still jitters when moving though. might need to:
- use an external 5V supply
- get a better quality servo
- add more capacitance

## Mechanical design thoughts

I'm thinking:
- vertical tube/chute for berries
- servo gate at bottom (either slide or rotating flap?)
- IR sensor just above gate to detect if berry is there
- load cell platform below where berry drops

the tricky part is making sure berries don't get stuck and only one drops at a time. might need to add vibration or a slight angle?

## Tomorrow's plan

- breadboard the whole circuit with separate 5V supply for servo
- write basic code: detect berry → open gate → close gate
- start sketching mechanical parts in CAD

small wins today but still lots to figure out. this is harder than I thought lol
