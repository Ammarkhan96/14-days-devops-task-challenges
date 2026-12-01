#!/bin/bash

echo "================================"
echo "     LINUX SERVER MONITOR       "
echo "================================"

echo ""
echo "DATE:"
date

echo ""
echo "HOSTNAME:"
hostname

echo ""
echo "UPTIME:"
uptime

echo ""
echo "CPU CORES:"
nproc

echo ""
echo "MEMORY USAGE:"
free -h

echo ""
echo "DISK USAGE:"
df -h /

echo ""
echo "TOP 5 MEMORY PROCESSES:"
ps aux --sort=-%mem | head -6

echo ""
echo "================================"
echo "     MONITORING COMPLETE        "

