"""
Simple test of Smart Home Device Manager
"""

include:jac smart_home;

with entry {
    print("="*60);
    print("  SMART HOME DEVICE MANAGER - DEMO");
    print("="*60);
    
    # Step 1: Initialize the smart home
    print("\n[Step 1] Creating your smart home...");
    root spawn init_home(home_name="My Smart Home");
    print("[OK] Smart home created!");
    
    # Step 2: Add a light
    print("\n[Step 2] Adding a light...");
    root spawn add_device(
        room_name="Living Room",
        device_type="light",
        device_name="Main Light",
        device_id="light_001"
    );
    print("[OK] Light added!");
    
    # Step 3: List devices
    print("\n[Step 3] Listing all devices...");
    root spawn list_devices();
    
    # Step 4: Turn on the light
    print("\n[Step 4] Turning on the light...");
    root spawn control_device(device_id="light_001", action="on");
    print("[OK] Light is ON!");
    
    # Step 5: Get system summary
    print("\n[Step 5] System summary...");
    root spawn system_summary();
    
    print("\n" + "="*60);
    print("  Demo Complete!");
    print("="*60);
}