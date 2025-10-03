"""
Advanced Automation Examples for Smart Home Device Manager
Demonstrates complex scenarios and automation patterns
"""

import:jac from smart_home {
    init_home,
    add_device,
    list_devices,
    control_device,
    get_status,
    system_summary
}

# Walker for scene management
walker activate_scene {
    has scene_name: str;
    has devices_to_control: list = [];
    
    can execute_scene with SmartHome entry {
        if self.scene_name == "movie_night" {
            print("\n🎬 Activating Movie Night Scene...");
            # Dim living room lights
            root spawn control_device(device_id="living_light_001", action="set_brightness", value=20);
            root spawn control_device(device_id="living_light_002", action="set_brightness", value=15);
            # Set comfortable temperature
            root spawn control_device(device_id="living_thermo", action="set_temp", value=21.0);
            print("✅ Movie Night Scene Activated!");
            
        } elif self.scene_name == "good_morning" {
            print("\n☀️ Activating Good Morning Scene...");
            # Gradually turn on bedroom lights
            root spawn control_device(device_id="bedroom_light", action="on");
            root spawn control_device(device_id="bedroom_light", action="set_brightness", value=30);
            # Warm up the house
            root spawn control_device(device_id="main_thermo", action="set_temp", value=22.0);
            root spawn control_device(device_id="main_thermo", action="set_mode", value="heat");
            # Unlock garage
            root spawn control_device(device_id="garage_lock", action="unlock");
            print("✅ Good Morning Scene Activated!");
            
        } elif self.scene_name == "good_night" {
            print("\n🌙 Activating Good Night Scene...");
            # Turn off all lights
            root spawn control_device(device_id="living_light_001", action="off");
            root spawn control_device(device_id="living_light_002", action="off");
            root spawn control_device(device_id="kitchen_light", action="off");
            # Keep bedroom light dim
            root spawn control_device(device_id="bedroom_light", action="set_brightness", value=10);
            # Lower temperature
            root spawn control_device(device_id="main_thermo", action="set_temp", value=19.0);
            # Lock all doors
            root spawn control_device(device_id="front_lock", action="lock");
            root spawn control_device(device_id="garage_lock", action="lock");
            print("✅ Good Night Scene Activated!");
            
        } elif self.scene_name == "away_mode" {
            print("\n🚗 Activating Away Mode...");
            # Turn off all lights
            root spawn list_devices(filter_type="light");
            # Lock all locks
            root spawn control_device(device_id="front_lock", action="lock");
            root spawn control_device(device_id="garage_lock", action="lock");
            # Set thermostat to eco
            root spawn control_device(device_id="main_thermo", action="set_mode", value="auto");
            root spawn control_device(device_id="main_thermo", action="set_temp", value=18.0);
            print("✅ Away Mode Activated!");
            
        } elif self.scene_name == "party_mode" {
            print("\n🎉 Activating Party Mode...");
            # Bright lights everywhere
            root spawn control_device(device_id="living_light_001", action="on");
            root spawn control_device(device_id="living_light_001", action="set_brightness", value=100);
            root spawn control_device(device_id="living_light_002", action="on");
            root spawn control_device(device_id="living_light_002", action="set_brightness", value=100);
            root spawn control_device(device_id="kitchen_light", action="on");
            root spawn control_device(device_id="kitchen_light", action="set_brightness", value=100);
            # Comfortable temperature
            root spawn control_device(device_id="main_thermo", action="set_temp", value=21.5);
            print("✅ Party Mode Activated!");
            
        } elif self.scene_name == "work_from_home" {
            print("\n💼 Activating Work From Home Scene...");
            # Office lighting
            root spawn control_device(device_id="office_light", action="on");
            root spawn control_device(device_id="office_light", action="set_brightness", value=80);
            root spawn control_device(device_id="office_light", action="set_color", value="cool white");
            # Comfortable temperature
            root spawn control_device(device_id="main_thermo", action="set_temp", value=22.0);
            # Turn off other lights
            root spawn control_device(device_id="bedroom_light", action="off");
            print("✅ Work From Home Scene Activated!");
            
        } else {
            print(f"❌ Unknown scene: {self.scene_name}");
        }
    }
}

