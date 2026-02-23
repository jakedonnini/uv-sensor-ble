# Build and Flash Instructions

This guide provides detailed instructions for building, flashing, and debugging the UV Sensor BLE firmware.

## Prerequisites

Before you begin, ensure you have completed:
- ✅ SDK installation ([see sdk_setup.md](../sdk_setup.md))
- ✅ Keil µVision installed (v5.06 or later)
- ✅ ARM Compiler 5.06u7 installed
- ✅ J-Link debugger connected to DA14585 hardware
- ✅ Project files copied to SDK or paths configured

## Project Structure

```
firmware/
├── src/
│   ├── user_peripheral.c        # Main application logic
│   ├── user_peripheral.h
│   ├── user_custs1_impl.c       # Custom service implementation
│   ├── user_custs1_impl.h
│   ├── custom_profile/          # GATT profile definitions
│   │   ├── user_custs1_def.c
│   │   ├── user_custs1_def.h
│   │   ├── user_custs_config.c
│   │   └── user_custs_config.h
│   ├── config/                  # Project configuration
│   │   └── user_profiles_config.h
│   └── platform/                # Platform-specific code
│       └── user_periph_setup.c
└── Keil_5/
    ├── ble_app_peripheral.uvprojx  # Keil project file
    └── ble_app_peripheral.uvoptx   # Project options
```

## Opening the Project

### Step 1: Launch Keil µVision

1. Open Keil µVision 5
2. Go to **Project → Open Project**
3. Navigate to:
   ```
   <SDK_PATH>\projects\target_apps\ble_examples\UV_ble_app\Keil_5\
   ```
   Or if working from this repository:
   ```
   <REPO_PATH>\firmware\Keil_5\
   ```
4. Select `ble_app_peripheral.uvprojx`

### Step 2: Select Target

The project includes multiple build targets for different DA14585 variants:

- **DA14585** - Standard variant (default)
- **DA14586** - Variant with additional features
- **DA14531** - Newer, smaller variant (if applicable)

To select target:
1. Click the **Target Selector** dropdown in the toolbar
2. Select **DA14585** (or your specific chip)

## Building the Firmware

### Build Configuration

The project is preconfigured with:
- **Optimization**: Level 3 (-O3) for size/speed
- **Debug Info**: Enabled for debugging builds
- **Output**: `.bin`, `.hex`, and `.elf` files

### Build Steps

1. **Clean Previous Build** (optional but recommended)
   - Go to **Project → Clean Targets**
   - Or press: `Alt + F7`

2. **Build Project**
   - Go to **Project → Build Target**
   - Or press: `F7`
   - Watch the **Build Output** window for errors

3. **Verify Build Success**
   ```
   Build Output should show:
   "0 Error(s), X Warning(s)"
   
   Output files created:
   - out_DA14585\Objects\ble_app_peripheral_585.axf
   - out_DA14585\Objects\ble_app_peripheral_585.bin
   - out_DA14585\Objects\ble_app_peripheral_585.hex
   ```

### Common Build Issues

**Issue**: Include file not found
- **Solution**: Verify SDK paths in project options (C/C++ tab)

**Issue**: Undefined symbols
- **Solution**: Ensure all required SDK libraries are included

**Issue**: License error
- **Solution**: Keil evaluation license has code size limits; check license status

## Flashing the Firmware

### Hardware Setup

1. **Connect J-Link Debugger**
   - Connect J-Link to DA14585 SWD interface:
     - SWDIO → DA14585 SWDIO pin
     - SWCLK → DA14585 SWCLK pin
     - GND → Ground
     - VCC → 3.3V (if J-Link powers target)

2. **Power the Board**
   - Ensure DA14585 is powered (3.3V)
   - Verify LED indicators (if present)

### Flash Using Keil

1. **Configure Debug Settings**
   - Go to **Project → Options for Target**
   - Select **Debug** tab
   - Select **J-LINK/J-TRACE Cortex**
   - Click **Settings**
   - Verify:
     - CPU: Cortex-M0
     - Clock: 16MHz (or auto)
     - Reset and Run

2. **Download to Flash**
   - Go to **Flash → Download**
   - Or click the **Download** button (📥) in toolbar
   - Wait for "Application running" message

3. **Verify Flash Success**
   ```
   Output should show:
   "Programming Done."
   "Application running ..."
   ```

### Flash Using SmartSnippets Studio (Alternative)

Dialog provides SmartSnippets Studio for flashing:

1. Open SmartSnippets Studio
2. Select device (DA14585)
3. Connect to board
4. Load `.hex` or `.bin` file
5. Program to flash

