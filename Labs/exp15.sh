#!/bin/bash
while true; do
    echo -e "\n1.System Info 2.Disk 3.Memory 4.Users 5.Processes 6.Exit"
    read -p "Enter choice: " ch
    case $ch in
        1) uname -srm ;;
        2) df -h / ;;
        3) free -h ;;
        4) echo "Current user: $(whoami)" ;;
        5) ps -eo pid,comm --sort=-%mem | head -n 6 ;;
        6) echo "Exiting"; break ;;
        *) echo "Invalid choice" ;;
    esac
done
