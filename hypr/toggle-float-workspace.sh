#!/bin/bash

# Get current workspace and monitor info
workspace=$(hyprctl activeworkspace -j | jq -r '.id')
monitor=$(hyprctl activeworkspace -j | jq -r '.monitor')
monitor_width=$(hyprctl monitors -j | jq -r ".[] | select(.name == \"$monitor\") | .width")
monitor_height=$(hyprctl monitors -j | jq -r ".[] | select(.name == \"$monitor\") | .height")

# Get all windows in current workspace with their floating status
mapfile -t window_data < <(hyprctl clients -j | jq -r ".[] | select(.workspace.id == $workspace) | @json")

# Exit if no windows
if [ ${#window_data[@]} -eq 0 ]; then
    exit 0
fi

# Check if majority of windows are floating
floating_count=0
total_count=${#window_data[@]}

for win in "${window_data[@]}"; do
    is_float=$(echo "$win" | jq -r '.floating')
    if [ "$is_float" = "true" ]; then
        ((floating_count++))
    fi
done

# Determine target state (if more than half are floating, tile them all)
if [ $floating_count -gt $((total_count / 2)) ]; then
    target_state="tile"
else
    target_state="float"
fi

# Standard floating window size
float_width=900
float_height=600
margin=80
offset_x=100
offset_y=80
counter=0

# Process each window
for win in "${window_data[@]}"; do
    addr=$(echo "$win" | jq -r '.address')
    current_floating=$(echo "$win" | jq -r '.floating')
    
    if [ "$target_state" = "tile" ]; then
        # FIX: "settile" is not a command. Since we verified it is floating, 
        # togglefloating will switch it back to tiling.
        if [ "$current_floating" = "true" ]; then
            hyprctl dispatch togglefloating "address:$addr"
        fi
    else
        # Make floating if not already
        if [ "$current_floating" = "false" ]; then
            hyprctl dispatch setfloating "address:$addr"
            sleep 0.05
        fi
        
        # Resize and position all floating windows
        hyprctl dispatch resizewindowpixel "exact ${float_width} ${float_height},address:$addr"
        
        # Calculate position
        pos_x=$((margin + counter * offset_x))
        pos_y=$((margin + counter * offset_y))
        
        # Wrap around if going off screen
        if [ $((pos_x + float_width)) -gt $monitor_width ]; then
            pos_x=$margin
            pos_y=$((pos_y + offset_y))
        fi
        
        # Move window
        hyprctl dispatch movewindowpixel "exact $pos_x $pos_y,address:$addr"
        
        ((counter++))
    fi
done