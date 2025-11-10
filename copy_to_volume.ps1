
Write-Host "📦 Копирование изображений в volume..." -ForegroundColor Cyan

if (-not (Test-Path "bind-mount-images")) {
    Write-Host "❌ Директория bind-mount-images не найдена!" -ForegroundColor Red
    exit 1
}

$images = Get-ChildItem -Path "bind-mount-images" -Include *.jpg,*.jpeg,*.png,*.gif,*.webp -File

if ($images.Count -eq 0) {
    Write-Host "⚠️  Изображения не найдены в bind-mount-images/" -ForegroundColor Yellow
    exit 0
}

foreach ($img in $images) {
    Write-Host "📄 Копирую $($img.Name)..." -ForegroundColor Green
    docker cp $img.FullName "images-viewer-volume:/app/images/"
}

Write-Host "✅ Готово! Обновите страницу http://localhost:5001" -ForegroundColor Green

