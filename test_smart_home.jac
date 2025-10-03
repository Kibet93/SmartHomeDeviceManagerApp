"""
Test file for Smart Home Device Manager
Demonstrates usage of all features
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

with entry {
    # Initialize the smart home system
    root spawn init_home(home_name="My Smart Home");
    
    # List all rooms
    print("\n=== Listing Rooms ===");
    root spawn list_rooms();
    
    # Add devices to different rooms
    print("\n=== Adding Devices ===");
    
    # Add lights
    root spawn add_device(
        room_name="Living Room",
        device_type="light",
        device_name="Main Ceiling Light",
        device_id="light_001"
    );
    
    root spawn add_device(
        room_name="Living Room",
        device_type="light",
        device_name="Table Lamp",
        device_id="light_002"
    );
    
    root spawn add_device(
        room_name="Bedroom",
        device_type="light",
        device_name="Bedroom Light",
        device_id="light_003"
    );
    
    # Add thermostat
    root spawn add_device(
        room_name="Living Room",
        device_type="thermostat",
        device_name="Main Thermostat",
        device_id="thermo_001"
    );
    
    # Add locks
    root spawn add_device(
        room_name="Garage",
        device_type="lock",
        device_name="Garage Door Lock",
        device_id="lock_001"
    );
    
    # Add sensors
    root spawn add_device(
        room_name="Living Room",
        device_type="sensor",
        device_name="Motion Sensor",
        device_id="sensor_001"
    );
    
    root spawn add_device(
        room_name="Kitchen",
        device_type="sensor",
        device_name="Temperature Sensor",
        device_id="sensor_002"
    );
    
    # List all devices
    print("\n=== Listing All Devices ===");
    root spawn list_devices();
    
    # Control devices
    print("\n=== Controlling Devices ===");
    
    # Turn on a light
    root spawn control_device(device_id="light_001", action="on");
    
    # Set brightness
    root spawn control_device(device_id="light_001", action="set_brightness", value=75);
    
    # Set color
    root spawn control_device(device_id="light_001", action="set_color", value="warm white");
    
    # Turn on another light
    root spawn control_device(device_id="light_002", action="on");
    root spawn control_device(device_id="light_002", action="set_brightness", value=50);
    
    # Control thermostat
    root spawn control_device(device_id="thermo_001", action="set_temp", value=23.5);
    root spawn control_device(device_id="thermo_001", action="set_mode", value="heat");
    
    # Control lock
    root spawn control_device(device_id="lock_001", action="unlock");
    
    # Get device status
    print("\n=== Getting Device Status ===");
    root spawn get_status(device_id="light_001");
    root spawn get_status(device_id="thermo_001");
    root spawn get_status(device_id="lock_001");
    
    # List devices by room
    print("\n=== Devices in Living Room ===");
    root spawn list_devices(filter_room="Living Room");
    
    # List devices by type
    print("\n=== All Lights ===");
    root spawn list_devices(filter_type="light");
    
    # System summary
    print("\n=== System Summary ===");
    root spawn system_summary();
    
    # Add a new room
    print("\n=== Adding New Room ===");
    root spawn add_room(room_id="room_005", room_name="Office", floor=2);
    
    # Add device to new room
    root spawn add_device(
        room_name="Office",
        device_type="light",
        device_name="Desk Lamp",
        device_id="light_004"
    );
    
    # List rooms again
    print("\n=== Updated Room List ===");
    root spawn list_rooms();
    
    # Remove a device
    print("\n=== Removing Device ===");
    root spawn remove_device(device_id="light_002");
    
    # Final system summary
    print("\n=== Final System Summary ===");
    root spawn system_summary();
    
    print("\n=== All Devices After Removal ===");
    root spawn list_devices();
}