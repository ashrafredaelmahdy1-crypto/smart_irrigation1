# 📘 التوثيق الشامل - نظام إدارة مياه الري الذكي

## 🎯 نظرة عامة على المشروع

نظام متكامل لإدارة وتوزيع مياه الري بشكل ذكي عبر:
- **Frontend:** لوحة تحكم HTML/CSS/JavaScript
- **Backend:** PHP REST API مع MySQL
- **IoT:** جهاز ESP32 مع حساسات وأجهزة التحكم

---

## 📦 ملفات المشروع الكاملة

### ✅ Backend PHP (جاهز للاستخدام)

#### 1️⃣ **config/db.php** - اتصال قاعدة البيانات
```php
// ✓ اتصال PDO آمن
// ✓ رؤوس CORS مفعلة
// ✓ معالجة الأخطاء
// ✓ دالة sendResponse للردود الموحدة
```

**الاستخدام:**
```php
require_once '../config/db.php';
// الآن متاح: $pdo, sendResponse()
```

---

#### 2️⃣ **auth/login.php** - تسجيل الدخول
```
REQUEST:
POST /backend/auth/login.php
{
  "username": "admin",
  "password": "123456789"
}

RESPONSE:
{
  "success": true,
  "message": "Login Successful",
  "data": {
    "userId": 1,
    "username": "admin",
    "token": "hash..."
  }
}
```

**الميزات:**
- ✓ تحقق من وجود المستخدم
- ✓ تحقق من كلمة المرور (password_verify)
- ✓ توليد token فريد
- ✓ حفظ last_login timestamp

---

#### 3️⃣ **auth/logout.php** - تسجيل الخروج
```
REQUEST:
POST /backend/auth/logout.php

RESPONSE:
{
  "success": true,
  "message": "Logout Successful"
}
```

---

#### 4️⃣ **api/getSensors.php** - جلب قراءات الحساسات
```
REQUEST:
GET /backend/api/getSensors.php
Header: Authorization: Bearer <token>

RESPONSE:
{
  "success": true,
  "message": "Sensor data retrieved successfully",
  "data": {
    "id": 1,
    "soil_moisture": 45.5,
    "rain_sensor": 0,
    "created_at": "2025-01-31 10:30:00"
  }
}
```

**الميزات:**
- ✓ فحص التوثيق
- ✓ جلب آخر قراءة من الحساسات
- ✓ تنسيق JSON

---

#### 5️⃣ **api/updateSensors.php** - استقبال بيانات ESP32
```
REQUEST:
POST /backend/api/updateSensors.php
{
  "soil_moisture": 45.5,
  "rain_sensor": 0
}

RESPONSE:
{
  "success": true,
  "message": "Sensor data updated successfully",
  "data": {
    "soil_moisture": 45.5,
    "rain_sensor": 0
  }
}
```

**الميزات:**
- ✓ استقبال بيانات من ESP32
- ✓ تحقق من صحة البيانات
- ✓ حفظ في قاعدة البيانات
- ✓ تسجيل في esp_logs

---

#### 6️⃣ **api/pumpControl.php** - تحكم المضخة
```
REQUEST:
POST /backend/api/pumpControl.php
Header: Authorization: Bearer <token>
{
  "status": "ON"  // أو "OFF"
}

RESPONSE:
{
  "success": true,
  "message": "Pump status updated to ON",
  "data": {
    "status": "ON",
    "updated_at": "2025-01-31 10:30:00"
  }
}
```

---

#### 7️⃣ **api/motorControl.php** - تحكم المواتير
```
REQUEST:
POST /backend/api/motorControl.php
Header: Authorization: Bearer <token>
{
  "status": "ON"  // أو "OFF"
}
```

---

#### 8️⃣ **api/getStatus.php** - حالة الأجهزة
```
REQUEST:
GET /backend/api/getStatus.php
Header: Authorization: Bearer <token>

RESPONSE:
{
  "success": true,
  "message": "Status retrieved successfully",
  "data": {
    "pump": "OFF",
    "motor": "ON",
    "pump_updated": "2025-01-31 10:30:00",
    "motor_updated": "2025-01-31 10:35:00"
  }
}
```

---

#### 9️⃣ **api/espCommand.php** - أوامر ESP32
```
REQUEST (Get Commands):
POST /backend/api/espCommand.php
{
  "action": "getCommands"
}

REQUEST (Get Mode):
POST /backend/api/espCommand.php
{
  "action": "getMode"
}

REQUEST (Log Message):
POST /backend/api/espCommand.php
{
  "action": "logMessage",
  "message": "System started"
}

RESPONSE:
{
  "success": true,
  "data": [...]
}
```

