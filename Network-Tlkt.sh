#!/bin/bash

while true
do
clear
echo ""
echo "╔════════════════════╗"
echo "║       VARUN        ║"
echo "║   NETWORK TOOLKIT  ║"
echo "╚════════════════════╝"
echo ""
echo "==============================="
echo ""
echo "1. Network IP Address"
echo "2. System Information"
echo "3. Temporary Files"
echo "4. Internet Check (Ping)"
echo "5. Exit"
echo ""

read -p "Enter choice: " choice

case $choice in

1)
    echo ""
    echo "Your IP Address:"
    
    # Use ifconfig if available, otherwise fallback to ip a
    if command -v ifconfig >/dev/null 2>&1; then
        ifconfig
    else
        ip a
    fi

    read -p "Press enter to continue..."
    ;;

2)
    echo ""
    echo "System Information:"
    uname -a
    read -p "Press enter to continue..."
    ;;

3)
    echo ""
    echo "Temporary Files:"
    
    # Works in both Linux and Termux
    if [ -d "/tmp" ]; then
        ls /tmp
    else
        ls "$PREFIX/tmp"
    fi

    read -p "Press enter to continue..."
    ;;

4)
    echo ""
    echo "Checking Internet Connection..."
    ping -c 4 google.com
    read -p "Press enter to continue..."
    ;;

5)
    echo ""
    echo "Exiting Toolkit..."
    sleep 1
    break
    ;;

*)
    echo ""
    echo "Invalid choice! Try again."
    sleep 1
    ;;
esac

done