#!/usr/bin/env bash
# Toggle Hyprland sleep/awake mode
# Detects actual state from hyprlock process + dpms, not a state file

# Check if hyprlock is running
if pgrep -x hyprlock > /dev/null 2>&1; then
    CURRENT_STATE="asleep"
else
    CURRENT_STATE="awake"
fi

if [[ "$CURRENT_STATE" == "asleep" ]]; then
    # --- AWAKE ---
echo "Waking up..."

    # Turn on keyboard backlight
    brightnessctl -d asus::kbd_backlight set 3

    # Turn on monitor
    hyprctl --instance 0 eval 'hl.dispatch(hl.dsp.dpms({ action = "on" }))'

    # Kill hyprlock
    pkill -9 hyprlock

    # Clear crashed lockscreens
    hyprctl --instance 0 eval 'hl.clear_crashed_lockscreen()'

    echo "Awake."
else
    # --- SLEEP ---
echo "Going to sleep..."

    # Ensure WAYLAND_DISPLAY is set for hyprlock
    export WAYLAND_DISPLAY="${WAYLAND_DISPLAY:-wayland-1}"

    # Lock screen
    hyprlock &

    # Turn off monitor
    hyprctl --instance 0 eval 'hl.dispatch(hl.dsp.dpms({ action = "off" }))'

    # Turn off keyboard backlight
    brightnessctl -d asus::kbd_backlight set 0

    echo "Asleep."
fi
