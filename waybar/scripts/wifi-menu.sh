#!/bin/bash

# Use nmcli to list available Wi-Fi networks
networks=$(nmcli -t -f SSID,SIGNAL dev wifi | grep -v '^--' | sort -t: -k2 -nr)

if [ -z "$networks" ]; then
    notify-send "Wi-Fi" "No networks found"
    exit 0
fi

# Format for fuzzel menu: SSID (signal%)
menu=$(echo "$networks" | awk -F: '{printf "%s (%s%%)\n", $1, $2}')
chosen=$(echo "$menu" | fuzzel --dmenu --prompt "Wi-Fi Networks: ")

[ -z "$chosen" ] && exit 0

# Extract SSID
ssid=$(echo "$chosen" | sed 's/ (.*)//')

# Check if already connected
current=$(nmcli -t -f NAME connection show --active | head -n1)
if [ "$ssid" = "$current" ]; then
    notify-send "Wi-Fi" "Already connected to $ssid"
    exit 0
fi

# Try to connect (will prompt for password if needed)
nmcli dev wifi connect "$ssid" && \
    notify-send "Wi-Fi" "Connected to $ssid" || \
    notify-send "Wi-Fi" "Failed to connect to $ssid"
