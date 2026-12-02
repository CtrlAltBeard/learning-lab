#!/bin/bash

# Configuration
LAT="YOUR_LATITUDE"   # replace with your latitude
LON="YOUR_LONGITUDE"  # replace with your longitude
GIF_DIR="$(dirname "$0")/weather_gifs"
NOTIFY_TITLE="Purr-fect Weather Update"
NOTIFY_EXPIRE="15000"

# Fetch weather data
WEATHER_DATA=$(curl -s "https://wttr.in/$LAT,$LON?format=j1")

# Extract current weather
CURRENT_TEMP=$(echo "$WEATHER_DATA" | jq -r '.current_condition[0].temp_C')
CURRENT_FEELS=$(echo "$WEATHER_DATA" | jq -r '.current_condition[0].FeelsLikeC')
CURRENT_CONDITION=$(echo "$WEATHER_DATA" | jq -r '.current_condition[0].weatherDesc[0].value')
CURRENT_WIND=$(echo "$WEATHER_DATA" | jq -r '.current_condition[0].windspeedKmph')
CURRENT_HUMIDITY=$(echo "$WEATHER_DATA" | jq -r '.current_condition[0].humidity')
CURRENT_UV=$(echo "$WEATHER_DATA" | jq -r '.current_condition[0].uvIndex')
CURRENT_VISIBILITY=$(echo "$WEATHER_DATA" | jq -r '.current_condition[0].visibility')
CURRENT_PRESSURE=$(echo "$WEATHER_DATA" | jq -r '.current_condition[0].pressure')

# Extract tomorrow's forecast (index 1, since today is index 0)
TOMORROW_DATE=$(echo "$WEATHER_DATA" | jq -r '.weather[1].date')
TOMORROW_CONDITION=$(echo "$WEATHER_DATA" | jq -r '.weather[1].hourly[0].weatherDesc[0].value')
TOMORROW_MAX=$(echo "$WEATHER_DATA" | jq -r '.weather[1].maxtempC')
TOMORROW_MIN=$(echo "$WEATHER_DATA" | jq -r '.weather[1].mintempC')
TOMORROW_WIND=$(echo "$WEATHER_DATA" | jq -r '.weather[1].hourly[0].windspeedKmph')
TOMORROW_HUMIDITY=$(echo "$WEATHER_DATA" | jq -r '.weather[1].hourly[0].humidity')

# Determine GIF based on current condition
CONDITION_LOWER=$(echo "$CURRENT_CONDITION" | tr '[:upper:]' '[:lower:]')

if [[ $CONDITION_LOWER == *"clear"* ]] || [[ $CONDITION_LOWER == *"sunny"* ]]; then
  GIF="$GIF_DIR/sunny.gif"
elif [[ $CONDITION_LOWER == *"cloud"* ]] || [[ $CONDITION_LOWER == *"overcast"* ]]; then
  GIF="$GIF_DIR/cloudy.gif"
elif [[ $CONDITION_LOWER == *"fog"* ]] || [[ $CONDITION_LOWER == *"mist"* ]]; then
  GIF="$GIF_DIR/foggy.gif"
elif [[ $CONDITION_LOWER == *"rain"* ]] || [[ $CONDITION_LOWER == *"drizzle"* ]] || [[ $CONDITION_LOWER == *"shower"* ]]; then
  GIF="$GIF_DIR/rainy.gif"
elif [[ $CONDITION_LOWER == *"snow"* ]] || [[ $CONDITION_LOWER == *"sleet"* ]]; then
  GIF="$GIF_DIR/snowy.gif"
elif [[ $CONDITION_LOWER == *"thunder"* ]] || [[ $CONDITION_LOWER == *"storm"* ]]; then
  GIF="$GIF_DIR/stormy.gif"
else
  GIF="$GIF_DIR/default.gif"
fi

# Build notification message
MESSAGE="
🌡️ Current: ${CURRENT_TEMP}°C (feels ${CURRENT_FEELS}°C)
🌥️ Condition: $CURRENT_CONDITION
💨 Wind: ${CURRENT_WIND} km/h
💧 Humidity: ${CURRENT_HUMIDITY}%
☀️ UV Index: $CURRENT_UV
👁️ Visibility: ${CURRENT_VISIBILITY} km
🔽 Pressure: ${CURRENT_PRESSURE} mb

📅 Tomorrow ($TOMORROW_DATE):
🌡️ ${TOMORROW_MIN}°C - ${TOMORROW_MAX}°C
🌥️ $TOMORROW_CONDITION
💨 Wind: ${TOMORROW_WIND} km/h
💧 Humidity: ${TOMORROW_HUMIDITY}%
"

# Send notification with GIF icon
notify-send -h int:image-size:256 -u normal -i "$GIF" -t "$NOTIFY_EXPIRE" "$NOTIFY_TITLE" "$MESSAGE"

echo "Notification sent!"
