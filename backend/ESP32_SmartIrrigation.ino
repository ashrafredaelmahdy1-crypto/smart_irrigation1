// ============================================
// ESP32 Arduino Code - Smart Irrigation System
// ============================================
// Hardware Connections:
// - Soil Moisture Sensor: GPIO 34 (ADC)
// - Rain Sensor: GPIO 35 (Digital)
// - Relay (Pump): GPIO 26
// - Motor L298N IN1: GPIO 25, IN2: GPIO 32 (Direction control)
// - Motor L298N EN: GPIO 33 (PWM Speed control)
// ============================================

#include <WiFi.h>
#include <HTTPClient.h>
#include <ArduinoJson.h>

// ============================================
// CONFIGURATION
// ============================================
const char* SSID = "YOUR_WIFI_SSID";
const char* PASSWORD = "YOUR_WIFI_PASSWORD";
const char* SERVER_URL = "http://YOUR_SERVER_IP:8080/backend/api";
const char* ESP32_TOKEN = "esp32_token_789";

// Pin Definitions
const int SOIL_MOISTURE_PIN = 34;      // ADC pin for soil moisture
const int RAIN_SENSOR_PIN = 35;         // Digital pin for rain sensor
const int PUMP_RELAY_PIN = 26;          // Relay control for pump
const int MOTOR_IN1_PIN = 25;           // Motor direction control 1
const int MOTOR_IN2_PIN = 32;           // Motor direction control 2
const int MOTOR_EN_PIN = 33;            // Motor speed control (PWM)

// Thresholds
const int SOIL_MOISTURE_THRESHOLD = 40; // Start irrigation if < 40%
const unsigned long SENSOR_READ_INTERVAL = 30000;  // Read sensors every 30 seconds
const unsigned long SERVER_UPDATE_INTERVAL = 60000; // Send data every 60 seconds
const unsigned long COMMAND_CHECK_INTERVAL = 15000; // Check for commands every 15 seconds

// Variables
unsigned long lastSensorRead = 0;
unsigned long lastServerUpdate = 0;
unsigned long lastCommandCheck = 0;
String currentMode = "MANUAL";
bool pumpStatus = false;
bool motorStatus = false;
float lastSoilMoisture = 0;
int lastRainSensor = 0;

// ============================================
// SETUP
// ============================================
void setup() {
    Serial.begin(115200);
    delay(1000);
    
    Serial.println("\n\n================================");
    Serial.println("Smart Irrigation System - ESP32");
    Serial.println("================================\n");
    
    // Configure pins
    pinMode(PUMP_RELAY_PIN, OUTPUT);
    pinMode(MOTOR_IN1_PIN, OUTPUT);
    pinMode(MOTOR_IN2_PIN, OUTPUT);
    pinMode(MOTOR_EN_PIN, OUTPUT);
    pinMode(RAIN_SENSOR_PIN, INPUT);
    
    // Initialize outputs to LOW (OFF)
    digitalWrite(PUMP_RELAY_PIN, LOW);
    digitalWrite(MOTOR_IN1_PIN, LOW);
    digitalWrite(MOTOR_IN2_PIN, LOW);
    analogWrite(MOTOR_EN_PIN, 0);
    
    // Connect to WiFi
    connectToWiFi();
    
    logMessage("System initialized successfully");
}

// ============================================
// MAIN LOOP
// ============================================
void loop() {
    // Check WiFi connection
    if (WiFi.status() != WL_CONNECTED) {
        Serial.println("WiFi disconnected, reconnecting...");
        connectToWiFi();
    }
    
    unsigned long now = millis();
    
    // Read sensors
    if (now - lastSensorRead >= SENSOR_READ_INTERVAL) {
        readSensors();
        lastSensorRead = now;
    }
    
    // Send data to server
    if (now - lastServerUpdate >= SERVER_UPDATE_INTERVAL) {
        updateSensorDataToServer();
        lastServerUpdate = now;
    }
    
    // Check for commands from server
    if (now - lastCommandCheck >= COMMAND_CHECK_INTERVAL) {
        checkServerCommands();
        lastCommandCheck = now;
    }
    
    // Auto mode logic
    if (currentMode == "AUTO") {
        handleAutoMode();
    }
    
    delay(1000);
}

