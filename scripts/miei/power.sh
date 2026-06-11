#!/bin/bash
BAT_PATH=$(ls /sys/class/power_supply/BAT* 2>/dev/null | head -1)

if [ -z "$BAT_PATH" ]; then
    echo "no battery"
    exit 0
fi

CAP=$(cat "$BAT_PATH/capacity")
STATUS=$(cat "$BAT_PATH/status")

if [ "$STATUS" = "Charging" ]; then
    echo "${CAP}% +"
else
    echo "${CAP}%"
fi
