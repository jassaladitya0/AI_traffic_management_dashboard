# Quick Setup Guide

## Fast Start (5 minutes)

### 1. Install Python Dependencies
```bash
cd backend
pip install -r requirements.txt
```

### 2. Install Node.js Dependencies
```bash
cd ../frontend
npm install
```

### 3. Run Backend (Terminal 1)
```bash
cd backend
python app.py
```

### 4. Run Frontend (Terminal 2)
```bash
cd frontend
npm start
```

### 5. Access Dashboard
Open browser: `http://localhost:3000`

## Testing Without Cameras

1. **Download sample traffic videos** (MP4 format recommended)
2. **Click "Upload Video"** on any lane card
3. **Select your video file**
4. **Watch real-time vehicle detection and adaptive traffic control!**

## Sample RTSP URLs for Testing

If you have IP cameras, use these formats:
- `rtsp://admin:password@192.168.1.100:554/stream1`
- `rtsp://user:pass@camera_ip:554/h264`

## Troubleshooting

- **Backend won't start**: Check Python version (3.8+)
- **Frontend won't start**: Check Node.js version (16+)
- **No video**: Upload a video file first or connect RTSP stream
- **No detections**: Ensure video has clear overhead view of traffic

For detailed information, see README.md

