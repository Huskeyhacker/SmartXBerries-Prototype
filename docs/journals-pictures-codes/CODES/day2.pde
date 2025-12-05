import processing.serial.*;

Serial myPort;
String status = "INITIALIZING";
String comPort = "";
float pulse = 0.0;
float glow = 0.0;
boolean connected = false;
ArrayList<String> consoleLog = new ArrayList<String>();
PFont titleFont, statusFont, consoleFont;
int lastUpdate = 0;
int connectionAttempts = 0;

void setup() {
  size(1000, 800);
  surface.setTitle("SmartXBerries - Ultrasonic Monitoring System v3.0");
  
  titleFont = createFont("Verdana", 36, true);
  statusFont = createFont("Arial", 72, true);
  consoleFont = createFont("Monospaced", 16);
  
  consoleLog.add("Application started at " + hour() + ":" + minute() + ":" + second());
  consoleLog.add("Scanning for serial devices...");
  
  thread("scanSerialPorts");
}

void draw() {
  pulse += 0.05;
  glow = sin(pulse) * 50 + 100;
  
  drawBackground();
  drawHeader();
  drawStatusPanel();
  drawConsole();
  drawConnectionIndicator();
}

void drawBackground() {
  background(25, 30, 40);
  
  noStroke();
  for (int i = 0; i < 20; i++) {
    float alpha = 30 + sin(pulse + i * 0.5) * 20;
    fill(100, 150, 255, alpha);
    float x = width/2 + cos(pulse * 0.3 + i) * 400;
    float y = height/2 + sin(pulse * 0.2 + i) * 300;
    ellipse(x, y, 300, 300);
  }
}

void drawHeader() {
  fill(255);
  textFont(titleFont);
  textAlign(CENTER, TOP);
  text("SmartXBerries :D", width/2, 30);
  
  textSize(20);
  fill(200, 230, 255);
  text("Ultrasonic Distance Monitor - Professional Edition", width/2, 85);
  
  stroke(100, 150, 255, 150);
  strokeWeight(2);
  line(50, 120, width - 50, 120);
}

void drawStatusPanel() {
  int panelX = width/2 - 300;
  int panelY = 150;
  int panelWidth = 600;
  int panelHeight = 300;
  
  fill(40, 45, 60, 220);
  stroke(100, 150, 255, 100);
  strokeWeight(3);
  rect(panelX, panelY, panelWidth, panelHeight, 20);
  
  fill(255);
  textFont(statusFont);
  textAlign(CENTER, CENTER);
  
  if (status.equals("OPEN")) {
    fill(100, 255, 150, glow);
    text("OPEN", width/2, panelY + panelHeight/2 - 30);
    fill(200, 255, 220);
    textSize(28);
    text("Path is Clear", width/2, panelY + panelHeight/2 + 50);
  } 
  else if (status.equals("CLOSED")) {
    fill(255, 100, 100, glow);
    text("CLOSED", width/2, panelY + panelHeight/2 - 30);
    fill(255, 200, 200);
    textSize(28);
    text("Obstacle Detected", width/2, panelY + panelHeight/2 + 50);
  }
  else {
    fill(255, 255, 150, glow);
    text(status, width/2, panelY + panelHeight/2 - 30);
    fill(255, 255, 200);
    textSize(28);
    text("Waiting for sensor data...", width/2, panelY + panelHeight/2 + 50);
  }
  
  drawLockIcon();
}

void drawLockIcon() {
  int iconX = width/2;
  int iconY = 150 + 50;
  int iconSize = 80;
  
  stroke(255, 200);
  strokeWeight(3);
  noFill();
  
  if (status.equals("OPEN")) {
    rect(iconX - iconSize/2, iconY, iconSize, iconSize, 10);
    line(iconX - iconSize/2, iconY + 20, iconX - iconSize/2 + 20, iconY);
    line(iconX + iconSize/2, iconY + 20, iconX + iconSize/2 - 20, iconY);
  } 
  else if (status.equals("CLOSED")) {
    fill(255, 50, 50, 100);
    rect(iconX - iconSize/2, iconY, iconSize, iconSize, 10);
    ellipse(iconX, iconY + 15, 30, 30);
    line(iconX, iconY + 30, iconX, iconY + 50);
  }
}

void drawConsole() {
  int consoleY = 500;
  int consoleHeight = 250;
  
  fill(20, 25, 35, 230);
  stroke(80, 100, 150);
  strokeWeight(2);
  rect(50, consoleY, width - 100, consoleHeight, 10);
  
  fill(100, 200, 255);
  textFont(titleFont);
  textSize(24);
  textAlign(LEFT, TOP);
  text("SYSTEM CONSOLE", 70, consoleY + 20);
  
  fill(200, 230, 255);
  textFont(consoleFont);
  textAlign(LEFT, TOP);
  
  int startY = consoleY + 60;
  int maxLines = 8;
  int startIndex = max(0, consoleLog.size() - maxLines);
  
  for (int i = startIndex; i < consoleLog.size(); i++) {
    text("> " + consoleLog.get(i), 70, startY + (i - startIndex) * 25);
  }
  
  fill(150, 200, 255, 100);
  textAlign(RIGHT, TOP);
  text("Lines: " + consoleLog.size() + " | FPS: " + (int)frameRate, width - 70, consoleY + 20);
}

void drawConnectionIndicator() {
  int circleX = width - 80;
  int circleY = 80;
  
  fill(50, 55, 70);
  stroke(connected ? color(100, 255, 100) : color(255, 100, 100));
  strokeWeight(3);
  ellipse(circleX, circleY, 30, 30);
  
  fill(connected ? color(100, 255, 100) : color(255, 100, 100));
  noStroke();
  ellipse(circleX, circleY, 15, 15);
  
  fill(200);
  textAlign(LEFT, CENTER);
  textSize(16);
  text(connected ? "Connected" : "Disconnected", circleX + 25, circleY);
  
  if (!connected) {
    text("Port: " + comPort, circleX + 25, circleY + 20);
  }
}

void scanSerialPorts() {
  String[] ports = Serial.list();
  
  if (ports.length > 0) {
    comPort = ports[0];
    consoleLog.add("Found " + ports.length + " serial port(s)");
    consoleLog.add("Attempting connection to: " + comPort);
    
    try {
      myPort = new Serial(this, comPort, 9600);
      myPort.bufferUntil('\n');
      connected = true;
      consoleLog.add("Successfully connected to " + comPort);
      consoleLog.add("Waiting for sensor data...");
    } 
    catch (Exception e) {
      consoleLog.add("Connection failed: " + e.getMessage());
      connected = false;
      status = "CONNECTION ERROR";
    }
  } else {
    consoleLog.add("No serial ports found!");
    status = "NO DEVICE";
  }
}

void serialEvent(Serial p) {
  try {
    String data = p.readStringUntil('\n');
    if (data != null) {
      data = data.trim();
      
      if (data.equals("OPEN") || data.equals("CLOSED")) {
        if (!status.equals(data)) {
          consoleLog.add("Status changed to: " + data + " at " + hour() + ":" + minute() + ":" + second());
        }
        status = data;
        lastUpdate = millis();
      } else {
        consoleLog.add("Received: " + data);
      }
    }
  } 
  catch (Exception e) {
    consoleLog.add("Serial read error: " + e.getMessage());
  }
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    consoleLog.add("Manual refresh triggered");
    thread("scanSerialPorts");
  }
  if (key == 'c' || key == 'C') {
    consoleLog.clear();
    consoleLog.add("Console cleared at " + hour() + ":" + minute() + ":" + second());
  }
}
