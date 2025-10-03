# 🚀 Quick Reference Guide

## ⚡ Quick Start (3 Steps)

```powershell
# 1. Install dependencies (first time only)
.\install.ps1

# 2. Start the application
.\start_app.bat

# 3. Open browser
# http://localhost:3000
```

## 📋 Common Commands

### Installation
```powershell
# Install everything
.\install.ps1

# Install backend only
cd backend
C:\python310\python.exe -m pip install -r requirements.txt

# Install frontend only
cd frontend
npm install
```

### Running the App
```powershell
# Start both servers (easiest)
.\start_app.bat

# Or use PowerShell script
.\start_app.ps1

# Start backend only
cd backend
C:\python310\python.exe api.py

# Start frontend only
cd frontend
npm run dev
```

### Development
```powershell
# Frontend development with hot reload
cd frontend
npm run dev

# Build frontend for production
cd frontend
npm run build

# Preview production build
cd frontend
npm run preview
```

## 🌐 URLs

| Service | URL | Description |
|---------|-----|-------------|
| **Frontend** | http://localhost:3000 | Main web interface |
| **API** | http://localhost:8000 | REST API endpoints |
| **API Docs** | http://localhost:8000/docs | Interactive API documentation |
| **WebSocket** | ws://localhost:8000/ws | Real-time updates |

## 🎯 API Endpoints

### Initialize Home
```bash
POST http://localhost:8000/api/init
Body: {"home_name": "My Home"}
```

### Get All Rooms
```bash
GET http://localhost:8000/api/rooms
```

### Add Room
```bash
POST http://localhost:8000/api/rooms
Body: {"name": "Bedroom"}
```

### Get All Devices
```bash
GET http://localhost:8000/api/devices
```

### Add Device
```bash
POST http://localhost:8000/api/devices
Body: {
  "name": "Living Light",
  "device_id": "light_001",
  "device_type": "light",
  "room_name": "Living Room"
}
```

### Control Device
```bash
POST http://localhost:8000/api/devices/control
Body: {
  "device_id": "light_001",
  "action": "on"
}
```

### Remove Device
```bash
DELETE http://localhost:8000/api/devices/{device_id}
```

### Get Summary
```bash
GET http://localhost:8000/api/summary
```

## 🎮 Device Control Actions

### Light Actions
```javascript
// Turn on
{ "device_id": "light_001", "action": "on" }

// Turn off
{ "device_id": "light_001", "action": "off" }

// Set brightness (0-100)
{ "device_id": "light_001", "action": "set_brightness", "value": 75 }
```

### Thermostat Actions
```javascript
// Turn on
{ "device_id": "thermo_001", "action": "on" }

// Turn off
{ "device_id": "thermo_001", "action": "off" }

// Set temperature (16-30°C)
{ "device_id": "thermo_001", "action": "set_temp", "value": 22 }
```

## 🔧 Troubleshooting

### Port Already in Use
```powershell
# Find process using port 8000
netstat -ano | findstr :8000

# Kill process (replace PID)
taskkill /PID <PID> /F

# Find process using port 3000
netstat -ano | findstr :3000
taskkill /PID <PID> /F
```

### Backend Won't Start
```powershell
# Check Python version
C:\python310\python.exe --version

# Reinstall dependencies
cd backend
C:\python310\python.exe -m pip install -r requirements.txt --force-reinstall
```

### Frontend Won't Start
```powershell
# Check Node.js version
node --version

# Clear cache and reinstall
cd frontend
Remove-Item -Recurse -Force node_modules
Remove-Item package-lock.json
npm install
```

### WebSocket Not Connecting
1. Check backend is running on port 8000
2. Check browser console for errors
3. Verify CORS settings in `backend/api.py`
4. Try refreshing the page

### Devices Not Updating
1. Check WebSocket connection status (top of page)
2. Open browser console (F12) to see errors
3. Verify backend is running
4. Try reconnecting (refresh page)

## 📁 Project Structure

