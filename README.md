# SHENRAWY Gm — Website V1

موقع عربي متجاوب لورشة الشنرواي Gm باستخدام React + Vite + Supabase.

## الصفحات
- `/` الرئيسية
- `/gallery` معرض الأعمال
- `/services` الخدمات
- `/contact` التواصل
- `/admin` لوحة الإدارة

## التشغيل محلياً
1. ثبّت Node.js على الكمبيوتر.
2. افتح مجلد المشروع في الطرفية.
3. نفّذ `npm install`
4. انسخ `.env.example` إلى `.env` وأدخل إعدادات Supabase.
5. نفّذ `npm run dev`

## إعداد Supabase
1. أنشئ مشروعاً جديداً.
2. افتح SQL Editor وشغّل محتوى `supabase/schema.sql`.
3. من Authentication أنشئ مستخدم الإدارة يدوياً (لا تفعّل التسجيل العام).
4. من Project Settings > API انسخ Project URL و anon/publishable key إلى `.env`.
5. لا تضع service_role key في الموقع أو في أي ملف يبدأ بـ VITE_.

## متغيرات البيئة
- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`
- `VITE_WHATSAPP_NUMBER` رقم دولي بدون + أو مسافات (مثال مصر يبدأ بـ 20)
- `VITE_PHONE_NUMBER`
- `VITE_FACEBOOK_URL`
- `VITE_INSTAGRAM_URL`
- `VITE_TIKTOK_URL`

## النشر
- ارفع ملفات المشروع إلى GitHub.
- في Netlify اختر Add new site > Import an existing project.
- اختر مستودع GitHub.
- Build command: `npm run build`
- Publish directory: `dist`
- أضف متغيرات البيئة نفسها في Site configuration > Environment variables.
- بعد النشر، اختبر `/admin` ورفع صورة ومعاينة المعرض.

## ملاحظات قبل الإطلاق العام
- غيّر صور ونصوص النماذج إلى صور حقيقية للورشة.
- أنشئ مستخدم إدارة قوي كلمة المرور ولا تشارك بياناته.
- راجع سياسات RLS قبل إضافة أي جداول أو صلاحيات جديدة.
- إعداد إعادة كتابة SPA في Netlify مطلوب للروابط الداخلية. أضف ملف `public/_redirects` بالمحتوى: `/* /index.html 200`.
