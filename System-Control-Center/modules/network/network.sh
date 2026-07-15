#!/bin/bash
GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; WHITE='\033[1;37m'; BOLD='\033[1m'; DIM='\033[2m'; NC='\033[0m'

banner() {
    clear
    echo -e "${CYAN}${BOLD}"
    echo "╔══════════════════════════════════════════╗"
    echo "║          NETWORK COMMAND CENTER          ║"
    echo "║     Created By: Sharat S Unnithan        ║"
    echo "╚══════════════════════════════════════════╝"
    echo -e "${NC}"
    echo -e "  ${WHITE}Local:${NC} $(hostname -I | awk '{print $1}') | ${WHITE}Public:${NC} $(curl -s --max-time 2 https://api.ipify.org 2>/dev/null || echo 'Offline')"
    echo -e "  ${DIM}────────────────────────────────────────────${NC}"
}

install_speedtest() {
    echo -e "\n${YELLOW}[*] Installing Speedtest CLI...${NC}"
    
    # Download and install official speedtest
    curl -s https://packagecloud.io/install/repositories/ookla/speedtest-cli/script.deb.sh | sudo bash 2>/dev/null
    sudo apt install -y speedtest 2>/dev/null || {
        # Fallback: download binary directly
        wget -q -O /tmp/speedtest.tgz https://install.speedtest.net/app/cli/ookla-speedtest-1.2.0-linux-x86_64.tgz 2>/dev/null
        tar xf /tmp/speedtest.tgz -C /tmp/ 2>/dev/null
        sudo mv /tmp/speedtest /usr/local/bin/ 2>/dev/null
        rm /tmp/speedtest.tgz
    }
    
    if command -v speedtest &>/dev/null; then
        echo -e "${GREEN}[+] Speedtest installed!${NC}"
    else
        echo -e "${YELLOW}[!] Using backup method...${NC}"
    fi
}

speed_test() {
    clear
    echo -e "${CYAN}${BOLD}"
    echo "╔══════════════════════════════════════════════╗"
    echo "║   ⚡ INTERNET SPEED TEST ⚡                  ║"
    echo "║   Created By: Sharat S Unnithan             ║"
    echo "╚══════════════════════════════════════════════╝"
    echo -e "${NC}\n"
    
    # Check if speedtest CLI is installed
    if ! command -v speedtest &>/dev/null; then
        echo -e "${YELLOW}[!] Speedtest CLI not installed${NC}"
        echo -e "  Install: sudo apt install speedtest-cli"
        echo -e "  Or: pip install speedtest-cli"
        read -p "  Try to install now? (y/N): " install
        [[ "$install" =~ ^[Yy]$ ]] && install_speedtest
    fi
    
    echo -e "${YELLOW}[*] Running speed test...${NC}\n"
    
    if command -v speedtest &>/dev/null; then
        # Use official speedtest CLI with nice output
        echo -e "  ${DIM}Connecting to Speedtest.net servers...${NC}"
        speedtest --progress=yes 2>/dev/null || speedtest 2>/dev/null
    elif command -v speedtest-cli &>/dev/null; then
        speedtest-cli --simple 2>/dev/null
    else
        # Manual test as fallback
        echo -e "  ${YELLOW}[*] Running manual speed test...${NC}\n"
        
        # Ping
        echo -e "  ${WHITE}Ping Test:${NC}"
        local p1=$(ping -c 1 8.8.8.8 2>/dev/null | grep "time=" | awk -F'time=' '{print $2}' | awk '{print $1}')
        local p2=$(ping -c 1 1.1.1.1 2>/dev/null | grep "time=" | awk -F'time=' '{print $2}' | awk '{print $1}')
        echo -e "    Google: ${GREEN}${p1:-N/A}ms${NC}"
        echo -e "    Cloudflare: ${GREEN}${p2:-N/A}ms${NC}"
        
        # Download test with larger file
        echo -e "\n  ${WHITE}Download Test (10MB):${NC}"
        local start=$(date +%s%N)
        local size=$(curl -s -o /dev/null -w "%{size_download}" --max-time 30 \
            "http://ipv4.download.thinkbroadband.com/10MB.zip" 2>/dev/null)
        local end=$(date +%s%N)
        local time_ms=$(( (end - start) / 1000000 ))
        
        if [[ "$size" -gt 1000000 ]]; then
            local speed_mbps=$(echo "scale=1; ($size * 8) / ($time_ms * 1000)" | bc)
            echo -e "    ${GREEN}${speed_mbps} Mbps${NC} (${size} bytes in ${time_ms}ms)"
        else
            echo -e "    ${RED}Server unreachable${NC}"
        fi
    fi
    
    echo -e "\n  ${CYAN}${BOLD}════════════════════════════════════════${NC}"
}

while true; do
    banner
    echo -e "\n  ${GREEN}[1]${NC} 📋 IP Details"
    echo -e "  ${GREEN}[2]${NC} 🔌 MAC Addresses"
    echo -e "  ${GREEN}[3]${NC} 🔍 Port Scanner"
    echo -e "  ${GREEN}[4]${NC} ⚡ Speed Test (Speedtest.net)"
    echo -e "  ${GREEN}[5]${NC} 📡 Connections"
    echo -e "  ${RED}[0]${NC} 🚪 Back"
    read -p "  Choice: " c
    case $c in
        1) clear; ip -br addr; ip route | head -3; read -p "Press Enter..." ;;
        2) clear; for i in $(ls /sys/class/net/ | grep -v lo); do echo "  $i: $(cat /sys/class/net/$i/address)"; done; read -p "Press Enter..." ;;
        3) read -p "Target: " t; [[ -n "$t" ]] && for p in 22 80 443 8080; do timeout 1 bash -c "echo >/dev/tcp/$t/$p" 2>/dev/null && echo -e "  ${GREEN}OPEN${NC} $p" || echo -e "  ${RED}CLOSED${NC} $p"; done; read -p "Press Enter..." ;;
        4) speed_test; read -p "Press Enter..." ;;
        5) clear; ss -tunap | head -15; read -p "Press Enter..." ;;
        0) exit 0 ;;
    esac
done
