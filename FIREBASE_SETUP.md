# إعداد Firebase للتطبيق

## المشكلة التي تم حلها
كان التطبيق يعيد التوجيه إلى `https://localhost/login` بعد تسجيل الدخول بجوجل. تم حل هذه المشكلة باستخدام نظام إعادة التوجيه الصحيح.

## الحل المطبق

### 1. استخدام `signInWithRedirect` للجوال
- يتم الكشف تلقائياً عن الأجهزة المحمولة
- استخدام `signInWithRedirect` بدلاً من `signInWithPopup` للجوال
- استخدام `getRedirectResult` لاستقبال نتيجة تسجيل الدخول

### 2. التوجيه التلقائي بعد تسجيل الدخول
- عند نجاح تسجيل الدخول، يتم توجيه المستخدم تلقائياً للصفحة الرئيسية
- استخدام `useNavigate` من React Router

## خطوات إعداد Firebase

### الخطوة 1: إنشاء مشروع Firebase
1. اذهب إلى [Firebase Console](https://console.firebase.google.com/)
2. انقر على "Add project" أو "إضافة مشروع"
3. أدخل اسم المشروع (مثلاً: pink-juice)
4. اتبع الخطوات لإكمال إنشاء المشروع

### الخطوة 2: تفعيل Google Authentication
1. في Firebase Console، اذهب إلى "Authentication"
2. انقر على "Get Started"
3. في تبويب "Sign-in method"
4. فعّل "Google" كمزود للمصادقة
5. أدخل بريد الدعم الإلكتروني

### الخطوة 3: إضافة تطبيق ويب
1. في إعدادات المشروع، انقر على أيقونة الويب (</>)
2. أدخل اسم التطبيق
3. انسخ معلومات التكوين (Config)

### الخطوة 4: إعداد Authorized Domains
في Firebase Console > Authentication > Settings > Authorized domains:

أضف النطاقات التالية:
- `localhost` (للتطوير المحلي)
- نطاق التطبيق على الويب (إذا كان موجوداً)
- `capacitorapp` (للتطبيق المحمول)

### الخطوة 5: تحديث ملف .env
استبدل القيم في ملف `.env` بالقيم من Firebase Config:

```env
VITE_FIREBASE_API_KEY=AIzaSy...
VITE_FIREBASE_AUTH_DOMAIN=your-project.firebaseapp.com
VITE_FIREBASE_PROJECT_ID=your-project-id
VITE_FIREBASE_STORAGE_BUCKET=your-project.appspot.com
VITE_FIREBASE_MESSAGING_SENDER_ID=123456789
VITE_FIREBASE_APP_ID=1:123456789:web:abcdef
```

### الخطوة 6: تشغيل التطبيق
```bash
npm install
npm run dev
```

## البنية المُطبقة

### ملفات المصادقة
- `src/lib/firebase.ts` - تكوين Firebase
- `src/contexts/AuthContext.tsx` - إدارة حالة المصادقة
- `src/pages/Login.tsx` - صفحة تسجيل الدخول
- `src/pages/Home.tsx` - الصفحة الرئيسية (محمية)

### ميزات الحل
1. ✅ كشف تلقائي للجوال/الديسكتوب
2. ✅ استخدام `signInWithRedirect` للجوال
3. ✅ استخدام `signInWithPopup` للديسكتوب
4. ✅ استقبال نتيجة إعادة التوجيه تلقائياً
5. ✅ التوجيه التلقائي للصفحة الرئيسية بعد تسجيل الدخول
6. ✅ حماية الصفحات التي تحتاج مصادقة

## اختبار التطبيق

### على الويب (localhost)
```bash
npm run dev
```
ثم افتح المتصفح على `http://localhost:8080`

### على الجوال (Android)
```bash
npm run build
npx cap sync
npx cap open android
```

## ملاحظات مهمة
- لن تحتاج إلى تعديل URL redirect في Firebase
- النظام يعيد التوجيه تلقائياً للصفحة الرئيسية
- يتم حفظ حالة المستخدم تلقائياً
- التطبيق يعمل على الويب والجوال بنفس الكود
