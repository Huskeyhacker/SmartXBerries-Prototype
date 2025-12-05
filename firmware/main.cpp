// Placeholder firmware for SmartXBerries prototype
// TODO: connect servo + sensor + display

// Pin definitions (update these based on actual wiring)
#define HX711_DOUT_PIN  16
#define HX711_SCK_PIN   17
#define IR_SENSOR_PIN   18
#define SERVO_PIN       19
#define LED_PIN         2

void setup() {
  // Initialize serial communication
  Serial.begin(115200);

  // TODO: Initialize HX711 load cell amplifier
  // TODO: Initialize IR sensor
  // TODO: Initialize servo motor
  // TODO: Initialize display (OLED/LCD)
  // TODO: Initialize WiFi (optional)

  pinMode(LED_PIN, OUTPUT);

  Serial.println("SmartXBerries firmware starting...");
}

void loop() {
  // TODO: Read weight from load cell
  // TODO: Check IR sensor for berry detection
  // TODO: Control servo for dispensing
  // TODO: Update display with status
  // TODO: Handle WiFi/network communication

  // Blink LED to show it's running
  digitalWrite(LED_PIN, HIGH);
  delay(500);
  digitalWrite(LED_PIN, LOW);
  delay(500);
}
