#!/bin/bash
GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; WHITE='\033[1;37m'; BOLD='\033[1m'; DIM='\033[2m'; NC='\033[0m'

while true; do
clear
echo -e "${CYAN}${BOLD}"
echo "╔══════════════════════════════════════╗"
echo "║                                      ║"
echo "║   ███████╗██╗   ██╗███████╗         ║"
echo "║   ██╔════╝╚██╗ ██╔╝██╔════╝         ║"
echo "║   ███████╗ ╚████╔╝ ███████╗         ║"
echo "║   ╚════██║  ╚██╔╝  ╚════██║         ║"
echo "║   ███████║   ██║   ███████║         ║"
echo "║   ╚══════╝   ╚═╝   ╚══════╝         ║"
echo "║                                      ║"
echo "║        SYSTEM MODULE                 ║"
echo "║   Created By: Sharat S Unnithan     ║"
echo "║                                      ║"
echo "╚══════════════════════════════════════╝"
echo -e "${NC}"

echo -e "\n  ${WHITE}${BOLD}═══ SYSTEM INFO ═══${NC}"
echo -e "  🖥️  ${CYAN}CPU:${NC}  $(grep 'model name' /proc/cpuinfo | head -1 | cut -d: -f2 | xargs | cut -c1-40)"
echo -e "  ⚡ ${CYAN}Usage:${NC} $(top -bn1 | grep 'Cpu' | head -1 | awk '{print $2}')%"
echo -e "  💾 ${CYAN}RAM:${NC}  $(free -h | awk '/Mem:/{print $3}') / $(free -h | awk '/Mem:/{print $2}')"
echo -e "  💿 ${CYAN}Disk:${NC} $(df -h / | awk 'NR==2{print $5}') used"
echo -e "  ⏱️  ${CYAN}Uptime:${NC} $(uptime -p | sed 's/up //')"
echo -e "  ${DIM}────────────────────────────────────────${NC}"

echo -e "\n  ${GREEN}[1]${NC} CPU Details"
echo -e "  ${GREEN}[2]${NC} Memory Details"
echo -e "  ${GREEN}[3]${NC} Disk Details"
echo -e "  ${GREEN}[4]${NC} Top Processes"
echo -e "  ${RED}[0]${NC} Back to Main Menu"
read -p "  Choice: " c

case $c in
    1) clear; echo -e "${CYAN}═══ CPU DETAILS ═══${NC}"; lscpu | head -15; read -p "Press Enter..." ;;
    2) clear; echo -e "${CYAN}═══ MEMORY ═══${NC}"; free -h; read -p "Press Enter..." ;;
    3) clear; echo -e "${CYAN}═══ DISK ═══${NC}"; df -h | grep -v tmpfs; read -p "Press Enter..." ;;
    4) clear; echo -e "${CYAN}═══ TOP PROCESSES ═══${NC}"; ps aux --sort=-%cpu | head -11 | awk '{printf "%-8s %-6s %-6s %s\n", $2, $3"%", $4"%", $11}'; read -p "Press Enter..." ;;
    0) exit 0 ;;
esac
done
