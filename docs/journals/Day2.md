Today I built a little detection system using an ultrasonic sensor, Arduino UNO, and a breadboard just to test some logic ideas for SmartXBerries. Instead of just printing values in the Serial Monitor, I made a full visual desktop GUI in Processing so I can see OPEN / CLOSED states in real time.

What I did today:

Wired an HC-SR04 ultrasonic sensor to Arduino UNO and wrote code to detect whether an object is within a threshold distance.

Added smoothing using a small sample buffer so readings are less noisy.

Wrote a Processing (Java-based) dashboard that listens to the serial port and displays a big OPEN (green) or CLOSED (red) panel, plus a console log with timestamps.

Also tested a servo on the breadboard just to start thinking about mechanical gating.

Technical notes

Arduino prints only OPEN or CLOSED, and Processing updates the UI by color + text.

Added connection indicator, pulsing visuals, console scroller, and basic error handling in Processing.

Threshold currently set to 10 cm — adjustable based on chute design later.

Servo power will probably need a separate 5V source, because it made the Arduino reset once.

What worked;

GUI looks actually clean and reacts instantly when I move objects near the sensor.

Ultrasonic readings are surprisingly stable for this simple setup.

Console logging the state change with timestamps is super satisfying.

What’s next;

Use this same system to detect when a berry is blocking the chute.

Try integrating servo movement on state change (OPEN → CLOSED).

Probably going to start designing V1 PCB using ESP32 instead of Arduino Uno.

I’m definitely going to need funding soon for proper load cells, a better servo, and PCB manufacturing once this basic detection system is stable.