# Project Information

## Intelligent Traffic Light Control System

**Developed by:**
- Aditya Jassal
- Akshita Pathania
- Ankita Mankotia
- Akshit Kumar

---

## Project Overview

This is a complete, real-time intelligent traffic management system that uses computer vision and AI to automatically control traffic lights at intersections based on:
- Real-time vehicle counts per lane
- Emergency vehicle detection
- Adaptive timing algorithms
- Manual operator override capability

---

## Key Features Implemented

✅ **Multi-Lane Camera Handling**
- RTSP/IP camera stream support
- Video file upload for demo/testing
- Real-time video feed display per lane

✅ **Vehicle Detection & Counting**
- YOLOv8 integration for accurate vehicle detection
- Real-time bounding box visualization
- Vehicle counting (cars, trucks, buses, motorcycles)
- Live count updates on dashboard

✅ **Adaptive Traffic Light Control**
- Dynamic green light duration based on vehicle count
- Intelligent lane prioritization
- Automatic signal cycling (Green → Yellow → Red)
- Configurable timing parameters

✅ **Emergency Vehicle Detection**
- Color-based detection (red/blue flashing lights)
- Automatic priority switching
- All-lane coordination for emergency passage
- Automatic restoration after emergency

✅ **Modern Web Dashboard**
- React-based responsive UI
- Real-time updates (1-second polling)
- Multi-lane visualization
- Statistics panel
- Manual control interface
- Video upload/stream management

✅ **RESTful API**
- Health check endpoint
- Video upload/stream endpoints
- Traffic state management
- Manual override controls
- Statistics endpoints

---

## Technical Architecture

### Backend Architecture
```
Flask Server (app.py)
├── Video Processing (process_video_feed)
│   ├── OpenCV frame capture
│   ├── Vehicle Detection (YOLOv8)
│   └── Emergency Detection (Color analysis)
├── Traffic Control Loop (Background Thread)
│   ├── Adaptive timing algorithm
│   ├── Signal state management
│   └── Lane prioritization
└── REST API Endpoints
    ├── Video management
    ├── Traffic control
    └── Statistics
```

### Frontend Architecture
```
React App
├── App.js (Main container)
├── Header (Connection status)
├── Dashboard
│   ├── LaneCard (per lane)
│   │   ├── Video feed display
│   │   ├── Vehicle count
│   │   ├── Signal indicator
│   │   └── Upload/stream controls
│   └── ControlPanel
│       ├── System statistics
│       ├── Manual override
│       └── Lane status grid
└── Services (API communication)
```

---

## File Structure

```
intelligent-traffic-control/
│
├── backend/
│   ├── app.py                    # Main Flask server
│   ├── vehicle_detector.py      # YOLOv8 vehicle detection
│   ├── emergency_detector.py    # Emergency vehicle detection
│   ├── traffic_controller.py    # Traffic control logic
│   ├── requirements.txt          # Python dependencies
│   ├── uploads/                 # Uploaded video storage
│   └── models/                  # YOLO model storage
│
├── frontend/
│   ├── src/
│   │   ├── App.js              # Main React component
│   │   ├── components/
│   │   │   ├── Dashboard.js   # Dashboard layout
│   │   │   ├── LaneCard.js    # Individual lane display
│   │   │   ├── ControlPanel.js # Control interface
│   │   │   └── Header.js      # App header
│   │   └── index.js           # React entry point
│   ├── public/
│   └── package.json           # Node dependencies
│
├── README.md                  # Complete documentation
├── SETUP_GUIDE.md            # Quick setup instructions
├── DEMO_INSTRUCTIONS.md      # Demo/testing guide
├── PROJECT_INFO.md           # This file
├── setup.bat                 # Windows setup script
├── start_backend.bat        # Backend launcher
└── start_frontend.bat       # Frontend launcher
```

---

## Technology Stack

### Backend
- **Python 3.8+**
- **Flask 3.0.0** - Web framework
- **OpenCV 4.8+** - Video processing
- **YOLOv8 (Ultralytics)** - Object detection
- **PyTorch** - Deep learning framework
- **NumPy** - Numerical operations

