# تشغيل ShieldGuard على GitHub Pages كتطبيق قابل للتثبيت

## 1) ارفع ملفات المشروع إلى GitHub
1. أنشئ Repository جديدًا باسم `shieldguard-sales`.
2. ارفع **محتويات** هذا المجلد إلى جذر المستودع (لا ترفع ملف ZIP فقط).
3. تأكد أن `index.html` موجود في الجذر، وأن مجلد `.github/workflows/pages.yml` مرفوع.
4. من Settings → Pages اختر **GitHub Actions** كمصدر النشر.
5. من Actions انتظر نجاح `Deploy ShieldGuard to GitHub Pages`.
6. افتح رابط الموقع الذي يظهر في صفحة Pages.

## 2) تثبيت التطبيق على الهاتف
- Android/Chrome: افتح رابط GitHub Pages ثم قائمة ⋮ ثم Install app أو Add to Home screen.
- iPhone/Safari: افتح الرابط ثم Share ثم Add to Home Screen.
- يجب فتح الموقع عبر HTTPS، وGitHub Pages يوفر HTTPS.

## 3) ملفات PWA المضافة
- `manifest.webmanifest` مع اسم عربي/إنجليزي وأيقونات 192 و512 وMaskable.
- `sw.js` للتخزين المؤقت والعمل عند انقطاع الاتصال بعد أول زيارة.
- إعداد GitHub Actions للنشر التلقائي عند كل Push إلى `main`.

## 4) تنبيه مهم بخصوص البيانات
النسخة الحالية تحفظ البيانات محليًا في متصفح الجهاز. ملفات GitHub Pages لا توفر خادمًا أو قاعدة بيانات بذاتها.
ربط Supabase والمزامنة السحابية وتسجيل الدخول الآمن لم تُفعّل تلقائيًا بمجرد النشر؛ يلزم إكمال تكامل Supabase وAuth وRLS واختباره قبل إدخال بيانات حقيقية.
لا تضع `service_role` أو أي Secret Key داخل ملفات الموقع. المفتاح Publishable فقط يمكن استخدامه بالواجهة بعد إعداد RLS بشكل صحيح.

## 5) كلمة المرور الأولية
كلمة المرور المحلية الافتراضية: `1234`. غيّرها من إعدادات التطبيق فور أول تشغيل. هذه حماية محلية أولية وليست مصادقة سحابية آمنة.
