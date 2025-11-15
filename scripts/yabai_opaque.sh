#!/bin/bash


        CURRENT_OPACITY=$(yabai -m config active_window_opacity)
# Calculate the new opacity, ensuring it doesn't go below 0
		new_opacity=$(echo "$CURRENT_OPACITY + 0.05" | bc)
		if (( $(echo "$new_opacity > 0.99" | bc -l) )); then
				new_opacity=1.00
		fi

# Set the opacity of the focused window
		yabai -m config active_window_opacity "$new_opacity"
