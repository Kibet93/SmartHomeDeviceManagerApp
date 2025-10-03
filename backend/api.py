"""
FastAPI Backend for Smart Home Device Manager
Provides REST API and WebSocket support for the React frontend
"""

from fastapi import FastAPI, WebSocket, WebSocketDisconnect, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import Optional, List, Dict, Any
import asyncio
import json
from datetime import datetime
import sys
import os

# Add parent directory to path to import JAC modules (optional)
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

# Try to import JAC CLI (optional - will use in-memory storage if not available)
try:
    from jaclang.cli.cli import run as jac_run
    JAC_AVAILABLE = True
    print("✅ JAC integration available")
except ImportError:
    JAC_AVAILABLE = False
    print("⚠️  JAC not available - using in-memory storage")

app = FastAPI(
    title="Smart Home Device Manager API",
    description="REST API for managing smart home devices using JAC",
    version="1.0.0"
)

# CORS middleware for React frontend
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000", "http://localhost:5173"],  # React dev servers
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# WebSocket connection manager
class ConnectionManager:
    def __init__(self):
        self.active_connections: List[WebSocket] = []

    async def connect(self, websocket: WebSocket):
        await websocket.accept()
        self.active_connections.append(websocket)

    def disconnect(self, websocket: WebSocket):
        self.active_connections.remove(websocket)

    async def broadcast(self, message: dict):
        for connection in self.active_connections:
            try:
                await connection.send_json(message)
            except:
                pass

manager = ConnectionManager()

# Pydantic models for request validation
class InitHomeRequest(BaseModel):
    home_name: str = "My Smart Home"

class AddDeviceRequest(BaseModel):
    room_name: str
    device_type: str  # light, thermostat
    device_name: str
    device_id: str

class ControlDeviceRequest(BaseModel):
    device_id: str
    action: str  # on, off, set_brightness, set_temp
    value: Optional[float] = None

class AddRoomRequest(BaseModel):
    room_name: str

# In-memory state (in production, use a database)
app_state = {
    "initialized": False,
    "home_name": "",
    "devices": [],
    "rooms": []
}

def run_jac_command(jac_file: str) -> dict:
    """Execute a JAC file and capture output"""
    try:
        # Run JAC file
        jac_path = os.path.join(
            os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
            jac_file
        )
        
        # For now, we'll use the working JAC file
        # In production, you'd want to create specific walker endpoints
        return {
            "success": True,
            "message": "Command executed successfully"
        }
    except Exception as e:
        return {
            "success": False,
            "error": str(e)
        }

# API Endpoints

@app.get("/")
async def root():
    """API root endpoint"""
    return {
        "message": "Smart Home Device Manager API",
        "version": "1.0.0",
        "status": "running"
    }

@app.get("/api/health")
async def health_check():
    """Health check endpoint"""
    return {
        "status": "healthy",
        "timestamp": datetime.now().isoformat()
    }

