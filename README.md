# Smart Home Device Manager - JAC Implementation

A comprehensive smart home device management system built with JAC (Jac language), featuring graph-based architecture for managing various smart home devices including lights, thermostats, locks, and sensors.

## Features

### Device Management
- **Add Devices**: Add new devices to specific rooms
- **Remove Devices**: Remove devices from the system
- **List Devices**: View all devices with filtering options
- **Device Status**: Monitor real-time device status

### Device Types Supported
1. **Lights**
   - On/Off control
   - Brightness adjustment (0-100%)
   - Color settings

2. **Thermostats**
   - Temperature monitoring (current/target)
   - Mode control (auto, heat, cool, off)
   - Temperature adjustment

3. **Locks**
   - Lock/Unlock control
   - Status monitoring

4. **Sensors**
   - Motion sensors
   - Temperature sensors
   - Humidity sensors
   - Door sensors
   - Value monitoring and last triggered time

### Room Management
- Create and organize rooms
- Assign devices to specific rooms
- View devices by room
- Multi-floor support

### System Features
- Real-time device control
- Status monitoring and reporting
- System-wide statistics
- Device filtering by room or type
- Graph-based data architecture

## Architecture

The system uses JAC's graph-based architecture:

```
Root
  └── SmartHome (home node)
       ├── Room (Living Room)
       │    ├── Light
       │    ├── Thermostat
       │    └── Sensor
       ├── Room (Bedroom)
       │    └── Light
       ├── Room (Kitchen)
       │    └── Sensor
       └── Room (Garage)
            └── Lock
```

## Installation

### Prerequisites
- JAC (Jac language) installed
- Python 3.10 or higher (for JAC runtime)

### Setup
1. Clone or download this repository
2. Ensure JAC is installed and configured
3. Navigate to the project directory

## Usage

### Running the Test Suite

```bash
jac run test_smart_home.jac
```

This will demonstrate all features of the system.

### Using Individual Walkers

#### 1. Initialize Smart Home System
```jac
root spawn init_home(home_name="My Smart Home");
```

#### 2. Add a Device
```jac
root spawn add_device(
    room_name="Living Room",
    device_type="light",
    device_name="Main Light",
    device_id="light_001"
);
```

**Device Types**: `light`, `thermostat`, `lock`, `sensor`

#### 3. List All Devices
```jac
# List all devices
root spawn list_devices();

# Filter by room
root spawn list_devices(filter_room="Living Room");

# Filter by type
root spawn list_devices(filter_type="light");
```

#### 4. Control Devices

**Light Control:**
```jac
# Turn on
root spawn control_device(device_id="light_001", action="on");

# Turn off
root spawn control_device(device_id="light_001", action="off");

# Set brightness (0-100)
root spawn control_device(device_id="light_001", action="set_brightness", value=75);

# Set color
root spawn control_device(device_id="light_001", action="set_color", value="warm white");
```

**Thermostat Control:**
```jac
# Set temperature
root spawn control_device(device_id="thermo_001", action="set_temp", value=23.5);

# Set mode (auto, heat, cool, off)
root spawn control_device(device_id="thermo_001", action="set_mode", value="heat");
```

**Lock Control:**
```jac
# Lock
root spawn control_device(device_id="lock_001", action="lock");

# Unlock
root spawn control_device(device_id="lock_001", action="unlock");
```

#### 5. Get Device Status
```jac
# Get specific device status
root spawn get_status(device_id="light_001");

# Get all device statuses
root spawn get_status();
```

#### 6. Remove a Device
```jac
root spawn remove_device(device_id="light_001");
```

#### 7. Add a Room
```jac
root spawn add_room(
    room_id="room_005",
    room_name="Office",
    floor=2
);
```

#### 8. List Rooms
```jac
root spawn list_rooms();
```

#### 9. System Summary
```jac
root spawn system_summary();
```

This provides:
- Total device count
- Online device count
- Active device count
- Devices by type
- Devices by room

## API Reference

### Walkers

#### `init_home`
Initializes the smart home system with default rooms.

**Parameters:**
- `home_name` (str): Name of the smart home system

**Default Rooms:**
- Living Room (Floor 1)
- Bedroom (Floor 2)
- Kitchen (Floor 1)
- Garage (Floor 1)

