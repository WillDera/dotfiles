#!/bin/bash

status=$(bluetoothctl show | grep "Powered:" | awk '{print $2}')

if [ "$status" = "yes" ]; then
    connected=$(bluetoothctl info | grep "Connected: yes" | wc -l)
    if [ "$connected" -gt 0 ]; then
        echo "Connected ($connected)"
    else
        echo "On"
    fi
else
    echo "Off"
fi
