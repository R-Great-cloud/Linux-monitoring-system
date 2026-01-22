#!/bin/bash

clear

while true; do

echo "System Information"
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime)"
echo "kernel version: $(uname -r)"
echo "CPU Architecture: $(uname -m)"

echo "Total Memory: $(free -h | grep Mem | awk '{print $2}')"
echo "Used Memory: $(free -h | grep Mem | awk '{print $3}')"
echo "Available Memory: $(free -h | grep Mem | awk '{print $7}')"

echo "CPU Usage:"
echo "user: $(top -bn1 | grep CPU | awk '{print $2}')"
echo "System: $(top -bn1 | grep CPU | awk '{print $3}')"
echo "Idle: $(top -bn1 | grep CPU | awk '{print $7}')"

echo "Disk Usage:"
echo "Total Disk Space:  $(df -h | grep /dev/sda1 | awk '{print $2}')"
echo "Used Disk Space: $(df -h | grep /dev/sda1 | awk '{print $3}')"
echo "Available Disk space: $(df -h | grep /dev/sda1 | awk '{print $4}')"

echo "Network Information:"
echo "IP Addres: $(ip show addr | grep inet | awk '{print $2}')"
echo "Subnet Mask: $(ip addr show | grep inet | awk '{print $3}')"
echo "Gateway: $(ip show addr | grep inet | awk '{print $7}')"

sleep 5
done