#### `add_device`
Adds a new device to a specific room.

**Parameters:**
- `room_name` (str): Name of the room
- `device_type` (str): Type of device (light, thermostat, lock, sensor)
- `device_name` (str): Name of the device
- `device_id` (str): Unique identifier for the device
- `location` (str, optional): Specific location within the room

#### `list_devices`
Lists all devices with optional filtering.

**Parameters:**
- `filter_room` (str, optional): Filter by room name
- `filter_type` (str, optional): Filter by device type

#### `control_device`
Controls a device (turn on/off, adjust settings).

**Parameters:**
- `device_id` (str): Device identifier
- `action` (str): Action to perform
- `value` (any, optional): Value for the action

**Actions by Device Type:**
- **All devices**: `on`, `off`
- **Light**: `set_brightness`, `set_color`
- **Thermostat**: `set_temp`, `set_mode`
- **Lock**: `lock`, `unlock`

#### `get_status`
Gets the status of one or all devices.

**Parameters:**
- `device_id` (str, optional): Specific device ID (omit for all devices)

#### `remove_device`
Removes a device from the system.

**Parameters:**
- `device_id` (str): Device identifier

#### `add_room`
Adds a new room to the smart home.

**Parameters:**
- `room_id` (str): Unique room identifier
- `room_name` (str): Name of the room
- `floor` (int, optional): Floor number (default: 1)

#### `list_rooms`
Lists all rooms with device counts.

#### `system_summary`
Provides a comprehensive summary of the entire system.

## Data Models

### Device Node (Base)
- `device_id`: Unique identifier
- `name`: Device name
- `device_type`: Type of device
- `status`: Online/offline status
- `location`: Physical location
- `is_on`: Power state

### Light Node
Inherits from Device, adds:
- `brightness`: 0-100
- `color`: Color setting

### Thermostat Node
Inherits from Device, adds:
- `current_temp`: Current temperature
- `target_temp`: Target temperature
- `mode`: Operating mode (auto, heat, cool, off)

### Lock Node
Inherits from Device, adds:
- `is_locked`: Lock state
- `access_code`: Access code (optional)

### Sensor Node
Inherits from Device, adds:
- `sensor_type`: Type of sensor
- `value`: Current sensor value
- `unit`: Unit of measurement
- `last_triggered`: Last trigger timestamp

### Room Node
- `room_id`: Unique identifier
- `name`: Room name
- `floor`: Floor number

### SmartHome Node
- `home_name`: Name of the smart home
- `total_devices`: Total device count

## Example Scenarios

### Scenario 1: Morning Routine
```jac
# Turn on bedroom light at 50% brightness
root spawn control_device(device_id="bedroom_light", action="on");
root spawn control_device(device_id="bedroom_light", action="set_brightness", value=50);

# Set thermostat to comfortable temperature
root spawn control_device(device_id="main_thermo", action="set_temp", value=22.0);
root spawn control_device(device_id="main_thermo", action="set_mode", value="heat");

# Unlock garage
root spawn control_device(device_id="garage_lock", action="unlock");
```

### Scenario 2: Leaving Home
```jac
# Turn off all lights
root spawn list_devices(filter_type="light");
# Then turn off each light individually

# Lock all locks
root spawn control_device(device_id="garage_lock", action="lock");

# Set thermostat to eco mode
root spawn control_device(device_id="main_thermo", action="set_mode", value="auto");
```

### Scenario 3: System Monitoring
```jac
# Get system overview
root spawn system_summary();

# Check all device statuses
root spawn get_status();

# Check specific room
root spawn list_devices(filter_room="Living Room");
```

## Future Enhancements

Potential features for future versions:
- Automation rules and schedules
- Scene management (e.g., "Movie Mode", "Sleep Mode")
- Energy consumption tracking
- Device grouping and bulk operations
- Integration with external APIs
- User authentication and access control
- Historical data and analytics
- Mobile app integration
- Voice control integration
- Notification system for sensor triggers

## Contributing

Feel free to extend this system with additional device types, features, or improvements!

## License

This project is open source and available for educational and personal use.

## Support

For issues or questions about JAC language, visit the official JAC documentation.