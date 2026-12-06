#!/bin/bash
# ============================================================
# Base OS Environment (Lightweight Linux)
# FROM alpine:latest
# ============================================================

# ============================================================
# Working Directory: /app/sys_monitor
# WORKDIR /app/sys_monitor
# ============================================================

# ============================================================
# Installed Utilities: bash, iputils, procps
# RUN apk add --no-cache bash iputils procps
# ============================================================

# clear clears the terminal screen before showing the menu
clear

# while loop keeps the menu running until the user exits
while true; do

    echo "======================================================================"
    echo "     CONTAINERIZED PLATFORM ADMINISTRATION ENVIRONMENT (ALPINE OS)"
    echo "======================================================================"
    echo "Status: Active | Thread Services: Healthy | DMA Routing: Enabled"
    echo "----------------------------------------------------------------------"
    echo ""
    echo "1) Network Interface Monitor"
    echo "2) Container Process Manager"
    echo "3) Run Batch Diagnostic Log"
    echo "4) Exit"
    echo ""
    echo "----------------------------------------------------------------------"

    # read -p displays a prompt and stores the user input in $option
    read -p "Select Option: " option

    # case checks the value of $option and runs the matching block
    case $option in

        1)
            echo ""
            echo "------------------------------------------------------------"
            echo "  Network Interface Monitor"
            echo "------------------------------------------------------------"
            echo ""
            # ping comes from iputils (installed in Dockerfile)
            # -c 4 sends exactly 4 packets to the loopback address
            ping -c 4 127.0.0.1
            echo ""
            echo "------------------------------------------------------------"
            read -p "Press Enter to return to menu..." dummy
            clear
            ;;

        2)
            echo ""
            echo "------------------------------------------------------------"
            echo "  Container Process Manager"
            echo "------------------------------------------------------------"
            echo ""
            # ps comes from procps (installed in Dockerfile)
            # -e shows all running processes
            # -f shows full details: PID, USER, TIME, COMMAND
            ps -ef
            echo ""
            echo "------------------------------------------------------------"
            read -p "Press Enter to return to menu..." dummy
            clear
            ;;

        3)
            echo ""
            echo "------------------------------------------------------------"
            echo "  Run Batch Diagnostic Log"
            echo "------------------------------------------------------------"
            echo ""
            # Log file saved inside the working directory set in Dockerfile
            # WORKDIR /app/sys_monitor/scripts
            LOGFILE="/app/sys_monitor/scripts/sys_diag_$(date +%Y%m%d%H%M%S).log"
            echo "[+] Running Diagnostic Sequence..."
            echo "[+] Saving report to $LOGFILE"
            echo "Date: $(date)" >> $LOGFILE
            echo "--- Network Info ---" >> $LOGFILE
            # ping output saved to log using iputils
            ping -c 4 127.0.0.1 >> $LOGFILE
            echo "--- Process List ---" >> $LOGFILE
            # ps output saved to log using procps
            ps -ef >> $LOGFILE
            echo "[+] Network Configuration Captured..."
            echo "[+] Process List Captured..."
            echo "[+] System Diagnostic Log Successfully Created!"
            echo ""
            echo "------------------------------------------------------------"
            read -p "Press Enter to return to menu..." dummy
            clear
            ;;

        4)
            echo ""
            echo "Exiting... Goodbye!"
            echo ""
            # exit 0 means the script ended successfully with no errors
            exit 0
            ;;

        *)
            # Handles any input that is not 1, 2, 3, or 4
            echo ""
            echo "[!] Invalid option. Please select 1 to 4."
            echo ""
            read -p "Press Enter to try again..." dummy
            clear
            ;;

    esac

done
