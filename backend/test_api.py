#!/usr/bin/env python3
# ============================================
# Postman API Testing - Example Scripts
# ============================================

import requests
import json

BASE_URL = "http://localhost:8080"
API_URL = f"{BASE_URL}/backend/api"
AUTH_URL = f"{BASE_URL}/backend/auth"

TOKEN = None

# ============================================
# 1. LOGIN
# ============================================
def login(username="admin", password="123456789"):
    global TOKEN
    
    url = f"{AUTH_URL}/login.php"
    payload = {
        "username": username,
        "password": password
    }
    
    response = requests.post(url, json=payload)
    data = response.json()
    
    if data.get('success'):
        TOKEN = data['data']['token']
        print(f"✅ Login Successful!")
        print(f"Token: {TOKEN}")
        return data
    else:
        print(f"❌ Login Failed: {data.get('message')}")
        return None

# ============================================
# 2. GET SENSORS
# ============================================
def get_sensors():
    if not TOKEN:
        print("❌ Not authenticated. Run login() first.")
        return None
    
    url = f"{API_URL}/getSensors.php"
    headers = {"Authorization": f"Bearer {TOKEN}"}
    
    response = requests.get(url, headers=headers)
    data = response.json()
    
    if data.get('success'):
        print("✅ Sensor Data Retrieved:")
        print(f"   Soil Moisture: {data['data']['soil_moisture']}%")
        print(f"   Rain Sensor: {'Detected' if data['data']['rain_sensor'] else 'No rain'}")
        return data
    else:
        print(f"❌ Error: {data.get('message')}")
        return None

# ============================================
# 3. UPDATE SENSORS (ESP32 sends data)
# ============================================
def update_sensors(soil_moisture=50.5, rain_sensor=0):
    url = f"{API_URL}/updateSensors.php"
    payload = {
        "soil_moisture": soil_moisture,
        "rain_sensor": rain_sensor
    }
    
    response = requests.post(url, json=payload)
    data = response.json()
    
    if data.get('success'):
        print("✅ Sensor Data Updated")
        return data
    else:
        print(f"❌ Error: {data.get('message')}")
        return None

# ============================================
# 4. GET STATUS
# ============================================
def get_status():
    if not TOKEN:
        print("❌ Not authenticated. Run login() first.")
        return None
    
    url = f"{API_URL}/getStatus.php"
    headers = {"Authorization": f"Bearer {TOKEN}"}
    
    response = requests.get(url, headers=headers)
    data = response.json()
    
    if data.get('success'):
        print("✅ Device Status:")
        print(f"   Pump: {data['data']['pump']}")
        print(f"   Motor: {data['data']['motor']}")
        return data
    else:
        print(f"❌ Error: {data.get('message')}")
        return None

# ============================================
# 5. CONTROL PUMP
# ============================================
def control_pump(status="ON"):
    if not TOKEN:
        print("❌ Not authenticated. Run login() first.")
        return None
    
    url = f"{API_URL}/pumpControl.php"
    headers = {
        "Authorization": f"Bearer {TOKEN}",
        "Content-Type": "application/json"
    }
    payload = {"status": status}
    
    response = requests.post(url, json=payload, headers=headers)
    data = response.json()
    
    if data.get('success'):
        print(f"✅ Pump turned {status}")
        return data
    else:
        print(f"❌ Error: {data.get('message')}")
        return None

# ============================================
# 6. CONTROL MOTOR
# ============================================
def control_motor(status="ON"):
    if not TOKEN:
        print("❌ Not authenticated. Run login() first.")
        return None
    
    url = f"{API_URL}/motorControl.php"
    headers = {
        "Authorization": f"Bearer {TOKEN}",
        "Content-Type": "application/json"
    }
    payload = {"status": status}
    
    response = requests.post(url, json=payload, headers=headers)
    data = response.json()
    
    if data.get('success'):
        print(f"✅ Motor turned {status}")
        return data
    else:
        print(f"❌ Error: {data.get('message')}")
        return None

# ============================================
# 7. LOGOUT
# ============================================
def logout():
    global TOKEN
    
    url = f"{AUTH_URL}/logout.php"
    headers = {"Authorization": f"Bearer {TOKEN}"}
    
    response = requests.post(url, headers=headers)
    data = response.json()
    
    TOKEN = None
    print("✅ Logged Out")
    return data

# ============================================
# MAIN TEST SEQUENCE
# ============================================
if __name__ == "__main__":
    print("=" * 50)
    print("Smart Irrigation System - API Testing")
    print("=" * 50)
    
    # 1. Login
    print("\n📝 Step 1: Login")
    login()
    
    # 2. Get initial status
    print("\n📊 Step 2: Get Current Status")
    get_status()
    
    # 3. Get sensors
    print("\n🌱 Step 3: Get Sensor Data")
    get_sensors()
    
    # 4. Simulate ESP32 sending data
    print("\n📡 Step 4: Update Sensor Data (ESP32 Simulation)")
    update_sensors(soil_moisture=35.2, rain_sensor=0)
    
    # 5. Get sensors again
    print("\n🌱 Step 5: Get Updated Sensor Data")
    get_sensors()
    
    # 6. Control pump
    print("\n💧 Step 6: Turn ON Pump")
    control_pump("ON")
    
    # 7. Control motor
    print("\n⚙️  Step 7: Turn ON Motor")
    control_motor("ON")
    
    # 8. Get status again
    print("\n📊 Step 8: Get Updated Status")
    get_status()
    
    # 9. Turn off devices
    print("\n💧 Step 9: Turn OFF Devices")
    control_pump("OFF")
    control_motor("OFF")
    
    # 10. Logout
    print("\n🚪 Step 10: Logout")
    logout()
    
    print("\n" + "=" * 50)
    print("✅ All tests completed!")
    print("=" * 50)
