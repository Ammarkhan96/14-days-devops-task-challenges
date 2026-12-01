#!/bin/bash

echo "Starting server health check..."

echo ""
echo "CPU Core:"
nproc

echo ""
echo "Memory:"
free -h

echo ""
echo "Disk:"
df -h /

echo ""
echo "Health check completed:"