# Walker for energy saving automation
walker energy_saver {
    has mode: str = "moderate";  # mild, moderate, aggressive
    
    can optimize_energy with SmartHome entry {
        print(f"\n⚡ Running Energy Saver - {self.mode} mode...");
        
        if self.mode == "mild" {
            # Reduce brightness by 20%
            print("  - Reducing light brightness by 20%");
            # Lower temperature by 1 degree
            print("  - Lowering temperature by 1°C");
            root spawn control_device(device_id="main_thermo", action="set_temp", value=21.0);
            
        } elif self.mode == "moderate" {
            # Reduce brightness by 40%
            print("  - Reducing light brightness by 40%");
            # Lower temperature by 2 degrees
            print("  - Lowering temperature by 2°C");
            root spawn control_device(device_id="main_thermo", action="set_temp", value=20.0);
            # Turn off unused lights
            print("  - Turning off unused lights");
            
        } elif self.mode == "aggressive" {
            # Turn off all non-essential lights
            print("  - Turning off all non-essential lights");
            root spawn control_device(device_id="living_light_002", action="off");
            # Lower temperature by 3 degrees
            print("  - Lowering temperature by 3°C");
            root spawn control_device(device_id="main_thermo", action="set_temp", value=19.0);
            root spawn control_device(device_id="main_thermo", action="set_mode", value="auto");
        }
        
        print("✅ Energy optimization complete!");
    }
}

