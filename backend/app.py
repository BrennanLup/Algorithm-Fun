from flask import Flask, request, jsonify, send_file
from flask_cors import CORS
import os
import json
import uuid
from video_processor import VideoProcessor

app = Flask(__name__)
CORS(app)

UPLOAD_FOLDER = 'uploads'
RESULTS_FOLDER = 'results'
os.makedirs(UPLOAD_FOLDER, exist_ok=True)
os.makedirs(RESULTS_FOLDER, exist_ok=True)

processor = VideoProcessor(UPLOAD_FOLDER, RESULTS_FOLDER)

@app.route('/api/health', methods=['GET'])
def health_check():
    return jsonify({'status': 'ok'})

@app.route('/api/process-url', methods=['POST'])
def process_url():
    """Process a video from URL (YouTube, TikTok, Instagram)"""
    try:
        data = request.json
        url = data.get('url')
        
        if not url:
            return jsonify({'error': 'URL is required'}), 400
        
        job_id = str(uuid.uuid4())
        
        # Download video
        video_path = processor.download_video(url, job_id)
        
        # Analyze video
        result = processor.analyze_video(video_path, job_id)
        
        return jsonify({
            'job_id': job_id,
            'result': result
        })
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/api/process-upload', methods=['POST'])
def process_upload():
    """Process an uploaded video file"""
    try:
        if 'video' not in request.files:
            return jsonify({'error': 'No video file provided'}), 400
        
        file = request.files['video']
        if file.filename == '':
            return jsonify({'error': 'No file selected'}), 400
        
        job_id = str(uuid.uuid4())
        
        # Save uploaded file
        video_path = os.path.join(UPLOAD_FOLDER, f"{job_id}_{file.filename}")
        file.save(video_path)
        
        # Analyze video
        result = processor.analyze_video(video_path, job_id)
        
        return jsonify({
            'job_id': job_id,
            'result': result
        })
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/api/results/<job_id>', methods=['GET'])
def get_results(job_id):
    """Get analysis results for a job"""
    try:
        results_path = os.path.join(RESULTS_FOLDER, f"{job_id}.json")
        
        if not os.path.exists(results_path):
            return jsonify({'error': 'Results not found'}), 404
        
        with open(results_path, 'r') as f:
            results = json.load(f)
        
        return jsonify(results)
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/api/thumbnail/<job_id>/<int:shot_index>', methods=['GET'])
def get_thumbnail(job_id, shot_index):
    """Get thumbnail for a specific shot"""
    try:
        thumbnail_path = os.path.join(RESULTS_FOLDER, job_id, 'thumbnails', f'shot_{shot_index}.jpg')
        
        if not os.path.exists(thumbnail_path):
            return jsonify({'error': 'Thumbnail not found'}), 404
        
        return send_file(thumbnail_path, mimetype='image/jpeg')
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
