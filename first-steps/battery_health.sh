#!/bin/bash
battery_health=$(upower -i $(upower -e | grep 'BAT') | grep "capacity" | awk '{print $2}' | tr -d '%')
if [ "$battery_health" -lt 80 ]; then
  notify-send "⚠️ Battery Health" "Your battery health is $battery_health%. Consider replacing it soon."
else
  notify-send "🔋 Battery Health" "Your battery is healthy ($battery_health%)."
fi