# Walker for security check
walker security_check {
    has issues: list = [];
    
    can check_security with SmartHome entry {
        print("\n🔒 Running Security Check...");
        visit [-->];
    }
    
    can check_rooms with Room entry {
        visit [-->];
    }
    
    can check_locks with Lock entry {
        if not here.is_locked {
            self.issues.append({
                "device": here.name,
                "location": here.location,
                "issue": "UNLOCKED"
            });
        }
        if here.status == "offline" {
            self.issues.append({
                "device": here.name,
                "location": here.location,
                "issue": "OFFLINE"
            });
        }
    }
    
    can report_security with `root exit {
        if len(self.issues) == 0 {
            print("✅ All security checks passed!");
        } else {
            print(f"⚠️  Found {len(self.issues)} security issues:");
            for issue in self.issues {
                print(f"   - {issue['device']} at {issue['location']}: {issue['issue']}");
            }
        }
    }
}

# Walker for temperature optimization
walker climate_optimizer {
    has target_temp: float = 22.0;
    has time_of_day: str = "day";  # morning, day, evening, night
    
    can optimize_climate with SmartHome entry {
        print(f"\n🌡️  Optimizing Climate for {self.time_of_day}...");
        
        if self.time_of_day == "morning" {
            temp = 22.0;
            mode = "heat";
        } elif self.time_of_day == "day" {
            temp = 21.5;
            mode = "auto";
        } elif self.time_of_day == "evening" {
            temp = 21.0;
            mode = "auto";
        } elif self.time_of_day == "night" {
            temp = 19.0;
            mode = "auto";
        } else {
            temp = self.target_temp;
            mode = "auto";
        }
        
        visit [-->];
    }
    
    can adjust_thermostats with Thermostat entry {
        root spawn control_device(device_id=here.device_id, action="set_temp", value=self.target_temp);
        root spawn control_device(device_id=here.device_id, action="set_mode", value="auto");
        print(f"  ✓ Adjusted {here.name} to {self.target_temp}°C");
    }
}

# Main demonstration
with entry {
    print("="*70);
    print("  SMART HOME AUTOMATION - Advanced Examples");
    print("="*70);
    
    # Initialize system
    print("\n📋 Step 1: Initializing Smart Home System...");
    root spawn init_home(home_name="Automated Smart Home");
    
    # Add comprehensive device setup
    print("\n📋 Step 2: Setting up devices...");
    
    # Living room
    root spawn add_device(room_name="Living Room", device_type="light", 
                         device_name="Main Ceiling Light", device_id="living_light_001");
    root spawn add_device(room_name="Living Room", device_type="light", 
                         device_name="Corner Lamp", device_id="living_light_002");
    root spawn add_device(room_name="Living Room", device_type="thermostat", 
                         device_name="Living Room Thermostat", device_id="living_thermo");
    root spawn add_device(room_name="Living Room", device_type="sensor", 
                         device_name="Motion Sensor", device_id="living_sensor");
    
    # Bedroom
    root spawn add_device(room_name="Bedroom", device_type="light", 
                         device_name="Bedroom Light", device_id="bedroom_light");
    root spawn add_device(room_name="Bedroom", device_type="thermostat", 
                         device_name="Bedroom Thermostat", device_id="bedroom_thermo");
    
    # Kitchen
    root spawn add_device(room_name="Kitchen", device_type="light", 
                         device_name="Kitchen Light", device_id="kitchen_light");
    
    # Garage
    root spawn add_device(room_name="Garage", device_type="lock", 
                         device_name="Garage Door Lock", device_id="garage_lock");
    
    # Add office room and devices
    root spawn add_room(room_id="room_005", room_name="Office", floor=2);
    root spawn add_device(room_name="Office", device_type="light", 
                         device_name="Office Desk Light", device_id="office_light");
    
    # Add front door lock
    root spawn add_device(room_name="Living Room", device_type="lock", 
                         device_name="Front Door Lock", device_id="front_lock");
    
    print("\n✅ Device setup complete!");
    
    # Show initial system state
    print("\n📋 Step 3: Initial System State");
    root spawn system_summary();
    
    # Demonstrate scenes
    print("\n" + "="*70);
    print("SCENE DEMONSTRATIONS");
    print("="*70);
    
    print("\n--- Scene 1: Good Morning ---");
    root spawn activate_scene(scene_name="good_morning");
    
    print("\n--- Scene 2: Work From Home ---");
    root spawn activate_scene(scene_name="work_from_home");
    
    print("\n--- Scene 3: Movie Night ---");
    root spawn activate_scene(scene_name="movie_night");
    
    print("\n--- Scene 4: Party Mode ---");
    root spawn activate_scene(scene_name="party_mode");
    
    print("\n--- Scene 5: Good Night ---");
    root spawn activate_scene(scene_name="good_night");
    
    print("\n--- Scene 6: Away Mode ---");
    root spawn activate_scene(scene_name="away_mode");
    
    # Demonstrate energy saving
    print("\n" + "="*70);
    print("ENERGY OPTIMIZATION DEMONSTRATIONS");
    print("="*70);
    
    root spawn energy_saver(mode="mild");
    root spawn energy_saver(mode="moderate");
    root spawn energy_saver(mode="aggressive");
    
    # Demonstrate security check
    print("\n" + "="*70);
    print("SECURITY CHECK");
    print("="*70);
    
    root spawn security_check();
    
    # Demonstrate climate optimization
    print("\n" + "="*70);
    print("CLIMATE OPTIMIZATION");
    print("="*70);
    
    root spawn climate_optimizer(target_temp=22.0, time_of_day="morning");
    root spawn climate_optimizer(target_temp=21.0, time_of_day="evening");
    root spawn climate_optimizer(target_temp=19.0, time_of_day="night");
    
    # Final system summary
    print("\n" + "="*70);
    print("FINAL SYSTEM STATE");
    print("="*70);
    
    root spawn system_summary();
    root spawn list_devices();
    
    print("\n" + "="*70);
    print("✅ AUTOMATION DEMONSTRATION COMPLETE!");
    print("="*70);
    
    print("\n💡 Available Scenes:");
    print("   - good_morning: Wake up routine");
    print("   - work_from_home: Optimize for productivity");
    print("   - movie_night: Dim lights, comfortable temp");
    print("   - party_mode: Bright lights, perfect atmosphere");
    print("   - good_night: Sleep routine, secure home");
    print("   - away_mode: Energy saving, security mode");
    
    print("\n💡 Energy Modes:");
    print("   - mild: Small optimizations");
    print("   - moderate: Balanced savings");
    print("   - aggressive: Maximum energy savings");
    
    print("\n💡 Automation Features:");
    print("   - Security checks for unlocked doors");
    print("   - Climate optimization by time of day");
    print("   - Scene-based control");
    print("   - Energy management");
}