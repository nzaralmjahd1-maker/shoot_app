# ⚽ تسديدة | SHOOT APP

تطبيق Flutter عربي لمتابعة نتائج كرة القدم المباشرة، تفاصيل المباريات، ترتيب الدوريات، ولوحة إدارة مبنية على Supabase.

## الموجود حالياً
- واجهة عربية واتجاه RTL وثيم داكن.
- شاشة مباريات مباشرة تعتمد على API-Football.
- شاشة تفاصيل المباراة.
- شاشة ترتيب جاهزة للربط ببيانات Supabase.
- تهيئة اختيارية لـ Supabase.
- مخطط قاعدة بيانات وسياسات Row Level Security.
- GitHub Actions لبناء APK ورفع الملف كـ Artifact.

## الإعداد
1. أنشئ مشروعاً في Supabase.
2. افتح SQL Editor وشغّل الملف `supabase/schema.sql`.
3. أضف أسرار المستودع من Settings → Secrets and variables → Actions:
   - `SUPABASE_URL`
   - `SUPABASE_ANON_KEY`
   - `API_FOOTBALL_KEY`
4. شغّل Actions → Build SHOOT APP APK → Run workflow.
5. بعد نجاح البناء، افتح صفحة التشغيل وحمّل Artifact باسم `shoot-app-release`.

## التشغيل محلياً
```bash
flutter pub get
flutter run \
  --dart-define=SUPABASE_URL=YOUR_SUPABASE_URL \
  --dart-define=SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY \
  --dart-define=API_FOOTBALL_KEY=YOUR_API_FOOTBALL_KEY
```

## صلاحيات الإدارة
سياسات SQL تسمح بالقراءة العامة لبيانات المباريات والترتيب، وتقيّد التعديل بحساب موثّق يحمل:
`app_metadata.role = admin`.
لا تضع مفتاح `service_role` داخل تطبيق الهاتف أو مستودع GitHub.

## ملاحظة
لن تظهر بيانات حقيقية قبل إضافة مفاتيح API وتهيئة مشروع Supabase. لوحة الإدارة المتقدمة وأحداث المباريات والتشكيلات تحتاج استكمال ربط واجهاتها بقاعدة البيانات.

**SHOOT APP — كل المباريات في مكان واحد.**
