# Demo Instructions

## Quick Demo Guide

This guide will help you quickly demonstrate the Intelligent Traffic Light Control System.

---

## Step 1: Setup (One-time)

1. **Run setup script:**
   ```bash
   setup.bat
   ```
   Or manually:
   ```bash
   cd backend
   pip install -r requirements.txt
   cd ../frontend
   npm install
   ```

---

## Step 2: Start the System

### Terminal 1 - Backend
```bash
start_backend.bat
```
Or:
```bash
cd backend
python app.py
```

You should see:
```
============================================================
Intelligent Traffic Light Control System
Developed by: Aditya Jassal, Akshita Pathania, Ankita Mankotia
============================================================

Server starting on http://localhost:5000
...
```

### Terminal 2 - Frontend
```bash
start_frontend.bat
```
Or:
```bash
cd frontend
npm start
```

Browser should open automatically at `http://localhost:3000`

---

## Step 3: Upload Demo Videos

### Option A: Using Your Own Videos

1. **Prepare videos:**
   - Record or download traffic videos from an overhead/camera perspective
   - Supported formats: `.mp4`, `.avi`, `.mov`, `.mkv`, `.webm`
   - Ideal: Videos showing traffic from above (like intersection cameras)
   - Minimum: 10-30 seconds long

2. **Upload to lanes:**
   - Click "📁 Upload Video" on each lane card
   - Select your video file
   - Wait for processing to start
   - Video feed should appear within a few seconds

### Option B: Using Sample Videos

If you don't have videos, you can:
1. Search YouTube for "traffic intersection overhead view"
2. Download using a video downloader
3. Convert to MP4 if needed
4. Upload to the system

---

## Step 4: Observe the System

### Watch Real-time Detection

1. **Vehicle Counting:**
   - Watch the vehicle count numbers update in real-time
   - See bounding boxes around detected vehicles
   - Counts update every few frames

2. **Adaptive Traffic Control:**
   - Observe traffic lights changing colors (Green → Yellow → Red)
   - Notice how lanes with more vehicles get longer green times
   - Check the "Green Time" values adjust based on vehicle count

3. **Signal States:**
   - Each lane card shows current signal state (RED/YELLOW/GREEN)
   - Control Panel shows all lane statuses

---

## Step 5: Test Emergency Detection

### Create Emergency Scenario

1. **Method 1: Edit Video**
   - Use video editing software to add red/blue flashing lights
   - Upload the modified video
   - System should detect and switch that lane to green

2. **Method 2: Test with Real Emergency Vehicle Video**
   - Find videos with ambulances/fire trucks/police cars
   - Upload to one lane
   - Watch for automatic priority switching

### What Happens:
- Emergency lane → **GREEN** immediately
- All other lanes → **RED**
- System prints: `🚨 EMERGENCY: Lane X -> GREEN`
- After emergency passes, normal control resumes

---

## Step 6: Test Manual Override

1. **Go to Control Panel** (bottom of dashboard)

2. **Select a lane** from dropdown

3. **Choose a signal:**
   - RED
   - YELLOW
   - GREEN

4. **Click "Apply Manual Control"**
   - Selected lane gets your chosen signal
   - If GREEN, all other lanes turn RED

5. **Reset to Adaptive:**
   - Click "Reset to Adaptive"
   - System returns to automatic control

---

## Demo Tips

### For Best Results:

1. **Video Quality:**
   - Use clear, well-lit videos
   - Overhead/angled view works best
   - Avoid shaky/dark videos

2. **Vehicle Visibility:**
   - Vehicles should be clearly visible
   - Avoid crowded scenes where vehicles overlap
   - Top-down views work best

3. **Multiple Lanes:**
   - Upload different videos to different lanes
   - This shows real multi-lane control
   - Vary vehicle counts for better demo

4. **Emergency Testing:**
   - Use video editing to add colored lights
   - Or find videos with emergency vehicles
   - Red/blue flashing patterns trigger detection

---

## Troubleshooting Demo

### No Video Displaying
- Check backend is running (Terminal 1)
- Check browser console for errors
- Try refreshing the page
- Verify video file format is supported

### No Vehicle Detection
- Ensure vehicles are clearly visible
- Check video quality/resolution
- Wait a few seconds for processing
- Try a different video

### Traffic Lights Not Changing
- Make sure videos are uploaded to multiple lanes
- Wait 10-20 seconds for initial cycle
- Check backend terminal for control messages
- Verify not in manual override mode

### Emergency Not Detected
- Ensure video has red/blue flashing lights
- May need to edit video to add lights
- Check detection sensitivity in code
- Try increasing brightness/contrast

---

## Expected Behavior

### Normal Operation:
1. System detects vehicles in each lane
2. Calculates optimal green light time per lane
3. Cycles through lanes giving green to lane with most vehicles
4. Adapts timing dynamically as counts change

### Emergency Operation:
1. Detects emergency vehicle (red/blue lights)
2. Immediately switches emergency lane to green
3. All other lanes turn red
4. After emergency passes, normal control resumes

### Manual Override:
1. Operator selects lane and signal
2. System applies manual control immediately
3. Other lanes adjust accordingly
4. Adaptive control paused until reset

---

## Presentation Tips

1. **Start with 2-3 lanes** to show clear differences
2. **Use videos with varying traffic** (some busy, some empty)
3. **Show emergency detection** for impressive demo
4. **Demonstrate manual override** for operator control
5. **Explain the adaptive algorithm** while it's running
6. **Point out real-time updates** (vehicle counts, signal changes)

---

## Questions to Answer During Demo

- **Q: How does it adapt?**
  - A: Green time = base time + (vehicle count × 2), clamped between min/max

- **Q: What about emergencies?**
  - A: Color-based detection (red/blue lights) triggers immediate priority

- **Q: Can operators override?**
  - A: Yes, manual control panel allows full operator control

- **Q: Does it work with live cameras?**
  - A: Yes, supports RTSP/IP camera streams

- **Q: What vehicles are detected?**
  - A: Cars, trucks, buses, motorcycles using YOLOv8

---

**Good luck with your demo! 🚦🚗**