### Frontend
- **React 18** - UI framework
- **Axios** - HTTP client
- **CSS3** - Styling
- **JavaScript/ES6+** - Programming language

---

## How It Works

### 1. Video Input Processing
- System receives video feeds (uploaded files or RTSP streams)
- OpenCV captures frames from each lane
- Every 5th frame is processed for performance

### 2. Vehicle Detection
- YOLOv8 model analyzes each frame
- Detects vehicles (cars, trucks, buses, motorcycles)
- Counts vehicles per lane
- Draws bounding boxes on video feed

### 3. Emergency Detection
- Color analysis detects red/blue flashing lights
- Pattern recognition for emergency light characteristics
- Triggers priority mode when detected

### 4. Adaptive Control Algorithm
- Calculates green time: `base_time + (vehicle_count × 2)`
- Finds lane with most vehicles
- Cycles through lanes giving priority to busiest lanes
- Early switching if other lane has 3+ more vehicles

### 5. Signal Management
- Green → Yellow (after calculated green time)
- Yellow → Red (after 3 seconds)
- Red → Green (next prioritized lane)
- Emergency mode: Emergency lane → Green, others → Red

### 6. Real-time Updates
- Backend updates states every frame processing
- Control loop checks every 0.5 seconds
- Frontend polls API every 1 second
- Dashboard displays live information

---

## Configuration Options

### Traffic Timing (traffic_controller.py)
```python
min_green_time = 10      # Minimum green duration (seconds)
max_green_time = 60      # Maximum green duration (seconds)
yellow_time = 3          # Yellow light duration
base_green_time = 20     # Base time with no vehicles
```

### Detection Sensitivity (vehicle_detector.py)
```python
conf=0.25                # YOLO confidence threshold
```

### Emergency Detection (emergency_detector.py)
```python
min_area = 100          # Minimum area for emergency lights
```

---

## API Endpoints

### Health & Status
- `GET /api/health` - Server health check

### Video Management
- `POST /api/upload` - Upload video file
- `POST /api/stream/connect` - Connect RTSP stream
- `GET /api/stream/<lane_id>` - Stream video feed (MJPEG)

### Traffic Control
- `GET /api/traffic/state` - Get all traffic states
- `POST /api/traffic/manual` - Manual override
- `POST /api/traffic/manual/reset` - Reset override
- `GET /api/traffic/stats` - Get statistics

---

## Performance Considerations

- **Frame Processing**: Every 5th frame processed for efficiency
- **Threading**: Separate threads for each lane video processing
- **Background Control**: Traffic control runs in background thread
- **Caching**: Frames cached for streaming
- **GPU Support**: Automatic GPU detection and usage if available

---

## Limitations & Future Improvements

### Current Limitations
- Emergency detection relies on color patterns (may have false positives)
- Vehicle counting doesn't track individual vehicles across frames
- No pedestrian detection
- No weather-based adjustments

### Future Enhancements
- Vehicle tracking across frames
- Pedestrian detection and crosswalk control
- Weather/visibility adjustments
- Historical pattern learning
- Multi-intersection coordination
- Mobile app interface
- Advanced emergency vehicle classification

---

## Testing Checklist

- [x] Backend starts successfully
- [x] Frontend starts successfully
- [x] Video upload works
- [x] RTSP stream connection works
- [x] Vehicle detection works
- [x] Vehicle counting updates
- [x] Traffic light adaptive control works
- [x] Emergency detection triggers
- [x] Manual override works
- [x] Real-time updates display
- [x] Multi-lane coordination works
- [x] API endpoints respond correctly

---

## Credits

**Development Team:**
- Aditya Jassal
- Akshita Pathania
- Ankita Mankotia
- Akshit Kumar

**Technologies Used:**
- Ultralytics YOLOv8
- OpenCV
- React
- Flask
- PyTorch

---

## License

This project is developed as an academic/educational project.

---

**Last Updated:** January 2025

