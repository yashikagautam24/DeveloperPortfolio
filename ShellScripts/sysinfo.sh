#!/bin/bash

# Author: Yashika Gautam
# Purpose: Generate a System Information Report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Yashika Gautam"
echo "Roll Number: 2601010233"
echo "Date: $(date)"

echo ""
echo "---------- CPU INFORMATION ----------"

CPU=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CORES=$(nproc)

echo "CPU Model: $CPU"
echo "Number of Cores: $CORES"

echo ""
echo "---------- MEMORY INFORMATION ----------"

free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "---------- TOP 3 PROCESSES ----------"

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "Report generated successfully."
echo "======================================"