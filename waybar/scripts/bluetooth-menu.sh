#!/bin/bash

# Get list of paired devices
devices=$(bluetoothctl devices | awk '{print $2 " " substr($0, index($0,$3))}')

if [ -z "$devices" ]; then
    notify-send "Bluetooth" "No devices found"
    exit 0
fi

# Use fuzzel instead of rofi/wofi
chosen=$(echo "$devices" | fuzzel --dmenu --prompt "Bluetooth Devices: ")

[ -z "$chosen" ] && exit 0

mac=$(echo "$chosen" | awk '{print $1}')

# If already connected, disconnect, else connect
if bluetoothctl info "$mac" | grep -q "Connected: yes"; then
    bluetoothctl disconnect "$mac"
    notify-send "Bluetooth" "Disconnected from $chosen"
else
    bluetoothctl connect "$mac"
    notify-send "Bluetooth" "Connected to $chosen"
fi
