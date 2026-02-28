# تطبيق بينك جوس - Pink Juice

## نظرة عامة
تطبيق بينك جوس هو تطبيق ويب وموبايل مبني باستخدام React و Vite و Firebase و Capacitor.

## المشكلة التي تم حلها ✅
**المشكلة**: بعد تسجيل الدخول بجوجل، كان التطبيق يعيد التوجيه إلى `https://localhost/login` بدلاً من العودة للتطبيق.

**الحل**: تم إعداد نظام مصادقة متقدم يستخدم:
- `signInWithRedirect` للأجهزة المحمولة
- `signInWithPopup` لأجهزة الكمبيوتر
- إعادة توجيه تلقائية للصفحة الرئيسية بعد تسجيل الدخول

## المميزات

### 1. نظام المصادقة
- تسجيل دخول بواسطة جوجل
- كشف تلقائي للجوال/الكمبيوتر
- إعادة توجيه صحيحة بعد تسجيل الدخول
- حماية الصفحات التي تحتاج مصادقة

### 2. واجهة المستخدم
- تصميم عربي (RTL)
- خط Tajawal
- ألوان زهرية جميلة
- متجاوب مع جميع الشاشات

### 3. التقنيات المستخدمة
- ⚛️ React 18
- ⚡ Vite
- 🔥 Firebase Authentication
- 📱 Capacitor (للموبايل)
- 🎨 Tailwind CSS
- 🧩 shadcn/ui

## التثبيت والتشغيل

### 1. تثبيت المكتبات
```bash
npm install
```

### 2. إعداد Firebase
اتبع التعليمات في ملف `FIREBASE_SETUP.md`

### 3. تشغيل التطبيق (ويب)
```bash
npm run dev
```

### 4. بناء التطبيق للموبايل (Android)
```bash
npm run build
npx cap sync
npx cap open android
```

## بنية المشروع

```
src/
├── components/          # مكونات واجهة المستخدم
│   └── ui/             # مكونات shadcn/ui
│       ├── button.tsx
│       └── card.tsx
├── contexts/           # React Contexts
│   └── AuthContext.tsx # إدارة حالة المصادقة
├── lib/                # مكتبات ووظائف مساعدة
│   ├── firebase.ts     # تكوين Firebase
│   └── utils.ts        # وظائف مساعدة
├── pages/              # صفحات التطبيق
│   ├── Login.tsx       # صفحة تسجيل الدخول
│   └── Home.tsx        # الصفحة الرئيسية
├── App.tsx             # المكون الرئيسي
├── main.tsx            # نقطة دخول التطبيق
└── index.css           # ملف الأنماط
```

## كيف يعمل نظام المصادقة

### 1. التسجيل الدخول
```typescript
// في AuthContext.tsx
const signInWithGoogle = async () => {
  const isMobile = /Android|iPhone|iPad/i.test(navigator.userAgent);

  if (isMobile) {
    // للجوال: استخدام redirect
    await signInWithRedirect(auth, googleProvider);
  } else {
    // للكمبيوتر: استخدام popup
    await signInWithPopup(auth, googleProvider);
  }
};
```

### 2. استقبال نتيجة تسجيل الدخول
```typescript
// في AuthContext.tsx - useEffect
getRedirectResult(auth)
  .then((result) => {
    if (result) {
      console.log('تم تسجيل الدخول بنجاح:', result.user);
      // سيتم التوجيه تلقائياً للصفحة الرئيسية
    }
  });
```

### 3. حماية الصفحات
```typescript
// في App.tsx
<Route
  path="/"
  element={
    <ProtectedRoute>
      <Home />
    </ProtectedRoute>
  }
/>
```

## الملفات المهمة

### `.env`
يحتوي على إعدادات Firebase (انظر `.env.example` للتفاصيل)

### `FIREBASE_SETUP.md`
دليل شامل لإعداد Firebase

### `capacitor.config.ts`
إعدادات Capacitor للتطبيق المحمول

## استكشاف الأخطاء

### المشكلة: لا يعمل تسجيل الدخول
**الحل**: تأكد من:
1. إضافة جميع قيم Firebase في `.env`
2. تفعيل Google Authentication في Firebase Console
3. إضافة النطاقات المصرح بها في Firebase

### المشكلة: يعيد التوجيه لـ localhost/login
**الحل**: هذه المشكلة تم حلها في الكود الحالي. تأكد من استخدام آخر إصدار.

### المشكلة: لا يعمل التطبيق على الجوال
**الحل**: تأكد من:
1. تشغيل `npm run build` قبل `npx cap sync`
2. إضافة `capacitorapp` في Authorized Domains في Firebase

## المساهمة
هذا التطبيق تم بناؤه باستخدام Lovable.

## الترخيص
جميع الحقوق محفوظة لصاحب التطبيق.
