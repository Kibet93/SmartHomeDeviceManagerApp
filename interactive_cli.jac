"""
Interactive CLI for Smart Home Device Manager
Provides a user-friendly command-line interface
"""

import:jac from smart_home {
    init_home,
    add_device,
    list_devices,
    control_device,
    get_status,
    remove_device,
    system_summary,
    add_room,
    list_rooms
}

# Walker to display menu and handle user interaction
walker interactive_menu {
    has initialized: bool = False;
    
    can show_menu with `root entry {
        if not self.initialized {
            print("\n" + "="*60);
            print("  SMART HOME DEVICE MANAGER - Interactive CLI");
            print("="*60);
            print("\nInitializing system...");
            root spawn init_home(home_name="My Smart Home");
            self.initialized = True;
            
            # Add some sample devices for demonstration
            print("\nAdding sample devices...");
            root spawn add_device(
                room_name="Living Room",
                device_type="light",
                device_name="Main Light",
                device_id="light_001"
            );
            root spawn add_device(
                room_name="Living Room",
                device_type="thermostat",
                device_name="Main Thermostat",
                device_id="thermo_001"
            );
            root spawn add_device(
                room_name="Bedroom",
                device_type="light",
                device_name="Bedroom Light",
                device_id="light_002"
            );
            root spawn add_device(
                room_name="Garage",
                device_type="lock",
                device_name="Garage Lock",
                device_id="lock_001"
            );
            print("\nSystem initialized with sample devices!");
        }
        
        print("\n" + "="*60);
        print("MAIN MENU");
        print("="*60);
        print("1.  List All Devices");
        print("2.  List Devices by Room");
        print("3.  List Devices by Type");
        print("4.  Add New Device");
        print("5.  Remove Device");
        print("6.  Control Device - Turn On");
        print("7.  Control Device - Turn Off");
        print("8.  Control Light - Set Brightness");
        print("9.  Control Light - Set Color");
        print("10. Control Thermostat - Set Temperature");
        print("11. Control Thermostat - Set Mode");
        print("12. Control Lock - Lock");
        print("13. Control Lock - Unlock");
        print("14. Get Device Status");
        print("15. List All Rooms");
        print("16. Add New Room");
        print("17. System Summary");
        print("18. Exit");
        print("="*60);
    }
}

with entry {
    root spawn interactive_menu();
    
    print("\n📝 Usage Instructions:");
    print("This is an interactive CLI template. To use it:");
    print("\n1. The system has been initialized with sample devices");
    print("2. You can now use individual walker commands to interact");
    print("\n📌 Quick Examples:");
    print("\n   List all devices:");
    print("   jac run -m smart_home -w list_devices");
    print("\n   Control a device:");
    print("   jac run -m smart_home -w control_device -c 'device_id=\"light_001\", action=\"on\"'");
    print("\n   Get system summary:");
    print("   jac run -m smart_home -w system_summary");
    print("\n   Add a device:");
    print("   jac run -m smart_home -w add_device -c 'room_name=\"Living Room\", device_type=\"light\", device_name=\"New Light\", device_id=\"light_003\"'");
    
    print("\n" + "="*60);
    print("DEMONSTRATION - Running Common Operations");
    print("="*60);
    
    print("\n1️⃣  Listing all devices:");
    root spawn list_devices();
    
    print("\n2️⃣  Turning on Living Room light:");
    root spawn control_device(device_id="light_001", action="on");
    
    print("\n3️⃣  Setting light brightness to 75%:");
    root spawn control_device(device_id="light_001", action="set_brightness", value=75);
    
    print("\n4️⃣  Setting thermostat temperature to 23°C:");
    root spawn control_device(device_id="thermo_001", action="set_temp", value=23.0);
    
    print("\n5️⃣  Locking the garage:");
    root spawn control_device(device_id="lock_001", action="lock");
    
    print("\n6️⃣  Getting status of Main Light:");
    root spawn get_status(device_id="light_001");
    
    print("\n7️⃣  Listing all rooms:");
    root spawn list_rooms();
    
    print("\n8️⃣  System Summary:");
    root spawn system_summary();
    
    print("\n9️⃣  Devices in Living Room:");
    root spawn list_devices(filter_room="Living Room");
    
    print("\n🔟 All lights in the system:");
    root spawn list_devices(filter_type="light");
    
    print("\n" + "="*60);
    print("✅ Demonstration Complete!");
    print("="*60);
    print("\nYou can now use the walker commands shown above to interact");
    print("with your smart home system. Modify the parameters as needed.");
    print("\n💡 Tip: Check README.md for complete API documentation");
}