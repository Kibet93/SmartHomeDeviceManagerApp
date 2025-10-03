# 🚀 Smart Home Device Manager - Frontend Setup Guide

## 📋 Prerequisites

- ✅ Node.js v20.15.0 (Already installed)
- ✅ Python 3.10 (Already installed)
- ✅ JAC (Already installed)

---

## 🔧 Installation Steps

### Step 1: Install Backend Dependencies

```powershell
# Navigate to backend directory
cd d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\backend

# Install Python packages
C:\python310\python.exe -m pip install -r requirements.txt
```

### Step 2: Install Frontend Dependencies

```powershell
# Navigate to frontend directory
cd d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\frontend

# Install npm packages
npm install
```

---

## 🎯 Running the Application

### Option 1: Use the Quick Start Scripts (EASIEST)

#### Windows PowerShell:
```powershell
cd d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp
.\start_app.ps1
```

#### Windows Command Prompt:
```cmd
cd d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp
start_app.bat
```

### Option 2: Manual Start (Two Terminals)

#### Terminal 1 - Start Backend API:
```powershell
cd d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\backend
C:\python310\python.exe api.py
```

#### Terminal 2 - Start Frontend:
```powershell
cd d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\frontend
npm run dev
```

---

## 🌐 Access the Application

Once both servers are running:

- **Frontend (React App)**: http://localhost:3000
- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs
- **WebSocket**: ws://localhost:8000/ws

---

## ✨ Features

### 🎨 Modern UI
- ✅ Beautiful, responsive design
- ✅ Dark/Light theme toggle
- ✅ Smooth animations and transitions
- ✅ Mobile-friendly

### 🔄 Real-Time Updates
- ✅ WebSocket integration
- ✅ Live device status updates
- ✅ Instant synchronization across clients

### 🏠 Smart Home Management
- ✅ Add/remove rooms
- ✅ Add/remove devices (lights, thermostats)
- ✅ Control devices (on/off, brightness, temperature)
- ✅ System overview dashboard
- ✅ Device status monitoring

### 🎯 Device Types Supported
- 💡 **Lights**: On/Off, Brightness (0-100%), Color
- 🌡️ **Thermostats**: On/Off, Temperature (16-30°C), Mode

---

## 🛠️ Tech Stack

### Frontend
- **Framework**: React 18
- **Build Tool**: Vite
- **Styling**: Tailwind CSS
- **Icons**: Lucide React
- **HTTP Client**: Axios
- **WebSocket**: Native WebSocket API

### Backend
- **Framework**: FastAPI
- **Server**: Uvicorn
- **WebSocket**: FastAPI WebSocket
- **CORS**: Enabled for React dev server

### Core
- **Language**: JAC (Jaclang)
- **Graph Database**: JAC built-in

---

## 📁 Project Structure

```
SmartHomeDeviceManagerApp/
├── backend/
│   ├── api.py                 # FastAPI backend server
│   └── requirements.txt       # Python dependencies
├── frontend/
│   ├── src/
│   │   ├── components/        # React components
│   │   │   ├── Dashboard.jsx
│   │   │   ├── DeviceCard.jsx
│   │   │   ├── SystemSummary.jsx
│   │   │   ├── AddDeviceModal.jsx
│   │   │   └── AddRoomModal.jsx
│   │   ├── hooks/
│   │   │   └── useWebSocket.js
│   │   ├── App.jsx            # Main app component
│   │   ├── main.jsx           # Entry point
│   │   └── index.css          # Global styles
│   ├── index.html
│   ├── package.json
│   ├── vite.config.js
│   └── tailwind.config.js
├── smart_home_working.jac     # JAC core logic
└── start_app.ps1              # Quick start script
```

---

## 🐛 Troubleshooting

### Backend won't start
- Check if port 8000 is available
- Verify Python dependencies are installed
- Check Python path: `C:\python310\python.exe`

### Frontend won't start
- Check if port 3000 is available
- Run `npm install` in frontend directory
- Clear npm cache: `npm cache clean --force`

### WebSocket connection fails
- Ensure backend is running first
- Check browser console for errors
- Verify WebSocket URL: `ws://localhost:8000/ws`

### Devices not updating
- Check WebSocket connection status
- Refresh the page
- Check backend logs for errors

---

## 🎓 Usage Guide

### 1. Initialize Your Smart Home
- Click "Initialize Smart Home" on first launch
- Default rooms are created automatically

### 2. Add Devices
- Click "Add Device" button
- Fill in device details
- Select room and device type
- Click "Add Device"

### 3. Control Devices
- Click power button to turn on/off
- Use sliders to adjust brightness/temperature
- Changes are applied in real-time

### 4. Add More Rooms
- Click "Add Room" button
- Enter room name
- Click "Add Room"

### 5. Remove Devices
- Click trash icon on device card
- Confirm deletion

### 6. Toggle Theme
- Click sun/moon icon in header
- Theme preference is saved

---

## 🚀 Next Steps

1. **Add More Device Types**: Locks, sensors, cameras
2. **Implement Scenes**: Create automation scenarios
3. **Add Scheduling**: Time-based device control
4. **User Authentication**: Multi-user support
5. **Data Persistence**: Save state to database
6. **Mobile App**: React Native version

---

## 📞 Support

If you encounter any issues:
1. Check the troubleshooting section
2. Review browser console for errors
3. Check backend logs
4. Verify all dependencies are installed

---

**Status**: ✅ Ready to Use  
**Version**: 1.0.0  
**Last Updated**: Today