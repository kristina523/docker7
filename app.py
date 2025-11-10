from flask import Flask, render_template, send_from_directory, jsonify
import os

app = Flask(__name__)

IMAGES_DIR = '/app/images'

@app.route('/')
def index():
    """Главная страница с информацией о приложении"""
    return render_template('index.html')

@app.route('/images')
def list_images():
    """API endpoint для получения списка изображений"""
    try:
        images = []
        if os.path.exists(IMAGES_DIR):
            for filename in os.listdir(IMAGES_DIR):
                if filename.lower().endswith(('.png', '.jpg', '.jpeg', '.gif', '.webp', '.svg')):
                    images.append(filename)
        return jsonify({'images': sorted(images)})
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/image/<filename>')
def get_image(filename):
    """Отдача изображений"""
    try:
        response = send_from_directory(IMAGES_DIR, filename)
        if filename.lower().endswith('.svg'):
            response.headers['Content-Type'] = 'image/svg+xml'
        return response
    except Exception as e:
        return jsonify({'error': str(e)}), 404

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)

