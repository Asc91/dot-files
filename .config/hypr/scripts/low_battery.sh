#!/bin/bash

while true; do
  percentage=$(upower -i /org/freedesktop/UPower/devices/battery_BAT0 |
    grep percentage |
    awk '{print $2}' |
    sed 's/%.*//')

  state=$(upower -i /org/freedesktop/UPower/devices/battery_BAT0 |
    grep state |
    awk '{print $2}')

  if [ $percentage -lt 30 ] && [ $state = "discharging" ]; then
    hyprctl notify 0 3000 0 "fontsize:35 Low Battery!"
  fi

  sleep 120
done