// ============================================
// WIFI CONNECTION
// ============================================
void connectToWiFi() {
    Serial.print("Connecting to WiFi: ");
    Serial.println(SSID);
    
    WiFi.mode(WIFI_STA);
    WiFi.begin(SSID, PASSWORD);
    
    int attempts = 0;
    while (WiFi.status() != WL_CONNECTED && attempts < 30) {
        delay(500);
        Serial.print(".");
        attempts++;
    }
    
    Serial.println();
    if (WiFi.status() == WL_CONNECTED) {
        Serial.print("WiFi connected! IP: ");
        Serial.println(WiFi.localIP());
        logMessage("WiFi connected: " + WiFi.localIP().toString());
    } else {
        Serial.println("Failed to connect to WiFi");
        logMessage("WiFi connection failed");
    }
}

// ============================================
// SENSOR READING
// ============================================
void readSensors() {
    // Read soil moisture (0-4095 ADC) convert to 0-100%
    int rawMoisture = analogRead(SOIL_MOISTURE_PIN);
    lastSoilMoisture = map(rawMoisture, 0, 4095, 0, 100);
    
    // Read rain sensor (0 or 1)
    lastRainSensor = digitalRead(RAIN_SENSOR_PIN);
    
    Serial.print("Soil Moisture: ");
    Serial.print(lastSoilMoisture);
    Serial.print("% | Rain Sensor: ");
    Serial.println(lastRainSensor == 1 ? "Detected" : "No rain");
}

// ============================================
// SEND SENSOR DATA TO SERVER
// ============================================
void updateSensorDataToServer() {
    if (WiFi.status() != WL_CONNECTED) {
        Serial.println("WiFi not connected, skipping server update");
        return;
    }
    
    HTTPClient http;
    String url = String(SERVER_URL) + "/updateSensors.php";
    
    http.begin(url);
    http.addHeader("Content-Type", "application/json");
    http.addHeader("Authorization", "Bearer " + String(ESP32_TOKEN));
    
    // Create JSON payload
    StaticJsonDocument<200> doc;
    doc["soil_moisture"] = lastSoilMoisture;
    doc["rain_sensor"] = lastRainSensor;
    
    String jsonPayload;
    serializeJson(doc, jsonPayload);
    
    Serial.print("Sending to server: ");
    Serial.println(jsonPayload);
    
    int httpCode = http.POST(jsonPayload);
    
    if (httpCode == 200) {
        String response = http.getString();
        Serial.println("Server response: " + response);
    } else {
        Serial.print("HTTP Error: ");
        Serial.println(httpCode);
    }
    
    http.end();
}

// ============================================
// CHECK FOR COMMANDS FROM SERVER
// ============================================
void checkServerCommands() {
    if (WiFi.status() != WL_CONNECTED) {
        return;
    }
    
    HTTPClient http;
    String url = String(SERVER_URL) + "/espCommand.php";
    
    http.begin(url);
    http.addHeader("Content-Type", "application/json");
    http.addHeader("Authorization", "Bearer " + String(ESP32_TOKEN));
    
    StaticJsonDocument<200> doc;
    doc["action"] = "getCommands";
    
    String jsonPayload;
    serializeJson(doc, jsonPayload);
    
    int httpCode = http.POST(jsonPayload);
    
    if (httpCode == 200) {
        String response = http.getString();
        Serial.println("Commands: " + response);
        
        StaticJsonDocument<512> responseDoc;
        DeserializationError error = deserializeJson(responseDoc, response);
        
        if (!error && responseDoc["success"]) {
            JsonArray data = responseDoc["data"].as<JsonArray>();
            for (JsonObject cmd : data) {
                String commandType = cmd["command_type"];
                executeCommand(commandType);
            }
        }
    }
    
    http.end();
}

