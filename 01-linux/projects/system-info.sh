#!/bin/bash

# System Information Script
# Create a system info script that displays OS, memory, disk usage

echo "================================"
echo "       SYSTEM INFORMATION"
echo "================================"

#Operating System
# Operating System
echo ""
echo "[ OS INFORMATION ]"
hostnamectl

# Memory Usage
echo ""
echo "[ MEMORY USAGE ]"
free -h

# Disk Usage
echo ""
echo "[ DISK USAGE ]"
df -h

echo ""
echo "================================"
echo "       SYSTEM CHECK COMPLETE"
echo "================================"
