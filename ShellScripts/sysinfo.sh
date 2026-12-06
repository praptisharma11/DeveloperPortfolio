#!/bin/bash
# Author: Prapti Sharma
# Student System Information Script

echo "======================================"
echo "       STUDENT SYSTEM INFORMATION"
echo "======================================"

echo "Student Name: Prapti Sharma"
echo "Roll Number: 2601010176"
echo "Date: $(date)"

echo ""
echo "---------- CPU INFORMATION ----------"
lscpu | grep -E 'Model name:|Core\(s\) per socket:|Socket\(s\):'

echo ""
echo "---------- MEMORY INFORMATION ----------"
free -h | awk '/^Mem:/ {print "Total Memory:", $2; print "Used Memory:", $3}'

echo ""
echo "---------- TOP 3 CPU PROCESSES ----------"
echo "PID COMMAND CPU%"
ps -eo pid,comm,%cpu --no-headers | sort -k3 -nr | head -n 3

echo ""
echo "Report generated successfully."
