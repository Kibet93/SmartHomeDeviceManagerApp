"""
Smart Home Device Manager - JAC Implementation
A comprehensive system for managing smart home devices including lights, thermostats, locks, and sensors.
"""

# Base Device Node
node Device {
    has device_id: str;
    has name: str;
    has device_type: str;
    has status: str = "offline";
    has location: str = "unknown";
    has is_on: bool = False;
}

# Specific Device Types
node Light :Device: {
    has brightness: int = 0;  # 0-100
    has color: str = "white";
}

node Thermostat :Device: {
    has current_temp: float = 20.0;
    has target_temp: float = 22.0;
    has mode: str = "auto";  # auto, heat, cool, off
}

node Lock :Device: {
    has is_locked: bool = True;
    has access_code: str = "";
}

node Sensor :Device: {
    has sensor_type: str = "motion";  # motion, temperature, humidity, door
    has value: float = 0.0;
    has unit: str = "";
    has last_triggered: str = "never";
}

# Room/Zone Node
node Room {
    has room_id: str;
    has name: str;
    has floor: int = 1;
}

# Smart Home System Root
node SmartHome {
    has home_name: str;
    has total_devices: int = 0;
}

# Edge definitions
edge has_room;
edge contains_device;

# Walker to initialize the smart home system
walker init_home {
    has home_name: str = "My Smart Home";
    
    can create_home with `root entry {
        home_node = here ++> SmartHome(home_name=self.home_name);
        visit home_node;
    }
    
    can setup_rooms with SmartHome entry {
        # Create default rooms
        living_room = here ++> Room(room_id="room_001", name="Living Room", floor=1);
        bedroom = here ++> Room(room_id="room_002", name="Bedroom", floor=2);
        kitchen = here ++> Room(room_id="room_003", name="Kitchen", floor=1);
        garage = here ++> Room(room_id="room_004", name="Garage", floor=1);
        
        here +:has_room:+> living_room;
        here +:has_room:+> bedroom;
        here +:has_room:+> kitchen;
        here +:has_room:+> garage;
        
        report {"message": "Smart Home initialized with 4 rooms", "home": self.home_name};
    }
}

# Walker to add a new device
walker add_device {
    has room_name: str;
    has device_type: str;
    has device_name: str;
    has device_id: str;
    has location: str = "";
    
    can find_room with SmartHome entry {
        visit [-->](`?Room);
    }
    
    can add_to_room with Room entry {
        if here.name == self.room_name {
            device_node = None;
            
            # Create appropriate device type
            if self.device_type == "light" {
                device_node = here ++> Light(
                    device_id=self.device_id,
                    name=self.device_name,
                    device_type="light",
                    status="online",
                    location=self.location if self.location else here.name
                );
            } elif self.device_type == "thermostat" {
                device_node = here ++> Thermostat(
                    device_id=self.device_id,
                    name=self.device_name,
                    device_type="thermostat",
                    status="online",
                    location=self.location if self.location else here.name
                );
            } elif self.device_type == "lock" {
                device_node = here ++> Lock(
                    device_id=self.device_id,
                    name=self.device_name,
                    device_type="lock",
                    status="online",
                    location=self.location if self.location else here.name,
                    is_locked=True
                );
            } elif self.device_type == "sensor" {
                device_node = here ++> Sensor(
                    device_id=self.device_id,
                    name=self.device_name,
                    device_type="sensor",
                    status="online",
                    location=self.location if self.location else here.name
                );
            }
            
            if device_node {
                here +:contains_device:+> device_node;
                report {
                    "message": "Device added successfully",
                    "device_id": self.device_id,
                    "device_name": self.device_name,
                    "device_type": self.device_type,
                    "room": here.name
                };
            } else {
                report {"error": "Invalid device type. Use: light, thermostat, lock, or sensor"};
            }
        } else {
            visit [-->](`?Room);
        }
    }
}

# Walker to list all devices
walker list_devices {
    has filter_room: str = "";
    has filter_type: str = "";
    has devices: list = [];
    
    can traverse_rooms with SmartHome entry {
        visit [-->](`?Room);
    }
    
    can collect_devices with Room entry {
        if not self.filter_room or here.name == self.filter_room {
            visit [-->](`?Device);
        }
        visit [-->](`?Room);
    }
    
    can gather_info with Device entry {
        if not self.filter_type or here.device_type == self.filter_type {
            device_info = {
                "device_id": here.device_id,
                "name": here.name,
                "type": here.device_type,
                "status": here.status,
                "location": here.location,
                "is_on": here.is_on
            };
            
            # Add type-specific information
            if here.device_type == "light" {
                device_info["brightness"] = here.brightness;
                device_info["color"] = here.color;
            } elif here.device_type == "thermostat" {
                device_info["current_temp"] = here.current_temp;
                device_info["target_temp"] = here.target_temp;
                device_info["mode"] = here.mode;
            } elif here.device_type == "lock" {
                device_info["is_locked"] = here.is_locked;
            } elif here.device_type == "sensor" {
                device_info["sensor_type"] = here.sensor_type;
                device_info["value"] = here.value;
                device_info["unit"] = here.unit;
                device_info["last_triggered"] = here.last_triggered;
            }
            
            self.devices.append(device_info);
        }
    }
    
    can report_devices with `root exit {
        report {
            "total_devices": len(self.devices),
            "devices": self.devices
        };
    }
}

# Walker to control devices (turn on/off, adjust settings)
walker control_device {
    has device_id: str;
    has action: str;  # on, off, set_brightness, set_temp, lock, unlock, etc.
    has value: any = None;
    has found: bool = False;
    
    can traverse with SmartHome entry {
        visit [-->];
    }
    
    can traverse_rooms with Room entry {
        visit [-->];
    }
    
    can control with Device entry {
        if here.device_id == self.device_id {
            self.found = True;
            
            if self.action == "on" {
                here.is_on = True;
                here.status = "online";
                report {"message": f"Device {here.name} turned ON", "device_id": here.device_id};
            } elif self.action == "off" {
                here.is_on = False;
                report {"message": f"Device {here.name} turned OFF", "device_id": here.device_id};
            } elif self.action == "set_brightness" and here.device_type == "light" {
                if self.value is not None and 0 <= self.value <= 100 {
                    here.brightness = self.value;
                    here.is_on = True if self.value > 0 else False;
                    report {
                        "message": f"Brightness set to {self.value}%",
                        "device_id": here.device_id,
                        "brightness": here.brightness
                    };
                } else {
                    report {"error": "Brightness must be between 0 and 100"};
                }
            } elif self.action == "set_color" and here.device_type == "light" {
                if self.value {
                    here.color = self.value;
                    report {
                        "message": f"Color set to {self.value}",
                        "device_id": here.device_id,
                        "color": here.color
                    };
                }
            } elif self.action == "set_temp" and here.device_type == "thermostat" {
                if self.value is not None {
                    here.target_temp = self.value;
                    report {
                        "message": f"Target temperature set to {self.value}°C",
                        "device_id": here.device_id,
                        "target_temp": here.target_temp
                    };
                }
            } elif self.action == "set_mode" and here.device_type == "thermostat" {
                if self.value in ["auto", "heat", "cool", "off"] {
                    here.mode = self.value;
                    report {
                        "message": f"Thermostat mode set to {self.value}",
                        "device_id": here.device_id,
                        "mode": here.mode
                    };
                }
            } elif self.action == "lock" and here.device_type == "lock" {
                here.is_locked = True;
                report {"message": f"Lock {here.name} is now LOCKED", "device_id": here.device_id};
            } elif self.action == "unlock" and here.device_type == "lock" {
                here.is_locked = False;
                report {"message": f"Lock {here.name} is now UNLOCKED", "device_id": here.device_id};
            } else {
                report {"error": f"Invalid action '{self.action}' for device type '{here.device_type}'"};
            }
        } else {
            visit [-->];
        }
    }
    
    can not_found with `root exit {
        if not self.found {
            report {"error": f"Device with ID '{self.device_id}' not found"};
        }
    }
}

# Walker to get device status
walker get_status {
    has device_id: str = "";
    has found: bool = False;
    
    can traverse with SmartHome entry {
        visit [-->];
    }
    
    can traverse_rooms with Room entry {
        visit [-->];
    }
    
    can check_status with Device entry {
        if not self.device_id or here.device_id == self.device_id {
            self.found = True;
            status_info = {
                "device_id": here.device_id,
                "name": here.name,
                "type": here.device_type,
                "status": here.status,
                "location": here.location,
                "is_on": here.is_on
            };
            
            # Add type-specific status
            if here.device_type == "light" {
                status_info["brightness"] = here.brightness;
                status_info["color"] = here.color;
            } elif here.device_type == "thermostat" {
                status_info["current_temp"] = here.current_temp;
                status_info["target_temp"] = here.target_temp;
                status_info["mode"] = here.mode;
            } elif here.device_type == "lock" {
                status_info["is_locked"] = here.is_locked;
            } elif here.device_type == "sensor" {
                status_info["sensor_type"] = here.sensor_type;
                status_info["value"] = here.value;
                status_info["unit"] = here.unit;
                status_info["last_triggered"] = here.last_triggered;
            }
            
            report status_info;
            
            if self.device_id {
                disengage;
            }
        } else {
            visit [-->];
        }
    }
    
    can not_found with `root exit {
        if self.device_id and not self.found {
            report {"error": f"Device with ID '{self.device_id}' not found"};
        }
    }
}

# Walker to remove a device
walker remove_device {
    has device_id: str;
    has found: bool = False;
    
    can traverse with SmartHome entry {
        visit [-->];
    }
    
    can traverse_rooms with Room entry {
        visit [-->];
    }
    
    can remove with Device entry {
        if here.device_id == self.device_id {
            self.found = True;
            device_name = here.name;
            del here;
            report {
                "message": f"Device '{device_name}' removed successfully",
                "device_id": self.device_id
            };
            disengage;
        } else {
            visit [-->];
        }
    }
    
    can not_found with `root exit {
        if not self.found {
            report {"error": f"Device with ID '{self.device_id}' not found"};
        }
    }
}

# Walker to get system summary
walker system_summary {
    has total_devices: int = 0;
    has devices_by_type: dict = {};
    has devices_by_room: dict = {};
    has online_devices: int = 0;
    has active_devices: int = 0;
    
    can traverse with SmartHome entry {
        visit [-->];
    }
    
    can count_room_devices with Room entry {
        room_device_count = 0;
        for device in [-->](`?Device) {
            room_device_count += 1;
        }
        self.devices_by_room[here.name] = room_device_count;
        visit [-->];
    }
    
    can count_devices with Device entry {
        self.total_devices += 1;
        
        # Count by type
        if here.device_type not in self.devices_by_type {
            self.devices_by_type[here.device_type] = 0;
        }
        self.devices_by_type[here.device_type] += 1;
        
        # Count online and active
        if here.status == "online" {
            self.online_devices += 1;
        }
        if here.is_on {
            self.active_devices += 1;
        }
    }
    
    can report_summary with `root exit {
        report {
            "total_devices": self.total_devices,
            "online_devices": self.online_devices,
            "active_devices": self.active_devices,
            "devices_by_type": self.devices_by_type,
            "devices_by_room": self.devices_by_room
        };
    }
}

# Walker to add a new room
walker add_room {
    has room_id: str;
    has room_name: str;
    has floor: int = 1;
    
    can create_room with SmartHome entry {
        new_room = here ++> Room(
            room_id=self.room_id,
            name=self.room_name,
            floor=self.floor
        );
        here +:has_room:+> new_room;
        
        report {
            "message": "Room added successfully",
            "room_id": self.room_id,
            "room_name": self.room_name,
            "floor": self.floor
        };
    }
}

# Walker to list all rooms
walker list_rooms {
    has rooms: list = [];
    
    can collect_rooms with SmartHome entry {
        visit [-->](`?Room);
    }
    
    can gather_room_info with Room entry {
        # Count devices in this room
        device_count = 0;
        for device in [-->](`?Device) {
            device_count += 1;
        }
        
        self.rooms.append({
            "room_id": here.room_id,
            "name": here.name,
            "floor": here.floor,
            "device_count": device_count
        });
    }
    
    can report_rooms with `root exit {
        report {
            "total_rooms": len(self.rooms),
            "rooms": self.rooms
        };
    }
}