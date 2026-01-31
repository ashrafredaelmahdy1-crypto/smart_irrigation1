@echo off
REM ============================================
REM Quick Start Commands - Windows
REM نظام إدارة الري الذكي
REM ============================================

cls
echo.
echo ================================
echo Smart Irrigation System
echo Quick Start Commands (Windows)
echo ================================
echo.

REM ============================================
REM 1. SETUP DATABASE
REM ============================================
echo 1️⃣ اعداد قاعدة البيانات:
echo    الامر: mysql -u root -p ^< backend\smart_irrigation.sql
echo    او اذا كان الملف في المجلد الحالي:
echo    mysql -u root -p ^< smart_irrigation.sql
echo.

REM ============================================
REM 2. START SERVER
REM ============================================
echo 2️⃣ تشغيل الخادم:
echo.
echo    الطريقة الاولى (Python):
echo    cd project
echo    python -m http.server 8080
echo.
echo    الطريقة الثانية (PHP):
echo    cd project
echo    php -S localhost:8080
echo.

REM ============================================
REM 3. OPEN BROWSER
REM ============================================
echo 3️⃣ فتح المتصفح:
echo    http://localhost:8080
echo.

REM ============================================
REM 4. LOGIN
REM ============================================
echo 4️⃣ تسجيل الدخول:
echo    Username: admin
echo    Password: 123456789
echo.

REM ============================================
REM 5. FILE STRUCTURE
REM ============================================
echo ================================
echo 📁 بنية الملفات:
echo ================================
echo.
echo backend/
echo  ├── config/
echo  │   └── db.php
echo  ├── auth/
echo  │   ├── login.php
echo  │   └── logout.php
echo  ├── api/
echo  │   ├── getSensors.php
echo  │   ├── updateSensors.php
echo  │   ├── pumpControl.php
echo  │   ├── motorControl.php
echo  │   ├── getStatus.php
echo  │   └── espCommand.php
echo  ├── middleware/
echo  │   └── auth.php
echo  ├── smart_irrigation.sql
echo  ├── ESP32_SmartIrrigation.ino
echo  └── [Documentation]
echo.

REM ============================================
REM 6. DOCUMENTATION
REM ============================================
echo ================================
echo 📚 الملفات التوثيقية:
echo ================================
echo.
echo README.md                    - نظرة عامة سريعة
echo SETUP_GUIDE.md              - دليل التثبيت الكامل
echo COMPLETE_DOCUMENTATION.md   - توثيق شامل
echo QUICK_START.txt             - ملخص سريع
echo FINAL_SUMMARY.md            - الملخص النهائي
echo.

REM ============================================
REM 7. TEST API
REM ============================================
echo ================================
echo 🧪 الاختبار:
echo ================================
echo.
echo اختبار في المتصفح:
echo   http://localhost:8080/backend/TEST_PAGE.html
echo.
echo اختبار بـ Python:
echo   python backend\test_api.py
echo.

REM ============================================
REM 8. CONFIGURATION
REM ============================================
echo ================================
echo ⚙️ التعديلات المطلوبة:
echo ================================
echo.
echo في backend\config\db.php:
echo   define('DB_HOST', 'localhost');
echo   define('DB_USER', 'root');
echo   define('DB_PASS', '');
echo.
echo في backend\ESP32_SmartIrrigation.ino:
echo   const char* SSID = "YOUR_WIFI_NAME";
echo   const char* PASSWORD = "YOUR_PASSWORD";
echo   const char* SERVER_URL = "http://YOUR_IP:8080/backend/api";
echo.

REM ============================================
REM 9. API ENDPOINTS
REM ============================================
echo ================================
echo 📡 API Endpoints:
echo ================================
echo.
echo POST   /backend/auth/login.php
echo GET    /backend/api/getSensors.php
echo POST   /backend/api/updateSensors.php
echo GET    /backend/api/getStatus.php
echo POST   /backend/api/pumpControl.php
echo POST   /backend/api/motorControl.php
echo POST   /backend/api/espCommand.php
echo.

REM ============================================
REM 10. GPIO PINS
REM ============================================
echo ================================
echo 🔌 ESP32 GPIO Pins:
echo ================================
echo.
echo GPIO 34  - Soil Moisture Sensor (ADC)
echo GPIO 35  - Rain Sensor (Digital)
echo GPIO 26  - Pump Relay
echo GPIO 25  - Motor L298N IN1
echo GPIO 32  - Motor L298N IN2
echo GPIO 33  - Motor L298N EN (PWM)
echo.

REM ============================================
REM 11. QUICK COMMANDS
REM ============================================
echo ================================
echo ⚡ اوامر سريعة:
echo ================================
echo.
echo لفتح MySQL:
echo   mysql -u root -p
echo.
echo لاختبار الاتصال:
echo   mysql -u root -p -e "USE smart_irrigation; SHOW TABLES;"
echo.
echo لفتح المجلد:
echo   explorer .
echo.
echo لحذف قاعدة البيانات (تحذير!):
echo   mysql -u root -p -e "DROP DATABASE smart_irrigation;"
echo.

REM ============================================
REM 12. TROUBLESHOOTING
REM ============================================
echo ================================
echo 🐛 حل المشاكل:
echo ================================
echo.
echo Problem: Database Connection Error
echo Solution: 
echo   1. تحقق من MySQL يعمل
echo   2. تحقق من بيانات db.php
echo   3. تأكد من smart_irrigation DB موجود
echo.
echo Problem: Port 8080 مستخدم
echo Solution: غير المنفذ في الامر:
echo   python -m http.server 8081
echo.
echo Problem: Python غير معروف
echo Solution: تأكد من Python مثبت:
echo   python --version
echo.

REM ============================================
REM 13. FINAL MESSAGE
REM ============================================
echo.
echo ================================
echo 🎉 المشروع جاهز للاستخدام!
echo ================================
echo.
echo ✅ جميع الملفات موجودة وجاهزة
echo ✅ لا تحتاج إلى تعديلات إضافية
echo ✅ ابدأ الآن! 🌱💧
echo.
echo اضغط اي زر للمتابعة...
pause
