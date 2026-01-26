# 🚦 Intelligent Traffic Light Control System

A comprehensive real-time traffic management system that uses computer vision and AI to intelligently control traffic lights at intersections based on vehicle density and emergency situations.

**Developed by:** Aditya Jassal, Akshita Pathania, Ankita Mankotia, Akshit Kumar

---

## 🌟 Features

### 1. Multi-Lane Camera Handling
- **Live RTSP/IP Camera Streams**: Connect to real-time camera feeds from multiple lanes
- **Video Upload Support**: Upload recorded videos for each lane for demonstration purposes
- **Real-time Video Display**: View all lane feeds simultaneously on the web dashboard

### 2. Vehicle Counting with Computer Vision
- **YOLOv8 Integration**: Uses state-of-the-art YOLO (You Only Look Once) object detection model
- **Real-time Detection**: Detects and counts vehicles (cars, trucks, buses, motorcycles) in real-time
- **Live Updates**: Vehicle counts update dynamically on the dashboard per lane
- **Visual Highlighting**: Detected vehicles are highlighted with bounding boxes

### 3. Adaptive Traffic Light Timing
- **Dynamic Green Light Duration**: Automatically adjusts green light time based on vehicle count
- **Intelligent Scheduling**: Lanes with more vehicles receive longer green times
- **Real-time Adaptation**: System continuously adapts as traffic patterns change
- **Configurable Parameters**: Minimum/maximum green times, yellow light duration customizable

### 4. Emergency Vehicle Detection & Priority
- **Color-based Detection**: Detects emergency vehicles using red/blue light patterns
- **Automatic Priority Control**: Immediately switches emergency lane to green, others to red
- **Fast Passage**: Ensures emergency vehicles get clear passage through intersection
- **Automatic Restoration**: Returns to adaptive control after emergency vehicle passes

### 5. User Interface
- **Modern React Dashboard**: Beautiful, responsive web interface
- **Multi-lane Visualization**: See all lanes, their vehicle counts, and signal states simultaneously
- **Manual Override**: Operators can manually control traffic lights when needed
- **Real-time Statistics**: View total vehicles, active lanes, emergency status
- **Video Upload Interface**: Easy drag-and-drop or click-to-upload for demo videos
- **Stream Management**: Connect to RTSP streams directly from the interface

---

## 🛠️ Technical Stack

### Backend
- **Python 3.8+**
- **Flask**: RESTful API server
- **OpenCV**: Video processing and frame capture
- **YOLOv8 (Ultralytics)**: Real-time object detection
- **PyTorch**: Deep learning framework
- **Threading**: Multi-threaded video processing

### Frontend
- **React 18**: Modern UI framework
- **Axios**: HTTP client for API communication
- **CSS3**: Responsive design with modern styling

---

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

1. **Python 3.8 or higher**
   ```bash
   python --version
   ```

2. **Node.js 16+ and npm**
   ```bash
   node --version
   npm --version
   ```

3. **Git** (optional, for cloning)

---

## 🚀 Installation & Setup

### Step 1: Clone/Download the Project

If you have the project files, navigate to the project directory:
```bash
cd intelligent-traffic-control
```

### Step 2: Backend Setup

1. **Navigate to backend directory:**
   ```bash
   cd backend
   ```

2. **Create a virtual environment (recommended):**
   ```bash
   python -m venv venv
   
   # On Windows:
   venv\Scripts\activate
   
   # On macOS/Linux:
   source venv/bin/activate
   ```

3. **Install Python dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

4. **Download YOLO model (if not already present):**
   The system will automatically download `yolov8n.pt` on first run, or you can download it manually from the Ultralytics repository.

### Step 3: Frontend Setup

1. **Navigate to frontend directory:**
   ```bash
   cd ../frontend
   ```

2. **Install Node.js dependencies:**
   ```bash
   npm install
   ```

---

## 🎮 Running the Application

### Start the Backend Server

1. **Activate virtual environment (if using one):**
   ```bash
   cd backend
   venv\Scripts\activate  # Windows
   # or
   source venv/bin/activate  # macOS/Linux
   ```

2. **Run the Flask server:**
   ```bash
   python app.py
   ```

   You should see:
   ```
   ============================================================
   Intelligent Traffic Light Control System
   Developed by: Aditya Jassal, Akshita Pathania, Ankita Mankotia, Akshit Kumar
   ============================================================
   
   Server starting on http://localhost:5000
   API endpoints available at http://localhost:5000/api
   ```

### Start the Frontend Development Server

1. **Open a new terminal and navigate to frontend:**
   ```bash
   cd frontend
   ```

2. **Start the React app:**
   ```bash
   npm start
   ```

   The app will open automatically at `http://localhost:3000`

---

## 📹 Demo Instructions

### Option 1: Using Uploaded Videos (Recommended for Demo)

1. **Prepare Video Files:**
   - Record or download traffic videos for each lane
   - Supported formats: `.mp4`, `.avi`, `.mov`, `.mkv`, `.webm`
   - Videos should show traffic from an overhead perspective (like intersection cameras)

2. **Upload Videos:**
   - Open the dashboard at `http://localhost:3000`
   - For each lane card, click "📁 Upload Video"
   - Select your video file
   - The system will start processing immediately

3. **Observe Traffic Control:**
   - Watch vehicle counts update in real-time
   - See how traffic lights adapt based on vehicle density
   - Monitor the adaptive timing changes

### Option 2: Using RTSP Camera Streams

1. **Obtain RTSP Stream URLs:**
   - Format: `rtsp://username:password@ip_address:port/stream_path`
   - Example: `rtsp://admin:password123@192.168.1.100:554/stream1`

