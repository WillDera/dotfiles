#!/bin/bash

# Show clipboard history with fuzzel
chosen=$(cliphist list | fuzzel --dmenu --prompt "Clipboard: ")

# If user picked something, copy it again
[ -n "$chosen" ] && cliphist decode <<< "$chosen" | wl-copy