```
SmartHomeDeviceManagerApp/
├── backend/
│   ├── api.py              # FastAPI server
│   └── requirements.txt    # Python dependencies
├── frontend/
│   ├── src/
│   │   ├── App.jsx         # Main app component
│   │   ├── components/     # React components
│   │   └── hooks/          # Custom hooks
│   ├── package.json        # npm dependencies
│   └── vite.config.js      # Vite configuration
├── smart_home.jac          # JAC core logic
├── start_app.bat           # Start script (Windows)
├── start_app.ps1           # Start script (PowerShell)
└── install.ps1             # Installation script
```

## 🎨 Keyboard Shortcuts

| Key | Action |
|-----|--------|
| `Ctrl + K` | Focus search (if implemented) |
| `Esc` | Close modal |
| `F12` | Open browser console |
| `Ctrl + R` | Refresh page |
| `Ctrl + Shift + R` | Hard refresh (clear cache) |

## 💾 Data Persistence

⚠️ **Important**: Current version stores data in memory only!

- Data is lost when backend restarts
- To persist data, integrate with JAC backend or add database

## 🔐 Security Notes

⚠️ **Development Mode Only**

- No authentication implemented
- CORS is wide open
- Not suitable for production without security enhancements

**For Production:**
1. Add JWT authentication
2. Restrict CORS origins
3. Add rate limiting
4. Use HTTPS
5. Implement user roles

## 📊 Performance Tips

### Frontend
- Use React DevTools to profile components
- Lazy load components for faster initial load
- Optimize images and assets
- Enable production build for deployment

### Backend
- Use async/await for I/O operations
- Add caching for frequently accessed data
- Implement connection pooling
- Monitor WebSocket connections

## 🧪 Testing

### Test Backend API
```powershell
# Using curl (if installed)
curl http://localhost:8000/api/rooms

# Using PowerShell
Invoke-RestMethod -Uri "http://localhost:8000/api/rooms"
```

### Test WebSocket
```javascript
// Open browser console and run:
const ws = new WebSocket('ws://localhost:8000/ws');
ws.onmessage = (event) => console.log(JSON.parse(event.data));
```

## 📚 Documentation Files

| File | Description |
|------|-------------|
| `README.md` | Main project documentation |
| `FRONTEND_README.md` | Frontend-specific documentation |
| `SETUP_FRONTEND.md` | Frontend setup guide |
| `VISUAL_GUIDE.md` | UI/UX visual guide |
| `QUICK_REFERENCE.md` | This file - quick commands |
| `ACCESS_GUIDE.md` | How to access the application |
| `RUN_INSTRUCTIONS.md` | Detailed running instructions |

## 🎯 Common Tasks

### Add a New Device Type

1. **Update Backend** (`backend/api.py`):
```python
# Add to device creation logic
if device_type == "lock":
    device["locked"] = True
```

2. **Update Frontend** (`frontend/src/components/DeviceCard.jsx`):
```javascript
// Add lock controls
{device.type === 'lock' && (
  <button onClick={() => handleLock()}>
    {device.locked ? '🔒 Locked' : '🔓 Unlocked'}
  </button>
)}
```

### Change Theme Colors

Edit `frontend/tailwind.config.js`:
```javascript
theme: {
  extend: {
    colors: {
      primary: '#your-color',
    }
  }
}
```

### Add New API Endpoint

1. Add route in `backend/api.py`:
```python
@app.get("/api/your-endpoint")
async def your_endpoint():
    return {"data": "value"}
```

2. Call from frontend:
```javascript
const response = await axios.get('/api/your-endpoint');
```

## 🆘 Getting Help

1. **Check Documentation**: Read the relevant .md files
2. **Check Console**: Open browser console (F12) for errors
3. **Check Logs**: Look at terminal output for backend errors
4. **API Docs**: Visit http://localhost:8000/docs for API reference
5. **Test Endpoints**: Use the interactive API docs to test

## 🎉 Next Steps

1. ✅ Install dependencies
2. ✅ Start the application
3. ✅ Initialize your smart home
4. ✅ Add devices and rooms
5. ✅ Control your devices
6. 🚀 Integrate with real JAC backend
7. 🚀 Add authentication
8. 🚀 Deploy to production

---

**Need more help?** Check the detailed documentation in `FRONTEND_README.md` and `SETUP_FRONTEND.md`