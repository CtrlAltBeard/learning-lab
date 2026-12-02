#!/bin/bash
GIF_DIR="$(dirname "$0")/weather_gifs"

# Your coordinates (replace with yours)
LAT="YOUR_LATITUDE"   # replace with your latitude
LON="YOUR_LONGITUDE"  # replace with your longitude

# Fetch weather data from Open-Meteo (current + tomorrow)
WEATHER_DATA=$(curl -s "https://api.open-meteo.com/v1/forecast?latitude=$LAT&longitude=$LON&current_weather=true&daily=weathercode,temperature_2m_max,temperature_2m_min,windspeed_10m_max&timezone=auto")

# Extract current weather
CURRENT_CONDITION=$(echo "$WEATHER_DATA" | jq -r '.current_weather.weathercode')
CURRENT_TEMP=$(echo "$WEATHER_DATA" | jq -r '.current_weather.temperature')
CURRENT_WIND=$(echo "$WEATHER_DATA" | jq -r '.current_weather.windspeed')

# Extract tomorrow's forecast (index 1 in daily array)
TOMORROW_CONDITION=$(echo "$WEATHER_DATA" | jq -r '.daily.weathercode[1]')
TOMORROW_MAX_TEMP=$(echo "$WEATHER_DATA" | jq -r '.daily.temperature_2m_max[1]')
TOMORROW_MIN_TEMP=$(echo "$WEATHER_DATA" | jq -r '.daily.temperature_2m_min[1]')
TOMORROW_WIND=$(echo "$WEATHER_DATA" | jq -r '.daily.windspeed_10m_max[1]')

# Map Open-Meteo weather codes to conditions
get_condition() {
    case "$1" in
        0) echo "Clear" ;;
        1|2|3) echo "Cloudy" ;;
        45|48) echo "Foggy" ;;
        51|53|55|56|57) echo "Drizzle" ;;
        61|63|65|66|67) echo "Rainy" ;;
        71|73|75|77) echo "Snowy" ;;
        80|81|82) echo "Rainy" ;;
        85|86) echo "Snowy" ;;
        95|96|99) echo "Stormy" ;;
        *) echo "Default" ;;
    esac
}

# Get condition names
CURRENT_CONDITION_NAME=$(get_condition "$CURRENT_CONDITION")
TOMORROW_CONDITION_NAME=$(get_condition "$TOMORROW_CONDITION")

# Map condition names to GIFs
get_gif() {
    case "$1" in
        *Clear*) echo "sunny.gif" ;;
        *Cloudy*) echo "cloudy.gif" ;;
        *Foggy*) echo "foggy.gif" ;;
        *Drizzle*|*Rainy*) echo "rainy.gif" ;;
        *Snowy*) echo "snowy.gif" ;;
        *Stormy*) echo "stormy.gif" ;;
        *) echo "default.gif" ;;
    esac
}

# Get the GIF filename for current weather
GIF_FILE="$GIF_DIR/$(get_gif "$CURRENT_CONDITION_NAME")"
if [ ! -f "$GIF_FILE" ]; then
    GIF_FILE="$GIF_DIR/default.gif"
fi

# Show notification with weather info and GIF as icon (detached)
notify-send --expire-time=15000 -i "$GIF_FILE" "Purr-fect Weather Update" "🌤️ Today: $CURRENT_CONDITION_NAME, $CURRENT_TEMP°C, Wind: $CURRENT_WIND km/h\n🌙 Tomorrow: $TOMORROW_CONDITION_NAME, Max: $TOMORROW_MAX_TEMP°C, Min: $TOMORROW_MIN_TEMP°C, Wind: $TOMORROW_WIND km/h" &
