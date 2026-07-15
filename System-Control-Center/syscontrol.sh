#!/bin/bash
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
BOLD='\033[1m'
DIM='\033[2m'
NC='\033[0m'

DIR="$(cd "$(dirname "$0")" && pwd)"

# Animation on startup
clear
echo -e "${CYAN}"
echo "  ╔══════════════════════════════════════╗"
echo "  ║                                      ║"
echo "  ║   ███████╗██╗   ██╗███████╗         ║"
echo "  ║   ██╔════╝╚██╗ ██╔╝██╔════╝         ║"
echo "  ║   ███████╗ ╚████╔╝ ███████╗         ║"
echo "  ║   ╚════██║  ╚██╔╝  ╚════██║         ║"
echo "  ║   ███████║   ██║   ███████║         ║"
echo "  ║   ╚══════╝   ╚═╝   ╚══════╝         ║"
echo "  ║                                      ║"
echo "  ║     ██████╗ ██████╗ ███╗   ██╗      ║"
echo "  ║    ██╔════╝██╔═══██╗████╗  ██║      ║"
echo "  ║    ██║     ██║   ██║██╔██╗ ██║      ║"
echo "  ║    ██║     ██║   ██║██║╚██╗██║      ║"
echo "  ║    ╚██████╗╚██████╔╝██║ ╚████║      ║"
echo "  ║     ╚═════╝ ╚═════╝ ╚═╝  ╚═══╝      ║"
echo "  ║                                      ║"
echo "  ║   SYSTEM CONTROL CENTER v3.0         ║"
echo "  ║   Created By: Sharat S Unnithan      ║"
echo "  ║                                      ║"
echo "  ╚══════════════════════════════════════╝"
echo -e "${NC}"

# Loading animation
echo -ne "  ${YELLOW}Loading"
for i in {1..10}; do echo -ne "."; sleep 0.1; done
echo -e " ${GREEN}Ready!${NC}\n"

sleep 1
clear

# Main dashboard
while true; do
clear
echo -e "${CYAN}${BOLD}"
echo "╔══════════════════════════════════════════════╗"
echo "║                                              ║"
echo "║   ███████╗██╗   ██╗███████╗ ██████╗ ██████╗  ║"
echo "║   ██╔════╝╚██╗ ██╔╝██╔════╝██╔════╝██╔═══██╗ ║"
echo "║   ███████╗ ╚████╔╝ ███████╗██║     ██║   ██║ ║"
echo "║   ╚════██║  ╚██╔╝  ╚════██║██║     ██║   ██║ ║"
echo "║   ███████║   ██║   ███████║╚██████╗╚██████╔╝ ║"
echo "║   ╚══════╝   ╚═╝   ╚══════╝ ╚═════╝ ╚═════╝  ║"
echo "║                                              ║"
echo "║      SYSTEM CONTROL CENTER v3.0              ║"
echo "║      Created By: Sharat S Unnithan           ║"
echo "║                                              ║"
echo "╚══════════════════════════════════════════════╝"
echo -e "${NC}"

# Quick stats
echo -e "\n  ${WHITE}${BOLD}═══ SYSTEM STATUS ═══${NC}"
echo -e "  🖥️  ${CYAN}Host:${NC}     $(hostname)"
echo -e "  🌐 ${CYAN}IP:${NC}       $(hostname -I | awk '{print $1}')"
echo -e "  ⚡ ${CYAN}CPU:${NC}      $(top -bn1 | grep 'Cpu' | head -1 | awk '{print $2}')%"
echo -e "  💾 ${CYAN}RAM:${NC}      $(free -h | awk '/Mem:/{print $3}')/$(free -h | awk '/Mem:/{print $2}')"
echo -e "  💿 ${CYAN}Disk:${NC}     $(df -h / | awk 'NR==2{print $5}') used"
echo -e "  ${DIM}──────────────────────────────────────────${NC}"

echo -e "\n  ${CYAN}${BOLD}═══ MODULES ═══${NC}\n"
echo -e "  ${GREEN}[1]${NC} 🖥️  ${BOLD}System${NC}        CPU, RAM, Disk, Processes"
echo -e "  ${GREEN}[2]${NC} 🌐 ${BOLD}Network${NC}       IP, MAC, Ports, Speed Test"
echo -e "  ${GREEN}[3]${NC} 📡 ${BOLD}WiFi Analyzer${NC} Scan, Security, Signal"
echo -e "  ${GREEN}[4]${NC} 📶 ${BOLD}Bluetooth${NC}     Scan, Connect, Status"
echo -e "  ${GREEN}[5]${NC} 🔒 ${BOLD}Security${NC}      Firewall, Ports, Updates"
echo -e "  ${GREEN}[6]${NC} 📊 ${BOLD}Live Monitor${NC}  Real-time CPU, RAM, Net"
echo -e ""
echo -e "  ${RED}[0]${NC} 🚪 ${BOLD}Exit${NC}"

echo -ne "\n  ${CYAN}Select Module: ${NC}"
read choice

case $choice in
    1) clear; bash "$DIR/modules/system/system.sh" ;;
    2) clear; bash "$DIR/modules/network/network.sh" ;;
    3) clear; bash "$DIR/modules/wifi/wifi.sh" ;;
    4) clear; bash "$DIR/modules/bluetooth/bluetooth.sh" ;;
    5) clear; bash "$DIR/modules/security/security.sh" ;;
    6) clear; bash "$DIR/modules/monitor/monitor.sh" ;;
    0) 
        clear
        echo -e "\n${GREEN}${BOLD}  ╔══════════════════════╗${NC}"
        echo -e "${GREEN}${BOLD}  ║  Thanks for using!   ║${NC}"
        echo -e "${GREEN}${BOLD}  ║  Sharat S Unnithan   ║${NC}"
        echo -e "${GREEN}${BOLD}  ╚══════════════════════╝${NC}\n"
        exit 0
        ;;
    *) echo -e "  ${RED}Invalid!${NC}"; sleep 1 ;;
esac
done
