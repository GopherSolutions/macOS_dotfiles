        #!/bin/bash

        CURRENT_OPACITY=$(yabai -m config active_window_opacity)

        if (( $(echo "$CURRENT_OPACITY == 1.0" | bc -l) )); then
            yabai -m config active_window_opacity 0.98
            yabai -m config normal_window_opacity 0.7
        else
            yabai -m config active_window_opacity 1.0
            yabai -m config normal_window_opacity 1.0
        fi
