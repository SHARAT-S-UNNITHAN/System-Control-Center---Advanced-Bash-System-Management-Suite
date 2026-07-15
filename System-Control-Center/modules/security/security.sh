#!/bin/bash
GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; WHITE='\033[1;37m'; BOLD='\033[1m'; NC='\033[0m'

while true; do
clear
echo -e "${RED}${BOLD}═══ SECURITY MODULE ═══${NC}"
echo -e "  Firewall: $(sudo ufw status 2>/dev/null | grep -q 'active' && echo "${GREEN}ON${NC}" || echo "${RED}OFF${NC}")"
echo -e "  Open Ports: $(ss -tlnp 2>/dev/null | wc -l) listening"
echo ""

echo -e "${CYAN}Options:${NC}"
echo -e "  1) Firewall Status"
echo -e "  2) Open Ports"
echo -e "  3) Check Updates"
echo -e "  4) Toggle Firewall"
echo -e "  0) Back"
read -p "Choice: " c

case $c in
    1) clear; sudo ufw status verbose 2>/dev/null || echo "UFW not installed. Run: sudo apt install ufw"; read -p "Press Enter..." ;;
    2) clear; echo -e "${CYAN}═══ LISTENING PORTS ═══${NC}"; ss -tlnp 2>/dev/null; read -p "Press Enter..." ;;
    3) clear; echo "Checking updates..."; sudo apt update -qq 2>/dev/null; apt list --upgradable 2>/dev/null | tail -5; read -p "Press Enter..." ;;
    4) sudo ufw status 2>/dev/null | grep -q 'active' && { sudo ufw disable; echo "Firewall OFF"; } || { sudo ufw enable; echo "Firewall ON"; }; sleep 1 ;;
    0) exit ;;
esac
done
