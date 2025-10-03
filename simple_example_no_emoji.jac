"""
Simple Example - Smart Home Device Manager
Perfect for beginners to understand the basics
"""

import:jac from smart_home {
    init_home,
    add_device,
    list_devices,
    control_device,
    get_status,
    system_summary
}

with entry {
    print("="*60);
    print("  SIMPLE SMART HOME EXAMPLE");
    print("="*60);
    
    # Step 1: Initialize the smart home
    print("\n[Step 1] Creating your smart home...");
    root spawn init_home(home_name="My First Smart Home");
    print("[OK] Smart home created with default rooms!");
    
    # Step 2: Add a light to the living room
    print("\n[Step 2] Adding a light to the Living Room...");
    root spawn add_device(
        room_name="Living Room",
        device_type="light",
        device_name="My First Light",
        device_id="light_001"
    );
    print("[OK] Light added!");
    
    # Step 3: Add a thermostat
    print("\n[Step 3] Adding a thermostat...");
    root spawn add_device(
        room_name="Living Room",
        device_type="thermostat",
        device_name="My Thermostat",
        device_id="thermo_001"
    );
    print("[OK] Thermostat added!");
    
    # Step 4: List all devices
    print("\n[Step 4] Showing all devices...");
    root spawn list_devices();
    
    # Step 5: Turn on the light
    print("\n[Step 5] Turning on the light...");
    root spawn control_device(device_id="light_001", action="on");
    print("[OK] Light is now ON!");
    
    # Step 6: Set light brightness
    print("\n[Step 6] Setting light brightness to 50%...");
    root spawn control_device(device_id="light_001", action="set_brightness", value=50);
    print("[OK] Brightness set!");
    
    # Step 7: Set thermostat temperature
    print("\n[Step 7] Setting temperature to 22 degrees C...");
    root spawn control_device(device_id="thermo_001", action="set_temp", value=22.0);
    print("[OK] Temperature set!");
    
    # Step 8: Check device status
    print("\n[Step 8] Checking light status...");
    root spawn get_status(device_id="light_001");
    
    # Step 9: Get system summary
    print("\n[Step 9] Getting system summary...");
    root spawn system_summary();
    
    # Step 10: Turn off the light
    print("\n[Step 10] Turning off the light...");
    root spawn control_device(device_id="light_001", action="off");
    print("[OK] Light is now OFF!");
    
    print("\n" + "="*60);
    print("  CONGRATULATIONS!");
    print("="*60);
    print("\nYou've successfully:");
    print("  * Created a smart home");
    print("  * Added devices (light and thermostat)");
    print("  * Controlled devices (on/off, brightness, temperature)");
    print("  * Checked device status");
    print("  * Viewed system summary");
    
    print("\nNext Steps:");
    print("  1. Try adding more devices");
    print("  2. Experiment with different rooms");
    print("  3. Check out test_smart_home.jac for more examples");
    print("  4. Explore automation_examples.jac for advanced features");
    
    print("\nLearn More:");
    print("  - Read QUICKSTART.md for detailed guide");
    print("  - Check README.md for complete documentation");
    print("  - See PROJECT_OVERVIEW.md for architecture details");
    
    print("\n" + "="*60);
}