#!/bin/bash
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
BOLD='\033[1m'
DIM='\033[2m'
NC='\033[0m'

WIFI=$(iwconfig 2>/dev/null | grep "802.11" | awk '{print $1}' | head -1)

banner() {
    clear
    echo -e "${CYAN}${BOLD}"
    echo "╔══════════════════════════════════════════╗"
    echo "║                                          ║"
    echo "║   ██╗    ██╗██╗███████╗██╗              ║"
    echo "║   ██║    ██║██║██╔════╝██║              ║"
    echo "║   ██║ █╗ ██║██║█████╗  ██║              ║"
    echo "║   ██║███╗██║██║██╔══╝  ██║              ║"
    echo "║   ╚███╔███╔╝██║██║     ██║              ║"
    echo "║    ╚══╝╚══╝ ╚═╝╚═╝     ╚═╝              ║"
    echo "║                                          ║"
    echo "║        WiFi ANALYZER PRO                 ║"
    echo "║   Created By: Sharat S Unnithan          ║"
    echo "║                                          ║"
    echo "╚══════════════════════════════════════════╝"
    echo -e "${NC}"
    [[ -n "$WIFI" ]] && echo -e "  ${GREEN}✓${NC} Adapter: $WIFI | Connected: $(iwconfig $WIFI 2>/dev/null | grep ESSID | cut -d'"' -f2 || echo 'No')"
    echo -e "  ${DIM}────────────────────────────────────────────${NC}"
}

scan_networks() {
    banner
    echo -e "\n${YELLOW}[*] Scanning WiFi networks...${NC}\n"
    
    command -v nmcli &>/dev/null || sudo apt install -y network-manager 2>/dev/null
    nmcli dev wifi rescan 2>/dev/null
    sleep 2
    
    nmcli -t -f SSID,SIGNAL,SECURITY dev wifi list 2>/dev/null | grep -v "^:$" | head -20 | while IFS=':' read ssid signal sec; do
        [[ -z "$ssid" ]] && continue
        local icon="🔒"
        [[ -z "$sec" ]] && icon="${RED}🔓 OPEN${NC}"
        [[ "$sec" == *"WEP"* ]] && icon="${RED}⚠ WEP${NC}"
        
        printf "  ${GREEN}◆${NC} %-25s " "${ssid:0:25}"
        printf "Signal: ${YELLOW}%-3s%%${NC} " "$signal"
        echo -e "$icon"
    done
}

check_security() {
    banner
    echo -e "\n${WHITE}Nearby Networks:${NC}"
    nmcli -t -f SSID dev wifi list 2>/dev/null | grep -v "^:$" | head -10 | awk -F: '{print "  "$1}'
    
    read -p "WiFi name: " ssid
    [[ -z "$ssid" ]] && return
    
    local info=$(nmcli -t -f SSID,SIGNAL,SECURITY,CHAN dev wifi list 2>/dev/null | grep -F "$ssid" | head -1)
    
    if [[ -z "$info" ]]; then
        echo -e "\n${RED}[!] Network not found in range${NC}"
        read -p "Press Enter..."
        return
    fi
    
    local signal=$(echo "$info" | cut -d: -f2)
    local sec=$(echo "$info" | cut -d: -f3)
    local chan=$(echo "$info" | cut -d: -f4)
    
    clear
    echo -e "${CYAN}${BOLD}"
    echo "╔══════════════════════════════════════╗"
    echo "║   🔍 SECURITY REPORT: $ssid"
    echo "╚══════════════════════════════════════╝"
    echo -e "${NC}\n"
    
    echo -e "  ${WHITE}Signal:${NC}   $signal%"
    echo -e "  ${WHITE}Channel:${NC}  $chan"
    
    echo -e "\n  ${WHITE}Security:${NC}"
    case "$sec" in
        *WPA3*) echo -e "  ${GREEN}[✓] WPA3 - Best Security${NC}" ;;
        *WPA2*) echo -e "  ${GREEN}[✓] WPA2 - Good${NC}"; echo -e "  ${YELLOW}Tip: Disable WPS in router${NC}" ;;
        *WEP*)  echo -e "  ${RED}[⚠] WEP - CRACKABLE IN MINUTES!${NC}" ;;
        "")     echo -e "  ${RED}[⚠] OPEN NETWORK - NO PASSWORD!${NC}" ;;
        *)      echo -e "  ${YELLOW}[!] $sec${NC}" ;;
    esac
    
    echo -e "\n  ${WHITE}Signal Bar:${NC}"
    local bars=$((signal / 5))
    printf "  ["
    for ((i=0; i<bars; i++)); do printf "${GREEN}█${NC}"; done
    for ((i=bars; i<20; i++)); do printf "${DIM}░${NC}"; done
    printf "] ${signal}%%\n"
    
    echo -e "\n  ${WHITE}Recommendations:${NC}"
    echo -e "  • Use strong password"
    echo -e "  • Keep router updated"
    echo -e "  • Disable WPS"
}

connected_info() {
    banner
    echo -e "\n${WHITE}═══ CONNECTED WiFi ═══${NC}\n"
    [[ -z "$WIFI" ]] && { echo "No WiFi"; return; }
    
    echo -e "  SSID:  $(iwconfig $WIFI 2>/dev/null | grep ESSID | cut -d'"' -f2)"
    echo -e "  IP:    $(ip addr show $WIFI 2>/dev/null | grep 'inet ' | awk '{print $2}')"
    echo -e "  Signal:$(iwconfig $WIFI 2>/dev/null | grep 'Signal' | awk -F'=' '{print $3}' | awk '{print $1}')"
    echo -e "  Rate:  $(iwconfig $WIFI 2>/dev/null | grep 'Bit Rate' | awk -F'=' '{print $2}' | awk '{print $1}') Mb/s"
}

while true; do
    banner
    echo -e "\n  ${GREEN}[1]${NC} Scan Networks"
    echo -e "  ${GREEN}[2]${NC} Security Analysis"
    echo -e "  ${GREEN}[3]${NC} Connection Info"
    echo -e "  ${RED}[0]${NC} Back to Main Menu"
    read -p "  Choice: " c
    case $c in
        1) scan_networks; read -p "Press Enter..." ;;
        2) check_security; read -p "Press Enter..." ;;
        3) connected_info; read -p "Press Enter..." ;;
        0) exit 0 ;;
    esac
done
