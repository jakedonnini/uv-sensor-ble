# DA145xx SDK Setup Guide

This guide walks you through setting up the Dialog DA145xx SDK required to build the UV Sensor BLE firmware.

## SDK Version

This project requires:
- **SDK Version**: 6.0.16.1144
- **Release Date**: Check Dialog/Renesas website for specific release info

## Download and Installation

### 1. Download the SDK

Visit the Dialog Semiconductor (now Renesas) support portal:
- **Support Portal**: https://www.renesas.com/us/en/products/wireless-connectivity/bluetooth-low-energy
- **Product Page**: Search for "DA14585 SDK"
- **Download**: DA145xx SDK version 6.0.16.1144

You may need to:
- Create a Renesas account
- Accept the license agreement
- Download the SDK installer (Windows executable)

### 2. Install the SDK

1. Run the SDK installer executable
2. Choose installation directory (recommended: `C:\Dialog\SDK_6.0.16.1144\`)
3. Complete the installation wizard
4. Note the installation path for later use

**Default Installation Path**:
```
C:\Dialog\SDK_6.0.16.1144\DA145xx_SDK\6.0.16.1144\
```

### 3. Verify Installation

After installation, verify the following directories exist:

```
<SDK_PATH>/
├── projects/
│   └── target_apps/
│       └── ble_examples/
├── sdk/
│   ├── app_modules/
│   ├── ble_stack/
│   ├── common_project_files/
│   └── platform/
├── third_party/
└── utilities/
```

## Required Development Tools

### ARM Compiler

The project uses **ARM Compiler 5.06 update 7 (build 960)**.

- This is typically included with Keil µVision
- Alternative: Download standalone from ARM (now part of ARM DS)

### Keil µVision IDE

**Required Version**: Keil MDK-ARM v5.06 or later

1. Download from: https://www.keil.com/download/product/
2. Install with ARM Compiler support
3. Install device pack if prompted
4. License: You can use the evaluation version for code-limited builds

### J-Link Debugger Support

Install J-Link software for flashing and debugging:

1. Download J-Link Software Pack from SEGGER: https://www.segger.com/downloads/jlink
2. Install the software (includes drivers)
3. Verify your J-Link is detected

## Integrating This Project with the SDK

You have two options for working with this repository:

### Option 1: Copy Project into SDK (Recommended for beginners)

Copy the `firmware/` folder contents to the SDK structure:

```bash
# From this repository root
xcopy /E /I firmware "<SDK_PATH>\projects\target_apps\ble_examples\UV_ble_app"
```

**Result**:
```
<SDK_PATH>/projects/target_apps/ble_examples/UV_ble_app/
├── src/
│   ├── user_peripheral.c
│   ├── user_peripheral.h
│   ├── custom_profile/
│   └── ...
└── Keil_5/
    └── ble_app_peripheral.uvprojx
```

### Option 2: Work in Repository with Modified Paths (Advanced)

Keep the firmware in this repository and modify the Keil project include paths:

1. Open `firmware/Keil_5/ble_app_peripheral.uvprojx`
2. Go to Project → Options for Target → C/C++
3. Update include paths to point to your SDK installation
4. Change relative paths like `..\..\..\..\..\..\sdk\...` to absolute SDK paths

**Example**:
```
C:\Dialog\SDK_6.0.16.1144\DA145xx_SDK\6.0.16.1144\sdk\app_modules\api
C:\Dialog\SDK_6.0.16.1144\DA145xx_SDK\6.0.16.1144\sdk\ble_stack\host\att
...
```

## SDK Directory Structure Explanation

Understanding the SDK layout:

- **sdk/** - Core SDK libraries and headers
  - `ble_stack/` - Bluetooth Low Energy protocol stack
  - `platform/` - MCU peripheral drivers (GPIO, SPI, UART, etc.)
  - `app_modules/` - Application framework and utilities
  
- **projects/** - Example projects and templates
  - `target_apps/ble_examples/` - BLE example applications
  
- **third_party/** - Third-party libraries and RTOS options

- **utilities/** - Build scripts, flashing tools, and utilities

## Environment Variables (Optional)

You can set environment variables for easier SDK access:

**Windows**:
```cmd
setx DA145XX_SDK_PATH "C:\Dialog\SDK_6.0.16.1144\DA145xx_SDK\6.0.16.1144"
```

**PowerShell**:
```powershell
[System.Environment]::SetEnvironmentVariable('DA145XX_SDK_PATH', 'C:\Dialog\SDK_6.0.16.1144\DA145xx_SDK\6.0.16.1144', 'User')
```

## SDK Documentation

The SDK includes comprehensive documentation:

```
<SDK_PATH>/doc/
├── DA145xx_Software_Platform_Reference.pdf
├── Getting_Started_Guide.pdf
└── ...
```

Key documents:
- **Software Platform Reference** - API documentation
- **Getting Started Guide** - SDK overview and first steps
- **BLE Framework Guide** - BLE stack architecture

## Troubleshooting

### SDK Not Found

If Keil can't find SDK files:
1. Verify SDK installation path
2. Check include paths in project settings
3. Ensure no spaces or special characters in path

### License Issues

- Keil evaluation license limits code size
- SDK itself is free but requires Renesas account
- ARM Compiler may require license for commercial use

### Build Errors

If you encounter build errors:
1. Verify SDK version matches (6.0.16.1144)
2. Check ARM Compiler version (5.06u7)
3. Ensure all SDK paths are correct in project settings

## Next Steps

After SDK installation:
1. ✅ Verify SDK installation
2. ✅ Install Keil µVision
3. ✅ Install J-Link software
4. 📖 Read [docs/setup_instructions.md](docs/setup_instructions.md) for build instructions
5. 🔨 Open and build the UV_ble_app project

## Support Resources

- **Renesas DA145xx Support**: https://www.renesas.com/us/en/support
- **Dialog Community Forum**: https://support.dialog-semiconductor.com/forums
- **SDK Documentation**: Included in SDK installation

---

**Note**: Dialog Semiconductor was acquired by Renesas Electronics. Product support has transitioned to Renesas but legacy Dialog resources may still be available.
