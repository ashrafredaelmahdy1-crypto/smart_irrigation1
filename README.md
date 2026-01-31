# مزرعة الأمل — Smart Farm Irrigation

مشروع واجهة وواجهة خلفية لإدارة نظام ري ذكي. هذا المستودع مُعد للعمل محليًا مع خادم Apache (XAMPP) وMySQL.

## المحتويات
- واجهة المستخدم: صفحات HTML/CSS/JS في الجذر و`assets/` و`pages/`
- Backend (PHP API): `backend/` (نقاط النهاية للمصادقة، API، config)
- ملف SQL: `backend/smart_irrigation.sql` (إنشاء DB، الجداول، بيانات افتراضية)

## متطلبات
- PHP 7.4+ مع PDO(MySQL)
- MySQL / MariaDB
- Apache (مثال: XAMPP) أو بيئة تدعم PHP

## تشغيل محلي (مؤكد مع XAMPP)
1. ضع المجلد داخل `htdocs` (مثال: `C:\xampp\htdocs\project`).
2. شغّل Apache وMySQL من XAMPP Control Panel.
3. استورد قاعدة البيانات (phpMyAdmin أو CLI):

   - phpMyAdmin: افتح http://localhost/phpmyadmin → Import → اختر `backend/smart_irrigation.sql` → Go

   - CLI (PowerShell):
   ```powershell
   mysql -u root -p < backend\smart_irrigation.sql
   ```

4. افتح المتصفح: `http://localhost/project/index.html`
5. سجّل الدخول: `admin` / `123456789` (موجود في SQL كـ user مشفّر)

## إعداد Git ورفع على GitHub
1. تهيئة المستودع محليًا (بدون remote):

   - Windows (PowerShell):
   ```powershell
   cd C:\xampp\htdocs\project
   git init
   git add .
   git commit -m "Initial project import"
   # ثم فى GitHub: أنشئ repo جديد واتبِع التعليمات لإضافة origin و push
   git remote add origin https://github.com/<yourname>/<repo>.git
   git branch -M main
   git push -u origin main
   ```

   - أو استخدم `init_repo.bat` / `init_repo.sh` الموجودين في المشروع.

## ملاحظات أمان قبل النشر
- تأكد من إزالة أو تعديل أي بيانات اعتماد حساسة (`backend/config/db.php`). لا تترك كلمات مرور حقيقية في الكود العام.
- قبل النشر: تحقق من `.gitignore` وامسح أي ملفات لا تريدها في السجل.
- يفضل تغيير إعداد `DB_USER`/`DB_PASS` واستخدام ملف بيئة `.env` (لا تنسى إضافته إلى `.gitignore`).

## تحسينات مقترحة
- استخدام JWT بدلاً من توكنات مخصصة وحفظها في الـ DB مع صلاحية انتهاء.
- ترقية التحقق من المدخلات وCSRF لحماية النماذج.
- إضافة اختبارات بسيطة وملف `CONTRIBUTING.md` قبل نشر المشروع.

---
إذا تريد، أجهز لك فرعًا جديدًا أو أزيل أي بيانات اعتماد من الملفات وأدرِج متغيرات بيئة (`.env.example`) قبل رفع المشروع. أخبرني ماذا تريده بالضبط (أهيئة للدفع لك، أم أُجري تنظيف إضافي للـ secrets، أم أقدّم نسخة zip جاهزة للرفع).