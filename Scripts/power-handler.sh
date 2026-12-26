#!/usr/bin/env bash

state=$(cat /sys/class/power_supply/BAT0/status)

case "$state" in
    Charging|Full)
      /home/ghostgamer/.local/share/dotfiles/bin/power-profile performance
        ;;
    Discharging)
      /home/ghostgamer/.local/share/dotfiles/bin/power-profile power-saver
        ;;
esac
