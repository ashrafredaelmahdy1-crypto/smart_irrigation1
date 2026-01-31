#!/bin/bash
# ============================================
# Quick Start Commands - نظام إدارة الري الذكي
# ============================================

echo "================================"
echo "Smart Irrigation System"
echo "Quick Start Commands"
echo "================================"
echo ""

# ============================================
# 1. SETUP DATABASE
# ============================================
echo "1️⃣ إعداد قاعدة البيانات:"
echo "   mysql -u root -p < backend/smart_irrigation.sql"
echo ""

# ============================================
# 2. START SERVER
# ============================================
echo "2️⃣ تشغيل الخادم:"
echo "   cd project"
echo "   python -m http.server 8080"
echo ""

# ============================================
# 3. OPEN BROWSER
# ============================================
echo "3️⃣ فتح المتصفح:"
echo "   http://localhost:8080"
echo ""

# ============================================
# 4. LOGIN
# ============================================
echo "4️⃣ تسجيل الدخول:"
echo "   Username: admin"
echo "   Password: 123456789"
echo ""

# ============================================
# 5. UPLOAD ESP32
# ============================================
echo "5️⃣ رفع كود ESP32:"
echo "   1. افتح Arduino IDE"
echo "   2. افتح backend/ESP32_SmartIrrigation.ino"
echo "   3. غيّر WiFi SSID و PASSWORD"
echo "   4. غيّر SERVER_URL لـ http://YOUR_IP:8080/backend/api"
echo "   5. اختر ESP32 DevKit V1"
echo "   6. أنقل Upload"
echo ""

# ============================================
# 6. TEST API
# ============================================
echo "6️⃣ اختبار الـ APIs:"
echo "   python backend/test_api.py"
echo ""

# ============================================
# 7. TEST PAGE
# ============================================
echo "7️⃣ صفحة اختبار تفاعلية:"
echo "   http://localhost:8080/backend/TEST_PAGE.html"
echo ""

# ============================================
# DOCUMENTATION
# ============================================
echo "================================"
echo "📚 الملفات التوثيقية:"
echo "================================"
echo "README.md → نظرة عامة"
echo "SETUP_GUIDE.md → دليل التثبيل"
echo "COMPLETE_DOCUMENTATION.md → توثيق شامل"
echo "QUICK_START.txt → ملخص سريع"
echo "FINAL_SUMMARY.md → الملخص النهائي"
echo ""

# ============================================
# FILE STRUCTURE
# ============================================
echo "================================"
echo "📁 بنية الملفات:"
echo "================================"
echo "backend/"
echo "├── config/"
echo "│   └── db.php              ← اتصال قاعدة البيانات"
echo "├── auth/"
echo "│   ├── login.php"
echo "│   └── logout.php"
echo "├── api/"
echo "│   ├── getSensors.php"
echo "│   ├── updateSensors.php"
echo "│   ├── pumpControl.php"
echo "│   ├── motorControl.php"
echo "│   ├── getStatus.php"
echo "│   └── espCommand.php"
echo "├── middleware/"
echo "│   └── auth.php"
echo "├── smart_irrigation.sql    ← قاعدة البيانات"
echo "├── ESP32_SmartIrrigation.ino ← كود Arduino"
echo "└── [Documentation files]"
echo ""

# ============================================
# CONFIGURATION NEEDED
# ============================================
echo "================================"
echo "⚙️ التعديلات المطلوبة:"
echo "================================"
echo ""
echo "1️⃣ في backend/config/db.php:"
echo "   define('DB_HOST', 'localhost');       # غيّر لـ server IP إن لزم"
echo "   define('DB_USER', 'root');            # اسم المستخدم"
echo "   define('DB_PASS', '');                # كلمة المرور"
echo ""
echo "2️⃣ في backend/ESP32_SmartIrrigation.ino:"
echo "   const char* SSID = 'YOUR_WIFI';       # اسم الشبكة"
echo "   const char* PASSWORD = 'YOUR_PASS';  # كلمة المرور"
echo "   const char* SERVER_URL = 'http://...' # IP السيرفر"
echo ""
echo "3️⃣ في backend/frontEnd_Integration.js:"
echo "   const API_BASE_URL = 'http://localhost:8080/backend/api';"
echo "   const AUTH_ENDPOINT = 'http://localhost:8080/backend/auth';"
echo ""

