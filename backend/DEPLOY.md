# رفع GiftBox Backend على السيرفر

## المشكلة الحالية

- `https://vukids.com/giftbox-backend` → **404**
- `https://vukids.com/giftbox-backend/public` → **Laravel شغال**

السبب: السيرفر بيفتح مجلد المشروع مباشرة، مش مجلد `public/` اللي Laravel محتاجه.

---

## الحل السريع (ارفعي الملفات دي)

ارفعي على السيرفر في مجلد `giftbox-backend/`:

1. `.htaccess` (في جذر المشروع — جنب `app`, `public`, `vendor`)
2. `index.php` (في جذر المشروع)

بعد الرفع جرّبي:
- `https://vukids.com/giftbox-backend`
- `https://vukids.com/giftbox-backend/api/v1/auth/parent/login` (POST)

---

## إعداد `.env` على السيرفر

```env
APP_ENV=production
APP_DEBUG=false
APP_URL=https://vukids.com/giftbox-backend

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=اسم_قاعدة_البيانات
DB_USERNAME=اسم_المستخدم
DB_PASSWORD=كلمة_المرور
```

ثم على السيرفر (SSH أو Terminal في cPanel):

```bash
cd giftbox-backend
composer install --no-dev --optimize-autoloader
php artisan key:generate
php artisan migrate --force --seed
php artisan config:cache
php artisan route:cache
```

---

## الحل الأفضل (لو تقدري في cPanel)

في **cPanel → Domains / Subdomains**:
- خلّي **Document Root** يشير لـ:
  ```
  /path/to/giftbox-backend/public
  ```

ساعتها الرابط يبقى:
```
https://vukids.com/giftbox-backend
```
والـ API:
```
https://vukids.com/giftbox-backend/api/v1
```

---

## اختبار الـ API

### تسجيل دخول الأب (POST)

```
POST https://vukids.com/giftbox-backend/api/v1/auth/parent/login
Content-Type: application/json

{"email":"parent@giftbox.com","password":"password"}
```

### لو لسه محتاج `/public` في الرابط

استخدمي مؤقتاً:
```
https://vukids.com/giftbox-backend/public/api/v1
```
وعدّلي `APP_URL`:
```env
APP_URL=https://vukids.com/giftbox-backend/public
```

---

## صلاحيات المجلدات

```bash
chmod -R 775 storage bootstrap/cache
chown -R www-data:www-data storage bootstrap/cache
```

(أو المستخدم اللي Apache بيشتغل بيه على السيرفر)

---

## بيانات تجريبية

| الدور | الدخول | كلمة المرور |
|-------|--------|-------------|
| أب | parent@giftbox.com | password |
| بنت | layla | 1234 |
