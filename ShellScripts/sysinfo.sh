
#!/bin/bash

# Author: Your Name
# Purpose: Generate a System Information Report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Name: Prakriti Jain "
echo "Roll Number: 2601630010 "
echo "Date: $(date)"
echo ""

echo "---------- CPU INFORMATION ----------"
echo "CPU Model:"
lscpu | grep "Model name" | head -1
echo "Number of Cores: $(nproc)"
echo ""

echo "---------- MEMORY INFORMATION ----------"
free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'
echo ""

echo "---------- TOP 3 PROCESSES BY CPU ----------"
ps aux --sort=-%cpu | head -4
echo ""

echo "Report generated successfully."
