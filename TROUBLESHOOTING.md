# 🔧 Troubleshooting Guide

## Common Issues and Solutions

### 1. Installation Issues

#### ❌ "npm: command not found"
**Problem**: Node.js is not installed or not in PATH

**Solution**:
```powershell
# Check if Node.js is installed
node --version

# If not found, download and install from:
# https://nodejs.org/ (LTS version recommended)

# After installation, restart PowerShell and try again
```

#### ❌ "pip: command not found"
**Problem**: Python is not installed or not in PATH

**Solution**:
```powershell
# Check if Python is installed
C:\python310\python.exe --version

# If not found, install Python 3.10 or higher
# Make sure to check "Add Python to PATH" during installation
```

#### ❌ "npm install" fails with permission errors
**Problem**: Insufficient permissions

**Solution**:
```powershell
# Run PowerShell as Administrator
# Right-click PowerShell → "Run as Administrator"

# Then run installation again
cd frontend
npm install
```

#### ❌ Package installation fails with network errors
**Problem**: Network connectivity or firewall issues

**Solution**:
```powershell
# Try with different registry
npm install --registry=https://registry.npmjs.org/

# Or clear npm cache
npm cache clean --force
npm install
```

---

### 2. Backend Issues

#### ❌ "Address already in use" (Port 8000)
**Problem**: Another process is using port 8000

**Solution**:
```powershell
# Find the process using port 8000
netstat -ano | findstr :8000

# Kill the process (replace <PID> with actual process ID)
taskkill /PID <PID> /F

# Or change the port in backend/api.py:
# uvicorn.run(app, host="0.0.0.0", port=8001)
```

#### ❌ Backend starts but crashes immediately
**Problem**: Missing dependencies or Python version mismatch

**Solution**:
```powershell
# Check Python version (must be 3.10+)
C:\python310\python.exe --version

# Reinstall dependencies
cd backend
C:\python310\python.exe -m pip install -r requirements.txt --force-reinstall

# Try running with verbose output
C:\python310\python.exe api.py
```

#### ❌ "ModuleNotFoundError: No module named 'fastapi'"
**Problem**: Dependencies not installed

**Solution**:
```powershell
cd backend
C:\python310\python.exe -m pip install -r requirements.txt
```

#### ❌ Backend runs but API returns 404
**Problem**: Incorrect API endpoint or base URL

**Solution**:
1. Check backend is running: http://localhost:8000
2. Check API docs: http://localhost:8000/docs
3. Verify endpoint URLs in frontend code
4. Check CORS settings in `backend/api.py`

---

### 3. Frontend Issues

#### ❌ "Address already in use" (Port 3000)
**Problem**: Another process is using port 3000

**Solution**:
```powershell
# Find and kill the process
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Or use a different port
# Edit frontend/vite.config.js:
# server: { port: 3001 }
```

#### ❌ Frontend shows blank white page
**Problem**: JavaScript errors or build issues

**Solution**:
1. Open browser console (F12) and check for errors
2. Clear browser cache (Ctrl + Shift + R)
3. Rebuild the frontend:
```powershell
cd frontend
Remove-Item -Recurse -Force node_modules
npm install
npm run dev
```

#### ❌ "Failed to fetch" or network errors
**Problem**: Backend not running or CORS issues

**Solution**:
1. Verify backend is running: http://localhost:8000
2. Check browser console for CORS errors
3. Verify proxy settings in `frontend/vite.config.js`
4. Check CORS middleware in `backend/api.py`

#### ❌ Styles not loading (no colors/layout)
**Problem**: Tailwind CSS not compiled

**Solution**:
```powershell
cd frontend

# Reinstall dependencies
npm install

# Clear Vite cache
Remove-Item -Recurse -Force node_modules/.vite

# Restart dev server
npm run dev
```

#### ❌ Hot reload not working
**Problem**: Vite dev server not watching files

**Solution**:
```powershell
# Stop the dev server (Ctrl + C)
# Clear cache and restart
cd frontend
Remove-Item -Recurse -Force node_modules/.vite
npm run dev
```

---

### 4. WebSocket Issues

