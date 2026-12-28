# خريطة المشروع — حكم - 7akam

> هذا الملف يشرح ملفات ومجلدات المشروع. يتم تحديث قسم الخريطة تلقائياً عبر السكربت.

## تحديث الخريطة تلقائياً

```bash
bash scripts/update-project-map.sh
```

## الخريطة

<!-- MAP:START -->
```text
.antigem
  run.json
Backup
  12-29 1:19 AM.tar.gz
  دليل النسخ الاحتياطية.md
README-APP.md
README.md
fonts
  RussoOne-400-cyrillic.woff2
  RussoOne-400-latin-ext.woff2
  RussoOne-400-latin.woff2
  Tajawal-400-arabic.woff2
  Tajawal-400-latin.woff2
  Tajawal-500-arabic.woff2
  Tajawal-500-latin.woff2
  Tajawal-700-arabic.woff2
  Tajawal-700-latin.woff2
  Tajawal-800-arabic.woff2
  Tajawal-800-latin.woff2
  Tajawal-900-arabic.woff2
  Tajawal-900-latin.woff2
  fonts.css
icons
  icon-192.png
  icon-512.png
  icon-maskable-512.png
  splash-logo.png
index.html
manifest.webmanifest
scripts
  update-project-map.sh
sw.js
```
<!-- MAP:END -->

## وصف الملفات

| المسار | النوع | الوصف |
|---|---|---|
| `index.html` | تطبيق | ملف التطبيق الكامل (HTML + CSS + JS) ويحتوي الواجهة، المنطق، بنك الأسئلة، وشاشة الإطلاق. |
| `manifest.webmanifest` | PWA | تعريف التطبيق للتثبيت (الاسم، الأيقونات، اللون، وضع standalone). |
| `sw.js` | PWA | Service Worker للتخزين المؤقت والعمل دون إنترنت بعد أول تحميل. |
| `icons/` | أصول | أيقونات التطبيق (192/512/maskable) وشعار شاشة الإطلاق `splash-logo.png`. |
| `fonts/` | أصول | خطوط Tajawal وRusso One محلية (woff2) مع `fonts.css`. |
| `scripts/update-project-map.sh` | أداة | يعيد توليد هذا الملف وتحديث قسم الخريطة تلقائياً. |
| `Backup/` | نسخ احتياطي | أرشيفات النسخ الاحتياطية + دليل النسخ الاحتياطي. |
| `Backup/دليل النسخ الاحتياطية.md` | توثيق | قواعد إنشاء واستعادة النسخ الاحتياطية. |
| `README-APP.md` | توثيق | تعريف اللعبة ووصفها (للمتجر/العرض). |
| `.antigem/` | محلي | إعدادات تشغيل محلية خاصة ببيئة AntiGem (غير مطلوب للتطبيق). |
