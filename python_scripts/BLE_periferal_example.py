import asyncio
import csv
from bleak import BleakClient, BleakScanner

# -----------------------------
# Replace with your peripheral info
# -----------------------------
DEVICE_NAME = "DLF-PRPH"  # or MAC address / BLE address
MAC = "80:EA:CA:70:00:03"
ADC_UUID = "15005991-b131-3396-014c-664c9867b917"       # ADC_VAL_1 characteristic
CONTROL_UUID = "2d86686a-53dc-25b3-0c4a-f0e10c8dee20"   # CONTROL_POINT characteristic
LED_UUID = "5a87b4ef-3bfa-76a8-e642-92933c31434f"       # LED_STATE characteristic

# CSV file for logging ADC
CSV_FILE = "adc_log.csv"

# -----------------------------
# Notification callback
# -----------------------------
def adc_callback(sender: int, data: bytearray):
    """Handle ADC notifications and log them"""
    value = data[0] | (data[1] << 8)  # Convert little-endian bytes to int
    print(f"ADC Value: {value}")
    
    # Append to CSV
    with open(CSV_FILE, "a", newline="") as f:
        writer = csv.writer(f)
        writer.writerow([value])

# -----------------------------
# Main BLE async function
# -----------------------------
async def main():
    print("Scanning for device...")
    device = None
    for d in await BleakScanner.discover():
        print(f"Device: {d.name}, Address: {d.address}")
        if (d.name and DEVICE_NAME in d.name) or d.address == MAC:  # Only check if name is not None
            device = d
            break

    if device is None:
        print("Device not found!")
        return

    print(f"Connecting to {device.name} ({device.address})...")
    async with BleakClient(device.address) as client:
        print("Connected!")

        # Subscribe to ADC notifications
        await client.start_notify(ADC_UUID, adc_callback)
        print("Subscribed to ADC notifications. Logging to", CSV_FILE)

        # Main loop to send commands
        print("Enter commands: 'led on', 'led off', 'start adc', 'stop adc', 'exit'")
        while True:
            cmd = input("> ").strip().lower()
            if cmd == "exit":
                break
            elif cmd == "led on":
                await client.write_gatt_char(LED_UUID, bytearray([1]))
            elif cmd == "led off":
                await client.write_gatt_char(LED_UUID, bytearray([0]))
            elif cmd == "start adc":
                await client.write_gatt_char(CONTROL_UUID, bytearray([1]))
            elif cmd == "stop adc":
                await client.write_gatt_char(CONTROL_UUID, bytearray([0]))
            else:
                print("Unknown command!")

        # Stop notifications before disconnecting
        await client.stop_notify(ADC_UUID)
        print("Disconnected!")

# -----------------------------
# Run the program
# -----------------------------
if __name__ == "__main__":
    # Create CSV file with header
    with open(CSV_FILE, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["ADC Value"])

    asyncio.run(main())