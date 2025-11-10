echo "📦 Копирование изображений в volume..."

if [ ! -d "bind-mount-images" ]; then
    echo "❌ Директория bind-mount-images не найдена!"
    exit 1
fi

for img in bind-mount-images/*.{jpg,jpeg,png,gif,webp} 2>/dev/null; do
    if [ -f "$img" ]; then
        filename=$(basename "$img")
        echo "📄 Копирую $filename..."
        docker cp "$img" images-viewer-volume:/app/images/
    fi
done

echo "Готово! Обновите страницу http://localhost:5001"

