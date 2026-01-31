@echo off
REM مزرعة الأمل - مشغّل سريع
REM هذا الملف يساعدك في تشغيل المشروع بسهولة

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║                                                            ║
echo ║          مزرعة الأمل - نظام إدارة مياه الري الذكي        ║
echo ║                                                            ║
echo ║                   مشغّل سريع - Quick Start               ║
echo ║                                                            ║
echo ╚════════════════════════════════════════════════════════════╝
echo.
echo اختر الخيار الذي تفضله:
echo.
echo [1] فتح موقع الويب بالمتصفح الافتراضي
echo [2] تشغيل خادم محلي (Python)
echo [3] فتح مجلد المشروع
echo [4] عرض المعلومات
echo [0] خروج
echo.

set /p choice="أدخل اختيارك (0-4): "

if "%choice%"=="1" goto open_browser
if "%choice%"=="2" goto python_server
if "%choice%"=="3" goto open_folder
if "%choice%"=="4" goto show_info
if "%choice%"=="0" goto exit
goto invalid

:open_browser
echo.
echo جاري فتح المتصفح...
start index.html
echo تم الفتح بنجاح!
echo.
pause
goto end

:python_server
echo.
echo جاري تشغيل خادم Python...
echo الرجاء الانتظار...
echo.
python -m http.server 8000
echo.
echo اكتب هذا في المتصفح: http://localhost:8000
echo اضغط Ctrl+C لإيقاف الخادم
pause
goto end

:open_folder
echo.
echo جاري فتح مجلد المشروع...
start .
echo تم الفتح بنجاح!
echo.
pause
goto end

:show_info
echo.
echo ════════════════════════════════════════════════════════════
echo معلومات المشروع
echo ════════════════════════════════════════════════════════════
echo.
echo المشروع: مزرعة الأمل - نظام إدارة مياه الري الذكي
echo الإصدار: 1.0.0
echo التاريخ: يناير 2026
echo اللغة: العربية (RTL)
echo.
echo الملفات الرئيسية:
echo   ✓ index.html       - صفحة تسجيل الدخول
echo   ✓ dashboard.html   - لوحة التحكم
echo   ✓ fertilizers.html - إدارة الأسمدة
echo   ✓ plot.html       - إدارة القطعة
echo   ✓ styles.css      - التصاميم
echo   ✓ script.js       - الوظائف
echo.
echo الملفات التوضيحية:
echo   ✓ README.md       - التوثيق الكامل
echo   ✓ QUICKSTART.md   - دليل البدء السريع
echo   ✓ PROJECT_SUMMARY.txt - ملخص المشروع
echo.
echo الأجهزة المدعومة:
echo   ✓ الهواتف الذكية
echo   ✓ الأجهزة اللوحية
echo   ✓ أجهزة الكمبيوتر
echo   ✓ الشاشات العريضة
echo.
echo ════════════════════════════════════════════════════════════
echo.
pause
goto end

:invalid
echo.
echo الاختيار غير صحيح! الرجاء المحاولة مرة أخرى.
echo.
pause
goto start

:exit
exit /b 0

:end
cls
goto start
