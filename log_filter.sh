#!/bin/bash
#check-logs
LOG_FILE=${1:-"app.log"}
cat "$LOG_FILE" | grep -i -E "ERROR|WARNING"

