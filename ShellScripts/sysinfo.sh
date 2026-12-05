
#!/bin/bash

# Student System Information Script

echo "======================================"
echo "       STUDENT SYSTEM INFORMATION"
echo "======================================"

echo "Student Name: Prapti Sharma"
echo "Roll Number: 2601010176"
echo "Date: $(date)"

echo ""
echo "---------- CPU INFORMATION ----------"
lscpu

echo ""
echo "---------- MEMORY INFORMATION ----------"
free -h

echo ""
echo "---------- TOP 3 CPU PROCESSES ----------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "System information collected successfully!"
