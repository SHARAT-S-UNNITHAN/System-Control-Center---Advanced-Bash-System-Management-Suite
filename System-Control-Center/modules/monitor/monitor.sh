#!/bin/bash
GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; WHITE='\033[1;37m'; BOLD='\033[1m'; DIM='\033[2m'; NC='\033[0m'

while true; do
clear
echo -e "${CYAN}${BOLD}"
echo "╔══════════════════════════════════════╗"
echo "║                                      ║"
echo "║   ███╗   ███╗ ██████╗ ███╗   ██╗    ║"
echo "║   ████╗ ████║██╔═══██╗████╗  ██║    ║"
echo "║   ██╔████╔██║██║   ██║██╔██╗ ██║    ║"
echo "║   ██║╚██╔╝██║██║   ██║██║╚██╗██║    ║"
echo "║   ██║ ╚═╝ ██║╚██████╔╝██║ ╚████║    ║"
echo "║   ╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚═══╝    ║"
echo "║                                      ║"
echo "║       LIVE MONITOR                   ║"
echo "║   Created By: Sharat S Unnithan     ║"
echo "║                                      ║"
echo "╚══════════════════════════════════════╝"
echo -e "${NC}"

echo -e "\n  ${GREEN}[1]${NC} Live System Monitor (Real-time)"
echo -e "  ${GREEN}[2]${NC} View System Logs"
echo -e "  ${RED}[0]${NC} Back to Main Menu"
read -p "  Choice: " c

case $c in
    1)
        while true; do
            clear
            echo -e "${CYAN}${BOLD}╔══ LIVE SYSTEM MONITOR ══╗${NC}"
            echo -e "  Time: $(date '+%H:%M:%S')"
            echo -e "  CPU:  $(top -bn1 | grep 'Cpu' | head -1 | awk '{print $2}')%"
            echo -e "  RAM:  $(free -h | awk '/Mem:/{print $3}')/$(free -h | awk '/Mem:/{print $2}')"
            echo -e "  Disk: $(df -h / | awk 'NR==2{print $5}')"
            echo -e "\n  Top Processes:"
            ps aux --sort=-%cpu | head -4 | tail -3 | awk '{printf "  %-20s CPU:%-5s\n", $11, $3"%"}'
            echo -e "\n  ${DIM}Ctrl+C to exit${NC}"
            sleep 2
        done
        ;;
    2) clear; sudo journalctl -n 30 --no-pager 2>/dev/null || sudo tail -30 /var/log/syslog 2>/dev/null || echo "No logs"; read -p "Press Enter..." ;;
    0) exit 0 ;;
esac
done
