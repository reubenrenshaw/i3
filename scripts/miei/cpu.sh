#!/bin/bash
PREV=$(awk '/^cpu /{idle=$5+$6; total=$2+$3+$4+$5+$6+$7+$8; print idle" "total}' /proc/stat)
sleep 0.5
CURR=$(awk '/^cpu /{idle=$5+$6; total=$2+$3+$4+$5+$6+$7+$8; print idle" "total}' /proc/stat)

PREV_IDLE=$(echo $PREV | cut -d' ' -f1)
PREV_TOTAL=$(echo $PREV | cut -d' ' -f2)
CURR_IDLE=$(echo $CURR | cut -d' ' -f1)
CURR_TOTAL=$(echo $CURR | cut -d' ' -f2)

DIFF_IDLE=$((CURR_IDLE - PREV_IDLE))
DIFF_TOTAL=$((CURR_TOTAL - PREV_TOTAL))

echo "$(( (100 * (DIFF_TOTAL - DIFF_IDLE)) / DIFF_TOTAL ))%"
