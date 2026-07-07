# GiftBox

تطبيق Flutter لإدارة مكافآت الأطفال (حساب أب + حساب طفل) مع باك اند Laravel.

## هيكل المشروع

| المجلد | الوصف |
|--------|--------|
| `lib/` | كود تطبيق Flutter |
| `android/`, `ios/` | إعدادات المنصات |
| `backend/` | API Laravel (يُرفع على السيرفر منفصل) |

## تشغيل التطبيق

```bash
flutter pub get
flutter run
```

عدّلي رابط الـ API في `lib/core/api_config.dart` إن لزم.

## تشغيل الباك اند (محلياً)

```bash
cd backend
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate --seed
php artisan serve
```

## ملاحظات

- ملفات `.env` و `firebase-service-account.json` **لا تُرفع** على GitHub لأسباب أمنية.
- مجلد `backend/vendor` يُنشأ بـ `composer install` ولا يُرفع.
- مجلد `deploy/` (APK وملفات النشر) مستبعد من المستودع.
