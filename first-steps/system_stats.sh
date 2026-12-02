#!/bin/bash
cpu=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{print 100 - $1}')
ram=$(free -m | awk 'NR==2{printf "%.2f%%", $3*100/$2 }')
disk=$(df -h / | awk 'NR==2 {print $4}')
uptime=$(uptime -p)

notify-send "🖥️ System Stats" "CPU: ${cpu}% | RAM: ${ram} | Disk: ${disk} free | Uptime: ${uptime}"
