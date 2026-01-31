# نظام إدارة مياه الري الذكي - دليل التشغيل الكامل

## 📋 المتطلبات
- PHP 7.4+ مع PDO
- MySQL 5.7+
- Arduino IDE (للـ ESP32)
- معرفة أساسية بـ REST APIs

---

## 🗄️ خطوات إنشاء قاعدة البيانات

### 1. إنشاء قاعدة البيانات
```sql
-- في phpMyAdmin أو MySQL CLI:
-- 1. افتح mysql command line أو phpMyAdmin
-- 2. انسخ كل محتوى ملف: backend/smart_irrigation.sql
-- 3. الصقه وشغل الـ Script
```

**أو باستخدام Command Line:**
```bash
mysql -u root -p < backend/smart_irrigation.sql
```

### 2. التحقق من قاعدة البيانات
```bash
mysql -u root -p
USE smart_irrigation;
SHOW TABLES;
SELECT * FROM users;
```

---

## 📁 بنية الملفات

```
project/
├── backend/
│   ├── config/
│   │   └── db.php              ← اتصال قاعدة البيانات
│   ├── auth/
│   │   ├── login.php           ← تسجيل الدخول
│   │   └── logout.php          ← تسجيل الخروج
│   ├── api/
│   │   ├── getSensors.php      ← جلب قراءات الحساسات
│   │   ├── updateSensors.php   ← استقبال بيانات ESP32
│   │   ├── getStatus.php       ← حالة الأجهزة
│   │   ├── pumpControl.php     ← تحكم المضخة
│   │   ├── motorControl.php    ← تحكم المواتير
│   │   └── espCommand.php      ← أوامر للـ ESP32
│   ├── middleware/
│   │   └── auth.php            ← فحص التوثيق
│   ├── smart_irrigation.sql    ← قاعدة البيانات
│   ├── frontEnd_Integration.js ← دوال الـ Frontend
│   └── ESP32_SmartIrrigation.ino ← كود Arduino
```

---

## 🔧 إعدادات الخادم

### PHP Server المحلي

**الخيار 1: باستخدام Python (الأسهل)**
```bash
cd project
python -m http.server 8080
# ثم افتح: http://localhost:8080
```

**الخيار 2: باستخدام PHP Built-in Server**
```bash
cd project
php -S localhost:8080
# ثم افتح: http://localhost:8080
```

**الخيار 3: باستخدام XAMPP**
- ضع مجلد `project` في `C:\xampp\htdocs\`
- شغل XAMPP
- افتح: http://localhost/project

---

## 👤 بيانات المستخدم الافتراضي

```
Username: admin
Password: 123456789
```

---

## 📱 إعداد ESP32

### 1. تثبيت Arduino IDE
- حمّل [Arduino IDE](https://www.arduino.cc/en/software)
- في Preferences أضف: `https://dl.espressif.com/dl/package_esp32_index.json`
- اذهب إلى Board Manager وثبّت ESP32

### 2. المكتبات المطلوبة
في Arduino IDE:
- Sketch → Include Library → Manage Libraries
- ثبّت: ArduinoJson (الإصدار 6.19+)

### 3. تحضير الكود
1. افتح `backend/ESP32_SmartIrrigation.ino`
2. غيّر التالي:
   - `SSID`: اسم شبكتك
   - `PASSWORD`: كلمة مرور الشبكة
   - `SERVER_URL`: IP أو domain السيرفر

مثال:
```cpp
const char* SSID = "Home_WiFi";
const char* PASSWORD = "123456789";
const char* SERVER_URL = "http://192.168.1.100:8080/backend/api";
```

### 4. رفع الكود
1. اختر Board: ESP32 Dev Module
2. اختر Port
3. أنقر Upload

---

## 🔌 التوصيلات الهندسية

### GPIO Pins (ESP32):
```
Soil Moisture Sensor → GPIO 34 (ADC - A0)
Rain Sensor → GPIO 35 (Digital)
Pump Relay → GPIO 26
Motor IN1 (L298N) → GPIO 25
Motor IN2 (L298N) → GPIO 32
Motor EN (PWM) → GPIO 33
```

### المكونات المطلوبة:
- ESP32 DevKit V1
- Soil Moisture Sensor (Capacitive)
- Rain Sensor
- Relay Module 5V
- Motor Driver L298N
- DC Motor
- DC Water Pump
- Power Supply 5V

---

## 🌐 تسلسل الاتصال

```
┌─────────────────────────────────────────────┐
│   Frontend (HTML/CSS/JS) - Dashboard        │
└────────────┬────────────────────────────────┘
             │ Fetch API (JSON)
             ↓
┌─────────────────────────────────────────────┐
│   Backend (PHP) - REST API                  │
│   - auth/login.php                          │
│   - api/getSensors.php                      │
│   - api/pumpControl.php                     │
│   - api/motorControl.php                    │
└────────────┬────────────────────────────────┘
             │ SQL Queries
             ↓
┌─────────────────────────────────────────────┐
│   MySQL Database                            │
│   - users, sensors, pump_status             │
│   - motor_status, esp_logs, esp_commands    │
└─────────────────────────────────────────────┘
             ↑
             │ HTTP Requests
             ├────────────────────────────────┐
             │                                 │
┌────────────┴──────────────────┐  │         │
│ ESP32 (Smart Device)          │  │         │
│ - Sensor readings             │  │         │
│ - Pump/Motor control          │  │         │
│ - WiFi communication          │  │         │
└───────────────────────────────┘  │         │
                                    │         │
          ┌─────────────────────────┘         │
          │                                   │
    Hardware Sensors             Hardware Controls
    (Soil Moisture)              (Pump, Motors)
```