// ============================================
// EXECUTE COMMAND
// ============================================
void executeCommand(String commandType) {
    Serial.print("Executing command: ");
    Serial.println(commandType);
    
    if (commandType == "PUMP_ON") {
        setPump(true);
        logMessage("Command: Pump ON");
    } 
    else if (commandType == "PUMP_OFF") {
        setPump(false);
        logMessage("Command: Pump OFF");
    } 
    else if (commandType == "MOTOR_ON") {
        setMotor(true);
        logMessage("Command: Motor ON");
    } 
    else if (commandType == "MOTOR_OFF") {
        setMotor(false);
        logMessage("Command: Motor OFF");
    }
    else if (commandType == "AUTO_MODE") {
        currentMode = "AUTO";
        logMessage("Mode changed to AUTO");
    }
    else if (commandType == "MANUAL_MODE") {
        currentMode = "MANUAL";
        logMessage("Mode changed to MANUAL");
    }
}

// ============================================
// PUMP CONTROL
// ============================================
void setPump(bool state) {
    digitalWrite(PUMP_RELAY_PIN, state ? HIGH : LOW);
    pumpStatus = state;
    Serial.print("Pump: ");
    Serial.println(state ? "ON" : "OFF");
}

// ============================================
// MOTOR CONTROL (L298N)
// ============================================
void setMotor(bool state) {
    if (state) {
        // Motor ON - forward direction
        digitalWrite(MOTOR_IN1_PIN, HIGH);
        digitalWrite(MOTOR_IN2_PIN, LOW);
        analogWrite(MOTOR_EN_PIN, 255); // Full speed
    } else {
        // Motor OFF
        digitalWrite(MOTOR_IN1_PIN, LOW);
        digitalWrite(MOTOR_IN2_PIN, LOW);
        analogWrite(MOTOR_EN_PIN, 0);
    }
    motorStatus = state;
    Serial.print("Motor: ");
    Serial.println(state ? "ON" : "OFF");
}

// ============================================
// MOTOR DIRECTION CONTROL
// ============================================
void setMotorDirection(String direction, int speed = 255) {
    if (direction == "FORWARD") {
        digitalWrite(MOTOR_IN1_PIN, HIGH);
        digitalWrite(MOTOR_IN2_PIN, LOW);
    } 
    else if (direction == "BACKWARD") {
        digitalWrite(MOTOR_IN1_PIN, LOW);
        digitalWrite(MOTOR_IN2_PIN, HIGH);
    } 
    else if (direction == "STOP") {
        digitalWrite(MOTOR_IN1_PIN, LOW);
        digitalWrite(MOTOR_IN2_PIN, LOW);
        speed = 0;
    }
    
    analogWrite(MOTOR_EN_PIN, speed);
    Serial.print("Motor Direction: ");
    Serial.print(direction);
    Serial.print(" | Speed: ");
    Serial.println(speed);
}

// ============================================
// AUTO MODE LOGIC
// ============================================
void handleAutoMode() {
    // Rain detected - turn off pump immediately
    if (lastRainSensor == 1) {
        if (pumpStatus) {
            setPump(false);
            logMessage("Rain detected! Pump turned OFF");
        }
        return;
    }
    
    // Soil moisture below threshold - turn on pump
    if (lastSoilMoisture < SOIL_MOISTURE_THRESHOLD) {
        if (!pumpStatus) {
            setPump(true);
            logMessage("Low soil moisture: " + String(lastSoilMoisture) + "% - Pump ON");
        }
    }
    // Soil moisture recovered - turn off pump
    else if (lastSoilMoisture >= (SOIL_MOISTURE_THRESHOLD + 10)) {
        if (pumpStatus) {
            setPump(false);
            logMessage("Soil moisture recovered to " + String(lastSoilMoisture) + "% - Pump OFF");
        }
    }
}

// ============================================
// LOG MESSAGE TO SERVER
// ============================================
void logMessage(String message) {
    if (WiFi.status() != WL_CONNECTED) {
        Serial.println("[LOG] " + message);
        return;
    }
    
    HTTPClient http;
    String url = String(SERVER_URL) + "/espCommand.php";
    
    http.begin(url);
    http.addHeader("Content-Type", "application/json");
    http.addHeader("Authorization", "Bearer " + String(ESP32_TOKEN));
    
    StaticJsonDocument<200> doc;
    doc["action"] = "logMessage";
    doc["message"] = message;
    
    String jsonPayload;
    serializeJson(doc, jsonPayload);
    
    int httpCode = http.POST(jsonPayload);
    
    Serial.print("[LOG] ");
    Serial.println(message);
    
    http.end();
}

// ============================================
// END OF CODE
// ============================================