---

#### 🔟 **middleware/auth.php** - التحقق من التوثيق
```php
require_once '../middleware/auth.php';

// في أي API endpoint محمي:
checkAuth();  // إذا فشل → 401 Unauthorized

// التوكنات المدعومة:
- admin_token_123456
- esp32_token_789
```

---

### ✅ SQL Database
**الملف:** `smart_irrigation.sql`

#### الجداول:
```sql
1. users
   - id (PK)
   - username (UNIQUE)
   - password (hashed)
   - last_login
   - created_at

2. sensors
   - id (PK)
   - soil_moisture (0-100%)
   - rain_sensor (0 or 1)
   - created_at

3. pump_status
   - id (PK)
   - status (ON/OFF)
   - updated_at

4. motor_status
   - id (PK)
   - status (ON/OFF)
   - updated_at

5. esp_logs
   - id (PK)
   - message (TEXT)
   - created_at

6. esp_commands
   - id (PK)
   - command_type
   - command_data (JSON)
   - executed (boolean)
   - created_at

7. mode_settings
   - id (PK)
   - mode_type (AUTO/MANUAL)
   - threshold_moisture (default 40)
   - updated_at
```

#### المستخدم الافتراضي:
```
Username: admin
Password: 123456789
Hash: $2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWDeD.p1vYlnXGYi
```

---

### ✅ كود ESP32 Arduino
**الملف:** `ESP32_SmartIrrigation.ino`

#### الميزات:
- ✓ اتصال WiFi تلقائي
- ✓ قراءة حساسات التربة والمطر
- ✓ التحكم بالمضخة والمواتير
- ✓ إرسال البيانات للسيرفر كل 60 ثانية
- ✓ فحص الأوامر كل 15 ثانية
- ✓ منطق تلقائي (Auto Mode)
- ✓ تسجيل الأحداث (Logging)

#### الـ GPIO Pins:
```
34 → Soil Moisture (ADC)
35 → Rain Sensor (Digital)
26 → Pump Relay
25 → Motor IN1
32 → Motor IN2
33 → Motor EN (PWM)
```

#### المنطق التلقائي:
```
AUTO Mode:
├─ إذا مطر مكتشف → إيقاف المضخة فورًا
├─ إذا رطوبة < 40% → تشغيل المضخة
└─ إذا رطوبة >= 50% → إيقاف المضخة
```

---

### ✅ JavaScript Frontend Integration
**الملف:** `frontEnd_Integration.js`

#### الدوال المتاحة:

```javascript
// 1. تسجيل الدخول
await loginToBackend(username, password);

// 2. جلب قراءات الحساسات
const sensors = await getSensorReadings();
// Returns: { soilMoisture, rainSensor, timestamp }

// 3. الحصول على حالة الأجهزة
const status = await getDeviceStatus();
// Returns: { pumpStatus, motorStatus }

// 4. التحكم بالمضخة
await controlPump('ON');   // أو 'OFF'

// 5. التحكم بالمواتير
await controlMotor('ON');  // أو 'OFF'

// 6. تسجيل الخروج
await logoutFromBackend();

// 7. تحديث لوحة التحكم
await refreshDashboardData();
```

---

## 🚀 خطوات التثبيت والتشغيل

### الخطوة 1️⃣: إعداد MySQL

```bash
# 1. فتح MySQL CLI
mysql -u root -p

# 2. تشغيل الـ SQL Script
SOURCE backend/smart_irrigation.sql;

# 3. التحقق
USE smart_irrigation;
SHOW TABLES;
SELECT * FROM users;
```

### الخطوة 2️⃣: تشغيل الخادم

**الطريقة الأولى - Python:**
```bash
cd project
python -m http.server 8080
# http://localhost:8080
```

**الطريقة الثانية - PHP:**
```bash
cd project
php -S localhost:8080
```

**الطريقة الثالثة - XAMPP:**
1. ضع المجلد في `htdocs`
2. شغّل XAMPP
3. http://localhost/project

### الخطوة 3️⃣: تشغيل ESP32

1. افتح `backend/ESP32_SmartIrrigation.ino` في Arduino IDE
2. غيّر `SSID` و `PASSWORD`
3. غيّر `SERVER_URL` لـ IP الخادم
4. رفع الكود إلى ESP32

