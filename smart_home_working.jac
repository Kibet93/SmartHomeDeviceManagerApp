"""
Smart Home Device Manager - Working Implementation
"""

# Device Node
node Device {
    has device_id: str;
    has name: str;
    has device_type: str;
    has is_on: bool = False;
}

# Light Device
node Light :Device: {
    has brightness: int = 0;
    has color: str = "white";
}

# Thermostat Device
node Thermostat :Device: {
    has target_temp: float = 22.0;
    has mode: str = "auto";
}

# Room Node
node Room {
    has room_name: str;
}

# Smart Home Root
node SmartHome {
    has home_name: str;
}

# Edge definitions
edge has_room {}
edge contains_device {}

# Initialize home walker
walker init_home {
    has home_name: str;
    
    can create_home with `root entry {
        home = here ++> SmartHome(home_name=self.home_name);
        
        # Create default rooms
        living_room = Room(room_name="Living Room");
        home ++> living_room;
        
        bedroom = Room(room_name="Bedroom");
        home ++> bedroom;
        
        kitchen = Room(room_name="Kitchen");
        home ++> kitchen;
        
        print(f"Smart Home '{self.home_name}' created with 3 rooms!");
    }
}

# Add device walker
walker add_device {
    has room_name: str;
    has device_type: str;
    has device_name: str;
    has device_id: str;
    
    can start with `root entry {
        visit [-->](`?SmartHome);
    }
    
    can find_room with SmartHome entry {
        visit [-->](`?Room);
    }
    
    can add_to_room with Room entry {
        if here.room_name == self.room_name {
            if self.device_type == "light" {
                device = Light(
                    device_id=self.device_id,
                    name=self.device_name,
                    device_type="light"
                );
                here ++> device;
                print(f"Light '{self.device_name}' added to {self.room_name}");
            } elif self.device_type == "thermostat" {
                device = Thermostat(
                    device_id=self.device_id,
                    name=self.device_name,
                    device_type="thermostat"
                );
                here ++> device;
                print(f"Thermostat '{self.device_name}' added to {self.room_name}");
            }
            disengage;
        }
    }
}

# List devices walker
walker list_devices {
    can start with `root entry {
        visit [-->](`?SmartHome);
    }
    
    can list_from_home with SmartHome entry {
        print("\n=== All Devices ===");
        visit [-->](`?Room);
    }
    
    can list_from_room with Room entry {
        print(f"\n{here.room_name}:");
        visit [-->](`?Device);
    }
    
    can show_device with Device entry {
        status = "ON" if here.is_on else "OFF";
        print(f"  - {here.name} ({here.device_id}): {status}");
        
        if here.device_type == "light" {
            print(f"    Brightness: {here.brightness}%, Color: {here.color}");
        } elif here.device_type == "thermostat" {
            print(f"    Target: {here.target_temp}C, Mode: {here.mode}");
        }
    }
}

# Control device walker
walker control_device {
    has device_id: str;
    has action: str;
    has value: float = 0.0;
    
    can start with `root entry {
        visit [-->](`?SmartHome);
    }
    
    can search_home with SmartHome entry {
        visit [-->](`?Room);
    }
    
    can search_room with Room entry {
        visit [-->](`?Device);
    }
    
    can control with Device entry {
        if here.device_id == self.device_id {
            if self.action == "on" {
                here.is_on = True;
                print(f"Device {here.name} turned ON");
            } elif self.action == "off" {
                here.is_on = False;
                print(f"Device {here.name} turned OFF");
            } elif self.action == "set_brightness" and here.device_type == "light" {
                here.brightness = int(self.value);
                print(f"Brightness set to {int(self.value)}%");
            } elif self.action == "set_temp" and here.device_type == "thermostat" {
                here.target_temp = self.value;
                print(f"Temperature set to {self.value}C");
            }
            disengage;
        }
    }
}

# Get status walker
walker get_status {
    has device_id: str = "";
    
    can start with `root entry {
        visit [-->](`?SmartHome);
    }
    
    can search_home with SmartHome entry {
        if self.device_id == "" {
            print("\n=== System Status ===");
        }
        visit [-->](`?Room);
    }
    
    can search_room with Room entry {
        visit [-->](`?Device);
    }
    
    can show_status with Device entry {
        if self.device_id == "" or here.device_id == self.device_id {
            status = "ON" if here.is_on else "OFF";
            print(f"\nDevice: {here.name}");
            print(f"  ID: {here.device_id}");
            print(f"  Type: {here.device_type}");
            print(f"  Status: {status}");
            
            if here.device_type == "light" {
                print(f"  Brightness: {here.brightness}%");
                print(f"  Color: {here.color}");
            } elif here.device_type == "thermostat" {
                print(f"  Target Temp: {here.target_temp}C");
                print(f"  Mode: {here.mode}");
            }
            
            if self.device_id != "" {
                disengage;
            }
        }
    }
}

# System summary walker
walker system_summary {
    has device_count: int = 0;
    has on_count: int = 0;
    has room_count: int = 0;
    
    can start with `root entry {
        visit [-->](`?SmartHome);
    }
    
    can count_rooms with SmartHome entry {
        print("\n=== System Summary ===");
        print(f"Home: {here.home_name}");
        visit [-->](`?Room);
    }
    
    can count_in_room with Room entry {
        self.room_count += 1;
        visit [-->](`?Device);
    }
    
    can count_devices with Device entry {
        self.device_count += 1;
        if here.is_on {
            self.on_count += 1;
        }
    }
    
    can report with `root exit {
        print(f"Total Rooms: {self.room_count}");
        print(f"Total Devices: {self.device_count}");
        print(f"Devices ON: {self.on_count}");
        print(f"Devices OFF: {self.device_count - self.on_count}");
    }
}

# Main entry point
with entry {
    print("="*60);
    print("  SMART HOME DEVICE MANAGER");
    print("="*60);
    
    # Initialize
    print("\n[Step 1] Creating smart home...");
    root spawn init_home(home_name="My Smart Home");
    
    # Add devices
    print("\n[Step 2] Adding devices...");
    root spawn add_device(
        room_name="Living Room",
        device_type="light",
        device_name="Main Light",
        device_id="light_001"
    );
    
    root spawn add_device(
        room_name="Living Room",
        device_type="thermostat",
        device_name="Living Room Thermostat",
        device_id="thermo_001"
    );
    
    root spawn add_device(
        room_name="Bedroom",
        device_type="light",
        device_name="Bedroom Light",
        device_id="light_002"
    );
    
    # List all devices
    print("\n[Step 3] Listing all devices...");
    root spawn list_devices();
    
    # Control devices
    print("\n[Step 4] Controlling devices...");
    root spawn control_device(device_id="light_001", action="on");
    root spawn control_device(device_id="light_001", action="set_brightness", value=75.0);
    root spawn control_device(device_id="thermo_001", action="on");
    root spawn control_device(device_id="thermo_001", action="set_temp", value=23.5);
    
    # Get status
    print("\n[Step 5] Checking device status...");
    root spawn get_status(device_id="light_001");
    
    # System summary
    print("\n[Step 6] Getting system summary...");
    root spawn system_summary();
    
    print("\n" + "="*60);
    print("  Demo Complete!");
    print("="*60);
}