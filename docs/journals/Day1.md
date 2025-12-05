# Day 1 — Starting the gooseberry vending machine thing

okay so I finally decided to actually start building this. been thinking about it for weeks but today I sat down and ordered some parts.

## What I did today

- Looked at a bunch of load cell modules on AliExpress. went with the HX711 breakout board because everyone seems to use it and there's tons of Arduino libraries
- Bought some cheap IR obstacle sensor modules. honestly not sure if they'll be sensitive enough for tiny berries but we'll see
- Started sketching out ideas for the dispenser mechanism. thinking maybe a tube with a servo-controlled gate at the bottom? gravity feed seems simplest

## Problems already lol

- I have no idea how to calibrate a load cell. like I get the concept but the actual code looks intimidating
- The servo I have (SG90) is super cheap and kinda jittery. might need a better one or at least add a capacitor
- Still figuring out how to make sure only ONE berry drops at a time. that's gonna be the hard part

## Tomorrow

- Try connecting the HX711 to my ESP32 and see if I can get ANY reading
- Test the IR sensor with different objects to see how reliable it is
- Maybe start designing a simple chute in Fusion 360?

honestly feeling a bit overwhelmed but also excited. let's see if this actually works.
