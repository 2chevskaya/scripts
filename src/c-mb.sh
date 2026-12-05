# one of my personal scripts for fast connection to my devices
bluetoothctl connect $(bluetoothctl devices | rg "JBL Flip 7" | awk '{print $2;}')
