#!/bin/bash

echo "================================"
echo "    LINUX NETWORK DIAGNOSTIC    "
echo "================================"

echo ""
echo "1. IP ADDRESS"
ip -brief address

echo ""
echo "2. DEFAULT ROUTE"
ip route

echo ""
echo "3. INTERNET CONNECTIVITY"

if ping -c 2 -W 3 8.8.8.8 > /dev/null 2>&1
then
   echo "Internet connectivity: OK"
else
   echo "Internet connectivity: FAILED"
fi

echo ""
echo "4. DNS Resolution"

if getent host google.com > /dev/null
then
   echo "DNS resolution: OK"
else
   echo "DNS resolution: FAILED"
fi

echo ""
echo "5. NETWORK CHECK COMPLETE"