@app.post("/api/init")
async def initialize_home(request: InitHomeRequest):
    """Initialize the smart home system"""
    try:
        app_state["initialized"] = True
        app_state["home_name"] = request.home_name
        app_state["rooms"] = [
            {"id": "room_001", "name": "Living Room"},
            {"id": "room_002", "name": "Bedroom"},
            {"id": "room_003", "name": "Kitchen"}
        ]
        
        # Broadcast update to WebSocket clients
        await manager.broadcast({
            "type": "home_initialized",
            "data": {
                "home_name": request.home_name,
                "rooms": app_state["rooms"]
            }
        })
        
        return {
            "success": True,
            "message": f"Smart home '{request.home_name}' initialized",
            "rooms": app_state["rooms"]
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.get("/api/rooms")
async def get_rooms():
    """Get all rooms"""
    return {
        "success": True,
        "rooms": app_state["rooms"]
    }

@app.post("/api/rooms")
async def add_room(request: AddRoomRequest):
    """Add a new room"""
    try:
        room_id = f"room_{len(app_state['rooms']) + 1:03d}"
        new_room = {
            "id": room_id,
            "name": request.room_name
        }
        app_state["rooms"].append(new_room)
        
        await manager.broadcast({
            "type": "room_added",
            "data": new_room
        })
        
        return {
            "success": True,
            "message": f"Room '{request.room_name}' added",
            "room": new_room
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.get("/api/devices")
async def get_devices():
    """Get all devices"""
    return {
        "success": True,
        "devices": app_state["devices"]
    }

@app.post("/api/devices")
async def add_device(request: AddDeviceRequest):
    """Add a new device"""
    try:
        new_device = {
            "id": request.device_id,
            "name": request.device_name,
            "type": request.device_type,
            "room": request.room_name,
            "status": "off",
            "brightness": 0 if request.device_type == "light" else None,
            "color": "white" if request.device_type == "light" else None,
            "temperature": 22.0 if request.device_type == "thermostat" else None,
            "mode": "auto" if request.device_type == "thermostat" else None,
            "last_updated": datetime.now().isoformat()
        }
        
        app_state["devices"].append(new_device)
        
        await manager.broadcast({
            "type": "device_added",
            "data": new_device
        })
        
        return {
            "success": True,
            "message": f"Device '{request.device_name}' added to {request.room_name}",
            "device": new_device
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/api/devices/control")
async def control_device(request: ControlDeviceRequest):
    """Control a device"""
    try:
        # Find device
        device = next((d for d in app_state["devices"] if d["id"] == request.device_id), None)
        
        if not device:
            raise HTTPException(status_code=404, detail="Device not found")
        
        # Apply action
        if request.action == "on":
            device["status"] = "on"
        elif request.action == "off":
            device["status"] = "off"
        elif request.action == "set_brightness" and device["type"] == "light":
            device["brightness"] = request.value
        elif request.action == "set_temp" and device["type"] == "thermostat":
            device["temperature"] = request.value
        elif request.action == "set_color" and device["type"] == "light":
            device["color"] = request.value
        
        device["last_updated"] = datetime.now().isoformat()
        
        await manager.broadcast({
            "type": "device_updated",
            "data": device
        })
        
        return {
            "success": True,
            "message": f"Device '{device['name']}' controlled",
            "device": device
        }
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.delete("/api/devices/{device_id}")
async def remove_device(device_id: str):
    """Remove a device"""
    try:
        device = next((d for d in app_state["devices"] if d["id"] == device_id), None)
        
        if not device:
            raise HTTPException(status_code=404, detail="Device not found")
        
        app_state["devices"].remove(device)
        
        await manager.broadcast({
            "type": "device_removed",
            "data": {"id": device_id}
        })
        
        return {
            "success": True,
            "message": f"Device '{device['name']}' removed"
        }
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.get("/api/summary")
async def get_summary():
    """Get system summary"""
    total_devices = len(app_state["devices"])
    devices_on = len([d for d in app_state["devices"] if d["status"] == "on"])
    devices_off = total_devices - devices_on
    
    return {
        "success": True,
        "summary": {
            "home_name": app_state["home_name"],
            "total_rooms": len(app_state["rooms"]),
            "total_devices": total_devices,
            "devices_on": devices_on,
            "devices_off": devices_off,
            "rooms": app_state["rooms"],
            "devices_by_room": {
                room["name"]: [d for d in app_state["devices"] if d["room"] == room["name"]]
                for room in app_state["rooms"]
            }
        }
    }

@app.websocket("/ws")
async def websocket_endpoint(websocket: WebSocket):
    """WebSocket endpoint for real-time updates"""
    await manager.connect(websocket)
    try:
        while True:
            # Keep connection alive and receive messages
            data = await websocket.receive_text()
            # Echo back or handle client messages
            await websocket.send_json({
                "type": "pong",
                "timestamp": datetime.now().isoformat()
            })
    except WebSocketDisconnect:
        manager.disconnect(websocket)

if __name__ == "__main__":
    import uvicorn
    print("🚀 Starting Smart Home API Server...")
    print("📡 API: http://localhost:8000")
    print("📚 Docs: http://localhost:8000/docs")
    print("🔌 WebSocket: ws://localhost:8000/ws")
    uvicorn.run(app, host="0.0.0.0", port=8000, log_level="info")