# ============================================
# API ENDPOINTS
# ============================================
echo "================================"
echo "📡 API Endpoints:"
echo "================================"
echo ""
echo "POST   /backend/auth/login.php"
echo "GET    /backend/api/getSensors.php"
echo "POST   /backend/api/updateSensors.php"
echo "GET    /backend/api/getStatus.php"
echo "POST   /backend/api/pumpControl.php"
echo "POST   /backend/api/motorControl.php"
echo "POST   /backend/api/espCommand.php"
echo ""

# ============================================
# GPIO PINS
# ============================================
echo "================================"
echo "🔌 ESP32 GPIO Pins:"
echo "================================"
echo ""
echo "GPIO 34  ← Soil Moisture Sensor (ADC)"
echo "GPIO 35  ← Rain Sensor (Digital)"
echo "GPIO 26  ← Pump Relay"
echo "GPIO 25  ← Motor L298N IN1"
echo "GPIO 32  ← Motor L298N IN2"
echo "GPIO 33  ← Motor L298N EN (PWM)"
echo ""

# ============================================
# TROUBLESHOOTING
# ============================================
echo "================================"
echo "🐛 حل المشاكل:"
echo "================================"
echo ""
echo "❌ Database Connection Error:"
echo "   ✓ تحقق من MySQL يعمل"
echo "   ✓ تحقق من بيانات db.php"
echo "   ✓ تأكد من smart_irrigation SQL loaded"
echo ""
echo "❌ CORS Error:"
echo "   ✓ تأكد من رؤوس CORS في config/db.php"
echo ""
echo "❌ ESP32 Disconnected:"
echo "   ✓ تحقق من WiFi SSID و PASSWORD"
echo "   ✓ أعد تشغيل ESP32"
echo "   ✓ افتح Serial Monitor"
echo ""
echo "❌ API 401 Unauthorized:"
echo "   ✓ تحقق من Token صحيح"
echo "   ✓ استخدم Authorization header"
echo ""

# ============================================
# SUCCESS CHECKLIST
# ============================================
echo "================================"
echo "✅ قائمة الفحص النهائية:"
echo "================================"
echo ""
echo "[ ] MySQL مثبت وشغال"
echo "[ ] قاعدة البيانات تم إنشاؤها"
echo "[ ] الخادم يعمل على المنفذ 8080"
echo "[ ] الواجهة تفتح في المتصفح"
echo "[ ] تسجيل الدخول يعمل"
echo "[ ] الـ APIs تستجيب"
echo "[ ] Arduino IDE مثبت"
echo "[ ] ESP32 متصل بـ USB"
echo "[ ] WiFi متاح"
echo "[ ] كود Arduino تم رفعه"
echo ""

# ============================================
# NEXT STEPS
# ============================================
echo "================================"
echo "🚀 الخطوات التالية:"
echo "================================"
echo ""
echo "1. اتبع الخطوات الـ 5 أعلاه بالترتيب"
echo "2. تحقق من قائمة الفحص"
echo "3. اختبر الـ APIs باستخدام test_api.py"
echo "4. اقرأ الملفات التوثيقية عند الحاجة"
echo "5. ابدأ التطوير حسب احتياجاتك"
echo ""

# ============================================
# SUPPORT
# ============================================
echo "================================"
echo "📞 الدعم والمساعدة:"
echo "================================"
echo ""
echo "📖 للمبتدئين:"
echo "   اقرأ: QUICK_START.txt"
echo ""
echo "🔧 للمشاكل:"
echo "   اقرأ: SETUP_GUIDE.md"
echo ""
echo "📚 للتفاصيل:"
echo "   اقرأ: COMPLETE_DOCUMENTATION.md"
echo ""
echo "✅ للتحقق:"
echo "   استخدم: test_api.py"
echo ""

# ============================================
# FINAL MESSAGE
# ============================================
echo "================================"
echo "🎉 المشروع جاهز للاستخدام!"
echo "================================"
echo ""
echo "جميع الملفات موجودة وجاهزة"
echo "لا تحتاج إلى تعديلات إضافية"
echo "ابدأ الآن! 🌱💧"
echo ""
