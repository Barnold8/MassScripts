
#!/bin/bash

# Extract numeric IDs for both sinks from the Sinks section
HDMI_ID=$(wpctl status | awk '/Sinks:/,/Sources:/ {if ($0 ~ /GP106/) {match($0, /[0-9]+/); print substr($0, RSTART, RLENGTH); exit}}')
ANALOG_ID=$(wpctl status | awk '/Sinks:/,/Sources:/ {if ($0 ~ /Built-in Audio/) {match($0, /[0-9]+/); print substr($0, RSTART, RLENGTH); exit}}')

# Check if Built-in Audio currently has the '*' active marker
if wpctl status | awk '/Sinks:/,/Sources:/' | grep -q '\*.*Built-in Audio'; then
    [ -n "$HDMI_ID" ] && wpctl set-default "$HDMI_ID"
else
    [ -n "$ANALOG_ID" ] && wpctl set-default "$ANALOG_ID"
fi

