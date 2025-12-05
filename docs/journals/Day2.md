today I actually got hands-on instead of just simulating everything. grabbed a breadboard and a spare Arduino Uno I had lying around and started playing around with basic sensor code just to get a feel for how this might work.

Progress

wired up a cheap IR obstacle sensor to an Arduino Uno (since my ESP32 jumper wires are a mess)

opened Arduino IDE and wrote a tiny sketch that prints HIGH when something is close. it worked first try which was kinda hype ngl

tested detecting random objects: gooseberry-sized stuff, a pen cap, a coin, and my finger — pretty consistent within 2–4cm range

Load cell experiment (baby steps)

I don’t have the HX711 breakout yet, so I just watched serial monitor output from a fake analog sensor in Arduino IDE to get used to the logic. basically I just want:

if (berry_detected) {
  openGate();
  closeGate();
}


simple in theory… probably chaos in practice lol

Servo test attempt

plugged a small SG90 servo into the Uno using the Servo library just to see movement. it jitters a bit at certain angles, but at least now I know:

servo works

I can control movement in small angles

timing is gonna matter a lot for “one gooseberry at a time”

What went weird

breadboard wires everywhere. I need better jumper wires fr. also the servo randomly pulled too much power and my Arduino reset once, so I definitely need a separate 5V supply later.

Tomorrow’s plan

try basic code: detect IR sensor → move servo a little → stop

start designing V1 schematic in KiCad

list out exact parts for funding request

feels good to actually touch hardware after so much planning. imma definitely need funding soon once I get all the real modules ordered lol