### الخطوة 4️⃣: الدخول للنظام

```
URL: http://localhost:8080
Username: admin
Password: 123456789
```

---

## 🔌 التوصيلات الهندسية

```
ESP32 Board
├─ GPIO 34 ← Soil Moisture Sensor (A0)
├─ GPIO 35 ← Rain Sensor (D0)
├─ GPIO 26 ← Pump Relay (IN)
│
├─ GPIO 25 ← Motor L298N (IN1)
├─ GPIO 32 ← Motor L298N (IN2)
└─ GPIO 33 ← Motor L298N (EN/PWM)

L298N Motor Driver
├─ IN1, IN2 → Direction Control
├─ EN → Speed Control (PWM)
└─ OUT1, OUT2 → Motor

Relay Module
├─ IN → GPIO 26
├─ VCC → 5V
├─ GND → GND
└─ COM/NO → Pump Power
```

---

## 📊 سير العمل الكامل

```
┌─────────────────────────────┐
│  Frontend Dashboard         │
│  (HTML/CSS/JavaScript)      │
└──────────────┬──────────────┘
               │ JSON Requests
               │
┌──────────────▼──────────────┐
│  Backend REST API (PHP)     │
│  - Authentication           │
│  - Sensor Data              │
│  - Device Control           │
└──────────────┬──────────────┘
               │ SQL Queries
               │
┌──────────────▼──────────────┐
│  MySQL Database             │
│  - Users, Sensors           │
│  - Device Status, Logs      │
└──────────────┬──────────────┘
               │
       ┌───────┴───────┐
       │               │
       ▼               ▼
   ┌────────┐     ┌──────────┐
   │ ESP32  │────▶│ Hardware │
   │ Device │     │ (Sensors,│
   └────────┘     │ Pump, M.)│
                  └──────────┘
```

---

## 🧪 اختبار الـ APIs

### استخدام Postman

**1. Login:**
```
Method: POST
URL: http://localhost:8080/backend/auth/login.php
Body (JSON):
{
  "username": "admin",
  "password": "123456789"
}
```

**2. Get Sensors:**
```
Method: GET
URL: http://localhost:8080/backend/api/getSensors.php
Header: Authorization: Bearer <token_from_login>
```

**3. Control Pump:**
```
Method: POST
URL: http://localhost:8080/backend/api/pumpControl.php
Header: Authorization: Bearer <token>
Body (JSON):
{
  "status": "ON"
}
```

---

## ⚙️ ملفات التكوين المهمة

### config/db.php
```php
// تحتاج إلى تغيير:
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'smart_irrigation');
```

### ESP32_SmartIrrigation.ino
```cpp
// تحتاج إلى تغيير:
const char* SSID = "YOUR_WIFI";
const char* PASSWORD = "YOUR_PASSWORD";
const char* SERVER_URL = "http://YOUR_IP:8080/backend/api";
```

### frontEnd_Integration.js
```javascript
// تحتاج إلى تغيير:
const API_BASE_URL = 'http://localhost:8080/backend/api';
const AUTH_ENDPOINT = 'http://localhost:8080/backend/auth';
```

---

## 🐛 حل المشاكل

### ❌ CORS Error
**الحل:** تحقق من رؤوس CORS في `config/db.php`

### ❌ Database Connection Failed
**الحل:** تحقق من:
- MySQL يعمل
- اسم قاعدة البيانات صحيح
- بيانات الاتصال صحيحة

### ❌ ESP32 لا يتصل بالشبكة
**الحل:**
- تحقق SSID و PASSWORD صحيحة
- تأكد من ESP32 قريب من الـ Router
- اعادة تشغيل ESP32

### ❌ البيانات لا تُحدّث
**الحل:**
- فحص Network tab في DevTools
- تحقق من Token صحيح
- تأكد من الـ API endpoint صحيح

---

## 📈 الإحصائيات

| العنصر | العدد |
|--------|-------|
| ملفات PHP | 10 |
| جداول Database | 7 |
| API Endpoints | 9 |
| GPIO Pins المستخدمة | 6 |
| المكتبات (Arduino) | 3 |
| أسطر الكود الكلية | ~4000 |

---

## 📝 الترخيص والاستخدام

✅ مفتوح المصدر للاستخدام التعليمي والتجاري
✅ يمكن التعديل والتطوير
✅ لا توجد قيود على الاستخدام

---

**الإصدار:** 1.0.0  
**التاريخ:** 31/01/2025  
**الحالة:** جاهز للإنتاج ✅