#### ❌ "WebSocket connection failed"
**Problem**: Backend not running or WebSocket endpoint incorrect

**Solution**:
1. Verify backend is running on port 8000
2. Check WebSocket URL in `frontend/src/hooks/useWebSocket.js`
3. Check browser console for specific error messages
4. Test WebSocket manually:
```javascript
// Open browser console and run:
const ws = new WebSocket('ws://localhost:8000/ws');
ws.onopen = () => console.log('Connected!');
ws.onerror = (error) => console.error('Error:', error);
```

#### ❌ WebSocket connects but no updates
**Problem**: Event broadcasting not working

**Solution**:
1. Check backend console for errors
2. Verify event types match between backend and frontend
3. Check `ConnectionManager` in `backend/api.py`
4. Test by opening multiple browser tabs

#### ❌ WebSocket keeps disconnecting
**Problem**: Network issues or server timeout

**Solution**:
1. Check network stability
2. Increase timeout in WebSocket configuration
3. Check backend logs for connection errors
4. Verify firewall isn't blocking WebSocket connections

---

### 5. UI/UX Issues

#### ❌ Dark mode not working
**Problem**: Theme toggle not persisting or not applying

**Solution**:
1. Check browser localStorage (F12 → Application → Local Storage)
2. Clear localStorage and try again
3. Check `App.jsx` theme toggle logic
4. Verify Tailwind dark mode configuration in `tailwind.config.js`

#### ❌ Buttons not responding
**Problem**: JavaScript errors or event handlers not attached

**Solution**:
1. Open browser console (F12) and check for errors
2. Verify React components are rendering correctly
3. Check event handler functions in components
4. Try hard refresh (Ctrl + Shift + R)

#### ❌ Sliders not working
**Problem**: State not updating or event handlers broken

**Solution**:
1. Check browser console for errors
2. Verify `onChange` handlers in `DeviceCard.jsx`
3. Check API endpoint for device control
4. Test with browser DevTools React extension

#### ❌ Modals not closing
**Problem**: State management issue

**Solution**:
1. Check `isOpen` state in `App.jsx`
2. Verify modal close handlers
3. Check for JavaScript errors in console
4. Try pressing Escape key

---

### 6. Data Issues

#### ❌ Devices not appearing after adding
**Problem**: API call failed or state not updating

**Solution**:
1. Check browser console for API errors
2. Verify backend received the request (check backend logs)
3. Check WebSocket is connected
4. Try refreshing the page
5. Check API response in Network tab (F12)

#### ❌ Device state not persisting
**Problem**: In-memory storage resets on backend restart

**Solution**:
This is expected behavior! Current version uses in-memory storage.

**To persist data:**
1. Integrate with JAC backend
2. Add database (PostgreSQL, MongoDB)
3. Use file-based storage

#### ❌ Duplicate devices appearing
**Problem**: WebSocket event handling issue

**Solution**:
1. Check `App.jsx` WebSocket message handler
2. Verify device IDs are unique
3. Check for duplicate event listeners
4. Restart both backend and frontend

---

### 7. Performance Issues

#### ❌ Slow page load
**Problem**: Large bundle size or slow network

**Solution**:
```powershell
# Build production version (optimized)
cd frontend
npm run build

# Analyze bundle size
npm run build -- --mode analyze
```

#### ❌ UI feels sluggish
**Problem**: Too many re-renders or heavy computations

**Solution**:
1. Use React DevTools Profiler
2. Add `React.memo()` to components
3. Optimize state updates
4. Use `useMemo()` and `useCallback()` hooks

#### ❌ Many WebSocket reconnections
**Problem**: Connection instability

**Solution**:
1. Increase reconnection delay in `useWebSocket.js`
2. Check network stability
3. Verify backend WebSocket handling
4. Add connection pooling

---

### 8. Browser-Specific Issues

#### ❌ Works in Chrome but not Firefox/Safari
**Problem**: Browser compatibility issues

**Solution**:
1. Check browser console for specific errors
2. Verify WebSocket support
3. Check CSS compatibility
4. Update browser to latest version

#### ❌ CORS errors in browser
**Problem**: Cross-origin request blocked

