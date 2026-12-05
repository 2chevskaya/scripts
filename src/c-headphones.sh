# one of my personal scripts for fast connection to my devices
bluetoothctl connect $( bluetoothctl devices | rg "Bose QC Ultra Headphones" | awk '{print $2;}')
