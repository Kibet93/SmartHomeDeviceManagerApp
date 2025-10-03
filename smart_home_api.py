"""
Python API Wrapper for Smart Home Device Manager
Provides a Python interface to interact with the JAC-based smart home system
"""

import subprocess
import json
import sys
from typing import Optional, Dict, List, Any


class SmartHomeAPI:
    """Python wrapper for JAC Smart Home Device Manager"""
    
    def __init__(self, jac_file: str = "smart_home.jac"):
        """
        Initialize the Smart Home API
        
        Args:
            jac_file: Path to the JAC file containing the smart home logic
        """
        self.jac_file = jac_file
        self.initialized = False
    
    def _run_walker(self, walker_name: str, params: Optional[Dict[str, Any]] = None) -> Dict:
        """
        Run a JAC walker and return the result
        
        Args:
            walker_name: Name of the walker to run
            params: Dictionary of parameters to pass to the walker
            
        Returns:
            Dictionary containing the walker's output
        """
        try:
            # Build the command
            cmd = ["jac", "run", self.jac_file, "-w", walker_name]
            
            # Add parameters if provided
            if params:
                param_str = ", ".join([f'{k}="{v}"' if isinstance(v, str) else f'{k}={v}' 
                                      for k, v in params.items()])
                cmd.extend(["-c", param_str])
            
            # Run the command
            result = subprocess.run(cmd, capture_output=True, text=True)
            
            # Parse output (assuming JSON output from walkers)
            if result.stdout:
                return {"success": True, "output": result.stdout, "error": None}
            else:
                return {"success": False, "output": None, "error": result.stderr}
                
        except Exception as e:
            return {"success": False, "output": None, "error": str(e)}
    
    def initialize(self, home_name: str = "My Smart Home") -> Dict:
        """
        Initialize the smart home system
        
        Args:
            home_name: Name for the smart home system
            
        Returns:
            Result dictionary
        """
        result = self._run_walker("init_home", {"home_name": home_name})
        if result["success"]:
            self.initialized = True
        return result
    
    def add_device(self, room_name: str, device_type: str, 
                   device_name: str, device_id: str, 
                   location: str = "") -> Dict:
        """
        Add a new device to the system
        
        Args:
            room_name: Name of the room
            device_type: Type of device (light, thermostat, lock, sensor)
            device_name: Name of the device
            device_id: Unique device identifier
            location: Specific location (optional)
            
        Returns:
            Result dictionary
        """
        params = {
            "room_name": room_name,
            "device_type": device_type,
            "device_name": device_name,
            "device_id": device_id
        }
        if location:
            params["location"] = location
            
        return self._run_walker("add_device", params)
    
    def list_devices(self, filter_room: str = "", filter_type: str = "") -> Dict:
        """
        List all devices with optional filtering
        
        Args:
            filter_room: Filter by room name (optional)
            filter_type: Filter by device type (optional)
            
        Returns:
            Result dictionary with device list
        """
        params = {}
        if filter_room:
            params["filter_room"] = filter_room
        if filter_type:
            params["filter_type"] = filter_type
            
        return self._run_walker("list_devices", params if params else None)
    
    def control_device(self, device_id: str, action: str, value: Any = None) -> Dict:
        """
        Control a device
        
        Args:
            device_id: Device identifier
            action: Action to perform (on, off, set_brightness, set_temp, etc.)
            value: Value for the action (optional)
            
        Returns:
            Result dictionary
        """
        params = {"device_id": device_id, "action": action}
        if value is not None:
            params["value"] = value
            
        return self._run_walker("control_device", params)
    
    def get_status(self, device_id: str = "") -> Dict:
        """
        Get device status
        
        Args:
            device_id: Specific device ID (optional, omit for all devices)
            
        Returns:
            Result dictionary with status information
        """
        params = {"device_id": device_id} if device_id else None
        return self._run_walker("get_status", params)
    
    def remove_device(self, device_id: str) -> Dict:
        """
        Remove a device from the system
        
        Args:
            device_id: Device identifier
            
        Returns:
            Result dictionary
        """
        return self._run_walker("remove_device", {"device_id": device_id})
    
    def add_room(self, room_id: str, room_name: str, floor: int = 1) -> Dict:
        """
        Add a new room
        
        Args:
            room_id: Unique room identifier
            room_name: Name of the room
            floor: Floor number (default: 1)
            
        Returns:
            Result dictionary
        """
        return self._run_walker("add_room", {
            "room_id": room_id,
            "room_name": room_name,
            "floor": floor
        })
    
    def list_rooms(self) -> Dict:
        """
        List all rooms
        
        Returns:
            Result dictionary with room list
        """
        return self._run_walker("list_rooms")
    
    def system_summary(self) -> Dict:
        """
        Get system summary
        
        Returns:
            Result dictionary with system statistics
        """
        return self._run_walker("system_summary")
    
    # Convenience methods for common operations
    
    def turn_on(self, device_id: str) -> Dict:
        """Turn on a device"""
        return self.control_device(device_id, "on")
    
    def turn_off(self, device_id: str) -> Dict:
        """Turn off a device"""
        return self.control_device(device_id, "off")
    
    def set_brightness(self, device_id: str, brightness: int) -> Dict:
        """Set light brightness (0-100)"""
        return self.control_device(device_id, "set_brightness", brightness)
    
    def set_color(self, device_id: str, color: str) -> Dict:
        """Set light color"""
        return self.control_device(device_id, "set_color", color)
    
    def set_temperature(self, device_id: str, temperature: float) -> Dict:
        """Set thermostat temperature"""
        return self.control_device(device_id, "set_temp", temperature)
    
    def set_thermostat_mode(self, device_id: str, mode: str) -> Dict:
        """Set thermostat mode (auto, heat, cool, off)"""
        return self.control_device(device_id, "set_mode", mode)
    
    def lock(self, device_id: str) -> Dict:
        """Lock a lock device"""
        return self.control_device(device_id, "lock")
    
    def unlock(self, device_id: str) -> Dict:
        """Unlock a lock device"""
        return self.control_device(device_id, "unlock")


def main():
    """Example usage of the Smart Home API"""
    
    print("="*60)
    print("Smart Home Device Manager - Python API Demo")
    print("="*60)
    
    # Create API instance
    api = SmartHomeAPI()
    
    # Initialize system
    print("\n1. Initializing Smart Home System...")
    result = api.initialize("My Smart Home")
    print(f"   Result: {result}")
    
    # Add devices
    print("\n2. Adding devices...")
    api.add_device("Living Room", "light", "Main Light", "light_001")
    api.add_device("Living Room", "thermostat", "Main Thermostat", "thermo_001")
    api.add_device("Bedroom", "light", "Bedroom Light", "light_002")
    api.add_device("Garage", "lock", "Garage Lock", "lock_001")
    print("   Devices added!")
    
    # List all devices
    print("\n3. Listing all devices...")
    result = api.list_devices()
    print(f"   Result: {result}")
    
    # Control devices
    print("\n4. Controlling devices...")
    api.turn_on("light_001")
    api.set_brightness("light_001", 75)
    api.set_temperature("thermo_001", 23.0)
    api.lock("lock_001")
    print("   Devices controlled!")
    
    # Get status
    print("\n5. Getting device status...")
    result = api.get_status("light_001")
    print(f"   Result: {result}")
    
    # System summary
    print("\n6. Getting system summary...")
    result = api.system_summary()
    print(f"   Result: {result}")
    
    print("\n" + "="*60)
    print("Demo Complete!")
    print("="*60)


if __name__ == "__main__":
    main()