# 🏠 Smart Home Device Manager - Access Guide

## 🚀 How to Run the Application

### **Method 1: Double-Click Batch File (EASIEST)**
1. Navigate to: `d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\`
2. Double-click: **`run.bat`**
3. The app will run and show output in a command window

---

### **Method 2: PowerShell Script**
1. Open PowerShell
2. Navigate to the project directory:
   ```powershell
   cd d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp
   ```
3. Run the script:
   ```powershell
   .\run.ps1
   ```

---

### **Method 3: Direct Command (PowerShell)**
```powershell
C:\python310\python.exe -c "from jaclang.cli.cli import run; run('d:\\MYSYSTEMS\\OUKProject\\SmartHomeDeviceManagerApp\\smart_home_working.jac')"
```

---

### **Method 4: From VS Code Terminal**
1. Open Terminal in VS Code (Ctrl + `)
2. Run:
   ```powershell
   .\run.bat
   ```
   OR
   ```powershell
   .\run.ps1
   ```

---

### **Method 5: Using JAC Command (If Available)**
If you add `C:\python310\Scripts` to your PATH:
```powershell
jac run smart_home_working.jac
```

---

## 📂 File Locations

- **Main Application**: `smart_home_working.jac`
- **Batch Runner**: `run.bat` ← **Use this for easiest access**
- **PowerShell Runner**: `run.ps1`
- **Project Directory**: `d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\`

---

## 🎯 What the App Does

When you run it, the application will:

1. ✅ Create a smart home with 3 rooms
2. ✅ Add 3 devices (2 lights, 1 thermostat)
3. ✅ List all devices by room
4. ✅ Control devices (turn on, adjust settings)
5. ✅ Check device status
6. ✅ Generate system summary

---

## 🔧 Troubleshooting

### "Python not found"
- Make sure Python 3.10 is installed at `C:\python310\`
- Or update the path in `run.bat` to your Python location

### "jaclang not found"
- Install with: `pip install jaclang`
- Or: `C:\python310\python.exe -m pip install jaclang`

### "Permission denied" on PowerShell script
- Run: `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`
- Then try again

---

## 💡 Next Steps

After running the demo:
1. Modify `smart_home_working.jac` to add your own devices
2. Create new rooms
3. Add automation logic
4. Explore the walker patterns

---

## 📞 Quick Reference

| What You Want | How to Do It |
|---------------|--------------|
| **Run the app** | Double-click `run.bat` |
| **Edit the code** | Open `smart_home_working.jac` in VS Code |
| **See output** | Check the terminal/command window |
| **Stop execution** | Press Ctrl+C |

---

**Status**: ✅ Ready to Use  
**Last Updated**: Today  
**JAC Version**: 0.6.1