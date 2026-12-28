#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
OUT="README.md"
TMP="$(mktemp)"

generate_map() {
  echo "# خريطة المشروع — حكم - 7akam"
  echo
  echo "> هذا الملف يشرح ملفات ومجلدات المشروع. يتم تحديث قسم الخريطة تلقائياً عبر السكربت."
  echo
  echo "## تحديث الخريطة تلقائياً"
  echo
  echo '```bash'
  echo "bash scripts/update-project-map.sh"
  echo '```'
  echo
  echo "## الخريطة"
  echo
  echo "<!-- MAP:START -->"
  echo '```text'
  # tree-like listing, excluding .git
  find . -not -path '*/.git/*' -not -path '*/.git' | sed 's|^\./||' | sort | awk -F/ '
  {
    depth = NF - 1
    indent = ""
    for (i=0; i<depth; i++) indent = indent "  "
    name = $NF
    if (NR==1 && name==".") next
    printf "%s%s%s\n", indent, name, ($0 ~ /\/$/ ? "" : "")
  }'
  echo '```'
  echo "<!-- MAP:END -->"
  echo
  echo "## وصف الملفات"
  echo
  echo "| المسار | النوع | الوصف |"
  echo "|---|---|---|"
  echo "| \`index.html\` | تطبيق | ملف التطبيق الكامل (HTML + CSS + JS) ويحتوي الواجهة، المنطق، بنك الأسئلة، وشاشة الإطلاق. |"
  echo "| \`manifest.webmanifest\` | PWA | تعريف التطبيق للتثبيت (الاسم، الأيقونات، اللون، وضع standalone). |"
  echo "| \`sw.js\` | PWA | Service Worker للتخزين المؤقت والعمل دون إنترنت بعد أول تحميل. |"
  echo "| \`icons/\` | أصول | أيقونات التطبيق (192/512/maskable) وشعار شاشة الإطلاق \`splash-logo.png\`. |"
  echo "| \`fonts/\` | أصول | خطوط Tajawal وRusso One محلية (woff2) مع \`fonts.css\`. |"
  echo "| \`scripts/update-project-map.sh\` | أداة | يعيد توليد هذا الملف وتحديث قسم الخريطة تلقائياً. |"
  echo "| \`Backup/\` | نسخ احتياطي | أرشيفات النسخ الاحتياطية + دليل النسخ الاحتياطي. |"
  echo "| \`Backup/دليل النسخ الاحتياطية.md\` | توثيق | قواعد إنشاء واستعادة النسخ الاحتياطية. |"
  echo "| \`README-APP.md\` | توثيق | تعريف اللعبة ووصفها (للمتجر/العرض). |"
  echo "| \`.antigem/\` | محلي | إعدادات تشغيل محلية خاصة ببيئة AntiGem (غير مطلوب للتطبيق). |"
}

generate_map > "$OUT"
echo "Updated $OUT"