### Flash Using Command Line (Advanced)

Using J-Link Commander:
```bash
JLink.exe -device Cortex-M0 -if SWD -speed 4000
> connect
> loadfile out_DA14585\Objects\ble_app_peripheral_585.hex
> r
> g
> exit
```

## Debugging

### Start Debug Session

1. **Enter Debug Mode**
   - Go to **Debug → Start/Stop Debug Session**
   - Or press: `Ctrl + F5`

2. **Set Breakpoints**
   - Open source file (e.g., `user_peripheral.c`)
   - Click in left margin to set breakpoint
   - Or press: `F9`

3. **Run Program**
   - Click **Run** (▶️) button
   - Or press: `F5`

### Debug Windows

Useful debug windows (View → Debug Windows):
- **Watch**: Monitor variables
- **Memory**: View memory contents
- **Registers**: ARM core registers
- **Call Stack**: Function call hierarchy
- **Locals**: Local variables in current scope

### Common Debug Tasks

**Reset MCU**:
- Click **Reset** button or `Ctrl + F2`

**Step Over** (execute one line):
- Press `F10`

**Step Into** (enter function):
- Press `F11`

**Step Out** (exit function):
- Press `Shift + F11`

**Run to Cursor**:
- Right-click line → **Run to Cursor Line**

### Using Serial Output (UART)

If your firmware uses UART for debug output:

1. Connect UART pins to USB-Serial adapter
2. Open terminal (PuTTY, Tera Term, etc.)
3. Configure:
   - Baud: 115200 (or as configured in code)
   - Data: 8 bits
   - Parity: None
   - Stop: 1 bit

## Verifying BLE Operation

After flashing:

### 1. Check BLE Advertisement

Use a BLE scanner app (mobile):
- **nRF Connect** (Android/iOS)
- **LightBlue** (iOS)
- **BLE Scanner** (Android)

Look for device name (check `user_peripheral.c` for configured name).

### 2. Connect and Explore Services

1. Connect to the device
2. Discover services
3. Find custom UV Sensor service
4. Read characteristics

### 3. Test with Python Scripts

```bash
cd python_scripts
python BLE_periferal_example.py
```

## Build Targets and Configuration

### Configuration Files

Key configuration in:
- **user_profiles_config.h** - Enable/disable BLE profiles
- **user_config.h** - General application settings
- **da1458x_config_basic.h** - MCU peripheral config
- **user_periph_setup.c** - GPIO, SPI, I2C setup

### Custom Configuration

To modify BLE behavior:

1. **Device Name**: Edit in `user_peripheral.c`
   ```c
   static const char device_name[] = "UV_Sensor";
   ```

2. **Advertisement Interval**: Modify in `user_peripheral.c`
   ```c
   .intv_min = MS_TO_DOUBLESLOTS(100),  // 100ms
   .intv_max = MS_TO_DOUBLESLOTS(200),  // 200ms
   ```

3. **TX Power**: Adjust in peripheral setup

## Troubleshooting

### Flash Errors

**Error**: "Could not stop Cortex-M device"
- Check J-Link connection
- Verify power supply
- Try power cycling the board

**Error**: "Flash download failed"
- Verify device is DA14585
- Check flash memory not write-protected
- Try erasing flash first

### Runtime Issues

**Device not advertising**:
- Check antenna connection
- Verify BLE stack initialization
- Check for runtime errors in debug mode

**Can't connect to device**:
- Verify advertisement data
- Check whitelist settings (if enabled)
- Ensure no connection interval conflicts

### Debug Connection Issues

**J-Link not detected**:
- Reinstall J-Link drivers
- Try different USB port
- Verify J-Link is powered

**Cannot connect to target**:
- Check SWD connections
- Verify target voltage (3.3V)
- Reduce SWD clock speed

## Production Builds

For production releases:

1. **Disable Debug Output**
   - Comment out UART logging
   - Remove unnecessary debug code

2. **Optimize Build**
   - Select Release configuration
   - Enable maximum optimization
   - Remove debug information

3. **Generate Binary**
   - Build creates `.bin` file for production programming

4. **Test Thoroughly**
   - Verify all features
   - Check power consumption
   - Validate BLE behavior

## Next Steps

After successful build and flash:
- 📱 Test with mobile BLE apps
- 🐍 Run Python client scripts
- 📊 Monitor UV sensor data
- 🔧 Customize GATT profiles as needed

## Support

If you encounter issues:
- Check SDK documentation (included with SDK)
- Review Dialog/Renesas forum posts
- Consult DA14585 datasheet

---

Happy coding! 🚀
