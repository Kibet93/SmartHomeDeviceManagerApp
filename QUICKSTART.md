# Quick Start Guide - Smart Home Device Manager

## Installation

### Step 1: Install JAC (Jac Language)

```bash
pip install jaclang
```

### Step 2: Verify Installation

```bash
jac --version
```

## Running the Application

### Option 1: Run the Test Suite (Recommended for First Time)

This will demonstrate all features:

```bash
jac run test_smart_home.jac
```

### Option 2: Run the Interactive CLI

This provides a guided demonstration:

```bash
jac run interactive_cli.jac
```

### Option 3: Use Individual Commands

#### Initialize the System
```bash
jac run smart_home.jac
```

Then spawn walkers:

```jac
root spawn init_home(home_name="My Smart Home");
```

## Common Operations

### 1. List All Devices
```bash
# Create a simple script or use the test file
# The list_devices walker will show all devices
```

### 2. Add a Device

**Add a Light:**
```jac
root spawn add_device(
    room_name="Living Room",
    device_type="light",
    device_name="Ceiling Light",
    device_id="light_001"
);
```

**Add a Thermostat:**
```jac
root spawn add_device(
    room_name="Living Room",
    device_type="thermostat",
    device_name="Main Thermostat",
    device_id="thermo_001"
);
```

**Add a Lock:**
```jac
root spawn add_device(
    room_name="Front Door",
    device_type="lock",
    device_name="Front Door Lock",
    device_id="lock_001"
);
```

**Add a Sensor:**
```jac
root spawn add_device(
    room_name="Living Room",
    device_type="sensor",
    device_name="Motion Sensor",
    device_id="sensor_001"
);
```

### 3. Control Devices

**Turn On/Off:**
```jac
root spawn control_device(device_id="light_001", action="on");
root spawn control_device(device_id="light_001", action="off");
```

**Adjust Light Brightness:**
```jac
root spawn control_device(device_id="light_001", action="set_brightness", value=75);
```

**Change Light Color:**
```jac
root spawn control_device(device_id="light_001", action="set_color", value="warm white");
```

**Set Thermostat Temperature:**
```jac
root spawn control_device(device_id="thermo_001", action="set_temp", value=23.5);
```

**Set Thermostat Mode:**
```jac
root spawn control_device(device_id="thermo_001", action="set_mode", value="heat");
```

**Lock/Unlock:**
```jac
root spawn control_device(device_id="lock_001", action="lock");
root spawn control_device(device_id="lock_001", action="unlock");
```

### 4. Get Device Status

**Single Device:**
```jac
root spawn get_status(device_id="light_001");
```

**All Devices:**
```jac
root spawn get_status();
```

### 5. Filter Devices

**By Room:**
```jac
root spawn list_devices(filter_room="Living Room");
```

**By Type:**
```jac
root spawn list_devices(filter_type="light");
```

### 6. Room Management

**Add a Room:**
```jac
root spawn add_room(room_id="room_005", room_name="Office", floor=2);
```

**List All Rooms:**
```jac
root spawn list_rooms();
```

### 7. System Overview

**Get Summary:**
```jac
root spawn system_summary();
```

This shows:
- Total devices
- Online devices
- Active devices
- Devices by type
- Devices by room

### 8. Remove a Device

```jac
root spawn remove_device(device_id="light_001");
```

## Using the Python API (Optional)

If you prefer Python, you can use the wrapper:

```python
from smart_home_api import SmartHomeAPI

# Create API instance
api = SmartHomeAPI()

# Initialize
api.initialize("My Smart Home")

# Add devices
api.add_device("Living Room", "light", "Main Light", "light_001")

# Control devices
api.turn_on("light_001")
api.set_brightness("light_001", 75)

# Get status
api.get_status("light_001")

# System summary
api.system_summary()
```

## Example Scenarios

### Morning Routine
```jac
# Turn on bedroom light at 50%
root spawn control_device(device_id="bedroom_light", action="on");
root spawn control_device(device_id="bedroom_light", action="set_brightness", value=50);

# Set comfortable temperature
root spawn control_device(device_id="main_thermo", action="set_temp", value=22.0);

# Unlock garage
root spawn control_device(device_id="garage_lock", action="unlock");
```

### Leaving Home
```jac
# Turn off all lights (get list first, then turn off each)
root spawn list_devices(filter_type="light");

# Lock all doors
root spawn control_device(device_id="front_lock", action="lock");
root spawn control_device(device_id="garage_lock", action="lock");

# Set thermostat to eco mode
root spawn control_device(device_id="main_thermo", action="set_mode", value="auto");
```

### Movie Night
```jac
# Dim living room lights
root spawn control_device(device_id="living_light", action="set_brightness", value=20);

# Adjust temperature
root spawn control_device(device_id="main_thermo", action="set_temp", value=21.0);
```

## Troubleshooting

### JAC Not Found
```bash
# Install JAC
pip install jaclang

# Or upgrade
pip install --upgrade jaclang
```

### Walker Not Executing
- Make sure you've initialized the system first with `init_home`
- Check that device IDs match exactly
- Verify room names are correct (case-sensitive)

### Device Not Found
- Use `list_devices()` to see all available devices
- Check the device_id spelling
- Ensure the device was added successfully

## Next Steps

1. **Explore the Code**: Open `smart_home.jac` to see the implementation
2. **Customize**: Add your own device types or features
3. **Extend**: Create automation rules or schedules
4. **Integrate**: Connect to real smart home APIs

## Resources

- **Full Documentation**: See `README.md`
- **JAC Documentation**: https://www.jac-lang.org/docs
- **Example Code**: Check `test_smart_home.jac` for comprehensive examples

## Support

For issues or questions:
1. Check the README.md for detailed API documentation
2. Review the test_smart_home.jac for usage examples
3. Consult JAC language documentation for syntax questions

---

**Happy Smart Home Managing! 🏠✨**