**Solution**:
Edit `backend/api.py`:
```python
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000", "http://localhost:5173"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
```

---

### 9. Development Issues

#### ❌ Changes not reflecting
**Problem**: Cache or build issues

**Solution**:
```powershell
# Clear all caches
cd frontend
Remove-Item -Recurse -Force node_modules/.vite
Remove-Item -Recurse -Force dist

# Restart dev server
npm run dev

# Hard refresh browser (Ctrl + Shift + R)
```

#### ❌ ESLint errors
**Problem**: Code style issues

**Solution**:
```powershell
# Auto-fix ESLint errors
cd frontend
npm run lint -- --fix
```

#### ❌ TypeScript errors (if using TypeScript)
**Problem**: Type mismatches

**Solution**:
```powershell
# Check types
npm run type-check

# Or ignore specific errors (not recommended)
// @ts-ignore
```

---

### 10. Deployment Issues

#### ❌ Production build fails
**Problem**: Build errors or missing dependencies

**Solution**:
```powershell
cd frontend

# Clean install
Remove-Item -Recurse -Force node_modules
Remove-Item package-lock.json
npm install

# Try building again
npm run build
```

#### ❌ Production build works locally but not on server
**Problem**: Environment-specific issues

**Solution**:
1. Check Node.js version on server
2. Verify environment variables
3. Check file paths (use absolute paths)
4. Verify server configuration (nginx, Apache)

---

## 🔍 Debugging Tips

### Enable Verbose Logging

**Backend**:
```python
# Add to backend/api.py
import logging
logging.basicConfig(level=logging.DEBUG)
```

**Frontend**:
```javascript
// Add to App.jsx
console.log('State:', { rooms, devices, isInitialized });
```

### Use Browser DevTools

1. **Console** (F12): Check for JavaScript errors
2. **Network**: Monitor API calls and responses
3. **Application**: Check localStorage and cookies
4. **React DevTools**: Inspect component state and props

### Check Logs

**Backend logs**:
- Look at terminal where backend is running
- Check for Python exceptions and stack traces

**Frontend logs**:
- Open browser console (F12)
- Check for React warnings and errors

### Test API Manually

```powershell
# Test with PowerShell
Invoke-RestMethod -Uri "http://localhost:8000/api/rooms" -Method Get

# Or visit in browser
http://localhost:8000/docs
```

---

## 🆘 Still Having Issues?

### Checklist

- [ ] Node.js v16+ installed
- [ ] Python 3.10+ installed
- [ ] All dependencies installed (`.\install.ps1`)
- [ ] Backend running on port 8000
- [ ] Frontend running on port 3000
- [ ] No firewall blocking ports
- [ ] Browser console shows no errors
- [ ] Tried hard refresh (Ctrl + Shift + R)

### Clean Slate Approach

If nothing works, start fresh:

```powershell
# 1. Stop all servers (Ctrl + C)

# 2. Clean backend
cd backend
C:\python310\python.exe -m pip uninstall -y fastapi uvicorn pydantic websockets
C:\python310\python.exe -m pip install -r requirements.txt

# 3. Clean frontend
cd ..\frontend
Remove-Item -Recurse -Force node_modules
Remove-Item package-lock.json
npm install

# 4. Restart everything
cd ..
.\start_app.bat
```

### Get More Help

1. **Check Documentation**: Read `FRONTEND_README.md` and `SETUP_FRONTEND.md`
2. **API Documentation**: Visit http://localhost:8000/docs
3. **Check GitHub Issues**: Search for similar problems
4. **Enable Debug Mode**: Add verbose logging
5. **Test Components**: Isolate the problem area

---

## 📝 Reporting Issues

If you need to report an issue, include:

1. **Error Message**: Full error text from console
2. **Steps to Reproduce**: What you did before the error
3. **Environment**: OS, Node.js version, Python version
4. **Logs**: Backend terminal output and browser console
5. **Screenshots**: If UI-related issue

---

**Remember**: Most issues can be solved by:
1. Checking the console for errors
2. Restarting the servers
3. Clearing caches
4. Reinstalling dependencies