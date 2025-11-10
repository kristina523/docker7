"""
Скрипт для создания тестовых изображений
"""
from PIL import Image, ImageDraw, ImageFont
import os

def create_test_image(filename, text, color, size=(400, 300)):
    """Создает тестовое изображение с текстом"""
    img = Image.new('RGB', size, color='white')
    draw = ImageDraw.Draw(img)
    
    draw.rectangle([50, 50, size[0]-50, size[1]-50], fill=color, outline='black', width=3)
    
    try:
        font = ImageFont.truetype("arial.ttf", 40)
    except:
        try:
            font = ImageFont.truetype("C:/Windows/Fonts/arial.ttf", 40)
        except:
            font = ImageFont.load_default()
    
    bbox = draw.textbbox((0, 0), text, font=font)
    text_width = bbox[2] - bbox[0]
    text_height = bbox[3] - bbox[1]
    
    x = (size[0] - text_width) // 2
    y = (size[1] - text_height) // 2
    
    draw.text((x, y), text, fill='white', font=font)
    
    img.save(filename)
    print(f"Создано изображение: {filename}")

def main():
    os.makedirs('bind-mount-images', exist_ok=True)
    
    images = [
        ('bind-mount-images/image1.jpg', 'Image 1', (255, 100, 100)),
        ('bind-mount-images/image2.jpg', 'Image 2', (100, 255, 100)),
        ('bind-mount-images/image3.jpg', 'Image 3', (100, 100, 255)),
    ]
    
    for filename, text, color in images:
        create_test_image(filename, text, color)
    
    print("\n✅ Тестовые изображения созданы в директории bind-mount-images/")
    print("💡 Вы можете добавить свои изображения в эту директорию")

if __name__ == '__main__':
    try:
        from PIL import Image, ImageDraw, ImageFont
        main()
    except ImportError:
        print("⚠️  Pillow не установлен. Устанавливаю...")
        import subprocess
        subprocess.check_call(['pip', 'install', 'Pillow'])
        from PIL import Image, ImageDraw, ImageFont
        main()

