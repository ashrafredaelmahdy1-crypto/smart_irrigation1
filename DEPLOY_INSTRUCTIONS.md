# نشر المشروع إلى GitHub وتهيئة السيرفر

1. افتح XAMPP وشغّل Apache وMySQL.
2. استورد `backend/smart_irrigation.sql` إلى قاعدة بيانات جديدة `smart_irrigation`.
3. تأكد من إعدادات الاتصال في `backend/config/db.php` (DB_HOST, DB_USER, DB_PASS, DB_NAME).
4. تهيئة Git محليًا (أو شغّل `init_repo.bat` / `init_repo.sh`):

   - إنشاء repo جديد على GitHub (مثلاً `yourname/smart_irrigation`).
   - أضف remote وادفع:
     ```bash
     git remote add origin https://github.com/<yourname>/<repo>.git
     git branch -M main
     git push -u origin main
     ```

5. بعد الدفع، تأكد من عدم وجود ملفات حساسة في الريبو. عدّل `backend/config/db.php` لاستخدام إعدادات بيئة في الإنتاج.

6. اختبر واجهة المستخدم عبر `http://localhost/project/index.html` وتحقق من عمل API عبر `backend/auth/login.php`.

إذا تحب، أستطيع إنشاء الريبو على حسابي ونرفع له، لكن أحتاج صلاحية أو مفتاح وصول GitHub — الأفضل أن توفّر لي remote URL أو أن تنفذ أوامر الدفع بنفسك (سهلة جداً كما في التعليمات).