2. **Connect Streams:**
   - In each lane card, enter the RTSP URL in the stream input field
   - Click "📡 Connect Stream"
   - The system will start processing the live feed

### Testing Emergency Detection

1. **Upload a video with emergency vehicles** (ambulance, fire truck, police car)
2. **Or use a video editing tool** to add red/blue flashing lights
3. **The system will automatically detect** and switch the lane to green

---

## 🎛️ Using Manual Override

1. **Navigate to Control Panel** at the bottom of the dashboard
2. **Select a lane** from the dropdown
3. **Choose a signal** (Red, Yellow, Green)
4. **Click "Apply Manual Control"**
5. **To return to adaptive mode**, click "Reset to Adaptive"

---

## 📡 API Endpoints

### Health Check
- **GET** `/api/health` - Check if backend is running

### Video Management
- **POST** `/api/upload` - Upload video file for a lane
  - Body: `FormData` with `file` and `laneId`
- **POST** `/api/stream/connect` - Connect RTSP stream
  - Body: `{"laneId": "lane_1", "streamUrl": "rtsp://..."}`
- **GET** `/api/stream/<lane_id>` - Stream video feed (MJPEG)

### Traffic Control
- **GET** `/api/traffic/state` - Get current traffic states
- **POST** `/api/traffic/manual` - Manual override
  - Body: `{"laneId": "lane_1", "signal": "green"}`
- **POST** `/api/traffic/manual/reset` - Reset manual override
- **GET** `/api/traffic/stats` - Get traffic statistics

---

## 🔧 Configuration

### Adjusting Traffic Light Timing

Edit `backend/traffic_controller.py`:
```python
self.min_green_time = 10   # Minimum green duration (seconds)
self.max_green_time = 60   # Maximum green duration (seconds)
self.yellow_time = 3       # Yellow light duration
self.base_green_time = 20  # Base time when no vehicles
```

### Adjusting Detection Sensitivity

Edit `backend/vehicle_detector.py`:
```python
results = self.model(frame, verbose=False, conf=0.25)  # Confidence threshold
```

### Emergency Detection Sensitivity

Edit `backend/emergency_detector.py`:
```python
min_area = 100  # Minimum area for emergency light detection
```

---

## 📁 Project Structure

```
intelligent-traffic-control/
├── backend/
│   ├── app.py                 # Main Flask server
│   ├── vehicle_detector.py    # YOLO vehicle detection
│   ├── emergency_detector.py  # Emergency vehicle detection
│   ├── traffic_controller.py  # Adaptive traffic control logic
│   ├── requirements.txt       # Python dependencies
│   ├── uploads/              # Uploaded video storage
│   └── models/               # YOLO model storage
├── frontend/
│   ├── src/
│   │   ├── App.js            # Main React app
│   │   ├── components/
│   │   │   ├── Dashboard.js
│   │   │   ├── LaneCard.js
│   │   │   ├── ControlPanel.js
│   │   │   └── Header.js
│   │   └── index.js
│   ├── public/
│   └── package.json
└── README.md
```

---

## 🐛 Troubleshooting

### Backend Issues

**Problem:** `ModuleNotFoundError: No module named 'ultralytics'`
- **Solution:** Install dependencies: `pip install -r requirements.txt`

**Problem:** `CUDA out of memory`
- **Solution:** The system will automatically use CPU if GPU is unavailable

**Problem:** Videos not processing
- **Solution:** Check file format is supported (.mp4, .avi, etc.) and file size < 500MB

### Frontend Issues

**Problem:** Cannot connect to backend
- **Solution:** Ensure backend is running on `http://localhost:5000`

**Problem:** Videos not displaying
- **Solution:** Check browser console for errors, ensure CORS is enabled

### Detection Issues

**Problem:** Vehicles not being detected
- **Solution:** Ensure videos show clear overhead view of traffic, adjust confidence threshold

**Problem:** Too many false positives
- **Solution:** Increase confidence threshold in `vehicle_detector.py`

---

## 🎓 How It Works

1. **Video Input**: System receives video feeds (live or uploaded) for each lane
2. **Frame Processing**: Every 5th frame is analyzed using YOLOv8 for vehicle detection
3. **Vehicle Counting**: Detected vehicles are counted and tracked per lane
4. **Adaptive Timing**: Traffic controller calculates optimal green light duration based on vehicle count
5. **Emergency Detection**: Color analysis detects emergency vehicles (red/blue lights)
6. **Signal Control**: Traffic lights are updated based on adaptive algorithm or emergency priority
7. **Real-time Updates**: Dashboard displays all information with live updates

---

## 🔮 Future Enhancements

- [ ] Pedestrian detection and crossing signal control
- [ ] Weather-based timing adjustments
- [ ] Historical traffic pattern analysis
- [ ] Machine learning for predictive timing
- [ ] Integration with city traffic management systems
- [ ] Mobile app for remote monitoring
- [ ] Advanced emergency vehicle classification
- [ ] Multi-intersection coordination

---

## 📝 License

This project is developed as an academic/educational project by:
- **Aditya Jassal**
- **Akshita Pathania**
- **Ankita Mankotia**
- **Akshit Kumar**

---

## 🙏 Acknowledgments

- **Ultralytics** for YOLOv8 model
- **OpenCV** for video processing capabilities
- **React Team** for the excellent framework
- **Flask** for lightweight backend framework

---

## 📧 Support

For issues, questions, or contributions, please refer to the project repository or contact the development team.

---

**Happy Traffic Management! 🚦🚗**