---

## 📡 API Endpoints

### Authentication
```
POST /backend/auth/login.php
Body: { username, password }
Response: { success, message, data: { token, userId, username } }

POST /backend/auth/logout.php
Header: Authorization: Bearer <token>
```

### Sensors
```
GET /backend/api/getSensors.php
Header: Authorization: Bearer <token>
Response: { success, message, data: { soil_moisture, rain_sensor, created_at } }

POST /backend/api/updateSensors.php
Body: { soil_moisture, rain_sensor }
Response: { success, message, data: { soil_moisture, rain_sensor } }
```

### Control
```
POST /backend/api/pumpControl.php
Header: Authorization: Bearer <token>
Body: { status: "ON" or "OFF" }

POST /backend/api/motorControl.php
Header: Authorization: Bearer <token>
Body: { status: "ON" or "OFF" }

GET /backend/api/getStatus.php
Header: Authorization: Bearer <token>
Response: { pump, motor, pump_updated, motor_updated }
```

### ESP32 Commands
```
POST /backend/api/espCommand.php
Body: { action: "getCommands|getMode|logMessage", ... }
```

---

## 🚀 تشغيل النظام الكامل

### الخطوة 1: تشغيل قاعدة البيانات
```bash
mysql -u root
# تأكد من وجود database smart_irrigation
```

### الخطوة 2: تشغيل الخادم
```bash
cd project
python -m http.server 8080
```

### الخطوة 3: الدخول إلى الواجهة
```
http://localhost:8080
```

### الخطوة 4: تسجيل الدخول
```
Username: admin
Password: 123456789
```

### الخطوة 5: تشغيل ESP32
1. رفع الكود إلى ESP32
2. فتح Serial Monitor (Baud 115200)
3. التحقق من اتصال WiFi
4. سيظهر رسالة "System initialized"

---

## 🧪 اختبار الـ APIs باستخدام Postman

### 1. Login
```
POST http://localhost:8080/backend/auth/login.php
Content-Type: application/json

{
  "username": "admin",
  "password": "123456789"
}
```

### 2. Get Sensors
```
GET http://localhost:8080/backend/api/getSensors.php
Authorization: Bearer <token_from_login>
```

### 3. Control Pump
```
POST http://localhost:8080/backend/api/pumpControl.php
Authorization: Bearer <token>
Content-Type: application/json

{
  "status": "ON"
}
```

---

## ⚙️ المنطق التلقائي (Auto Mode)

### في ESP32:
```
إذا MODE = AUTO:
  ├─ إذا rain_sensor = 1 → إيقاف المضخة فوراً
  ├─ إذا soil_moisture < 40% → تشغيل المضخة
  └─ إذا soil_moisture >= 50% → إيقاف المضخة

إرسال البيانات كل 60 ثانية
فحص الأوامر كل 15 ثانية
قراءة الحساسات كل 30 ثانية
```

---

## 🐛 حل المشاكل الشائعة

### ❌ خطأ CORS
**الحل:** تأكد من وجود CORS headers في `config/db.php`

### ❌ Database Connection Error
**الحل:**
```bash
# تحقق من MySQL يعمل
mysql -u root -p
USE smart_irrigation;
SHOW TABLES;
```

### ❌ ESP32 لا يتصل بالـ WiFi
**الحل:**
- تحقق من SSID و Password
- تأكد من الكود محفوظ قبل الرفع
- افتح Serial Monitor وشوف الأخطاء

### ❌ الـ Frontend لا يتصل بـ Backend
**الحل:**
- تأكد من SERVER_URL صحيح في `frontEnd_Integration.js`
- شغّل الخادم على المنفذ الصحيح
- فحص Network tab في Developer Tools

---

## 📊 هيكل البيانات

### جدول Users
```
id | username | password (hashed) | last_login | created_at
1  | admin    | $2y$10$...       | 2024-01-31 | 2024-01-01
```

### جدول Sensors
```
id | soil_moisture | rain_sensor | created_at
1  | 45.5         | 0          | 2024-01-31 10:30:00
```

### جدول Pump Status
```
id | status | updated_at
1  | OFF    | 2024-01-31 10:30:00
```

---

## 🔒 الأمان

- ✅ تشفير كلمات المرور بـ `password_hash()`
- ✅ Token-based Authentication
- ✅ CORS Headers للحماية
- ✅ SQL Injection Protection بـ PDO Prepared Statements

---

## 📝 ملاحظات مهمة

1. **غيّر بيانات الاتصال:** DB_HOST, DB_USER, DB_PASS في `config/db.php`
2. **غيّر WiFi بيانات:** SSID و PASSWORD في `ESP32_SmartIrrigation.ino`
3. **غيّر SERVER_URL:** إلى IP الخادم الفعلي عند النشر
4. **إنشاء نسخة احتياطية:** للـ database قبل أي تعديلات كبيرة

---

## 📞 الدعم

أي أسئلة أو مشاكل:
- تحقق من Console في DevTools (F12)
- اقرأ الأخطاء في Serial Monitor
- تحقق من Database في phpMyAdmin

---

**الإصدار:** 1.0  
**آخر تحديث:** 31/01/2025
