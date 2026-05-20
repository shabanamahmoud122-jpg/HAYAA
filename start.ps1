# تشغيل مشروع متجر حياء
# المتطلبات: Node.js مثبت على جهازك

Write-Host "=== تشغيل متجر حياء ===" -ForegroundColor Cyan
Write-Host ""

# Check if Node.js is installed
try {
  $nodeVersion = node --version
  Write-Host "✅ Node.js مثبت: $nodeVersion" -ForegroundColor Green
} catch {
  Write-Host "❌ Node.js غير مثبت. برجاء تثبيت Node.js من https://nodejs.org" -ForegroundColor Red
  exit 1
}

# Install http-server if not present
$hs = Get-Command http-server -ErrorAction SilentlyContinue
if (-not $hs) {
  Write-Host "📦 جاري تثبيت http-server..." -ForegroundColor Yellow
  npm install -g http-server
}

Write-Host ""
Write-Host "🚀 جاري تشغيل السيرفر..." -ForegroundColor Green
Write-Host ""
Write-Host "📍 الموقع الرئيسي: http://localhost:8080" -ForegroundColor White
Write-Host "📍 لوحة التحكم: http://localhost:8080/admin/" -ForegroundColor White
Write-Host "📍 تتبع الطلبات: http://localhost:8080/orders/" -ForegroundColor White
Write-Host ""
Write-Host "🔑 بيانات دخول لوحة التحكم:" -ForegroundColor Yellow
Write-Host "   اسم المستخدم: admin" -ForegroundColor Yellow
Write-Host "   كلمة المرور: admin123" -ForegroundColor Yellow
Write-Host ""
Write-Host "⚠️  لا تغلق هذه النافذة أثناء تشغيل الموقع" -ForegroundColor Red
Write-Host ""

# Start server
http-server -p 8080 -o
