#!/bin/bash
GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; WHITE='\033[1;37m'; BOLD='\033[1m'; NC='\033[0m'

while true; do
clear
echo -e "${CYAN}${BOLD}═══ BLUETOOTH MODULE ═══${NC}"

# Check and start bluetooth
if ! systemctl is-active --quiet bluetooth 2>/dev/null; then
    echo -e "  ${YELLOW}Bluetooth not running${NC}"
    echo -e "  1) Start Bluetooth"
    echo -e "  0) Back"
    read -p "Choice: " c
    [[ "$c" == "1" ]] && { sudo systemctl start bluetooth; echo "Started"; sleep 2; }
    [[ "$c" == "0" ]] && exit
    continue
fi

echo -e "  ${GREEN}Bluetooth: Active${NC}"
echo -e "  Adapter: $(hciconfig 2>/dev/null | grep -o 'hci[0-9]' || echo 'None')"
echo ""
echo -e "${CYAN}Options:${NC}"
echo -e "  1) Scan Devices"
echo -e "  2) Paired Devices"
echo -e "  3) Show Status"
echo -e "  0) Back"
read -p "Choice: " c

case $c in
    1)
        clear
        echo "Scanning (10s)..."
        sudo hciconfig hci0 up 2>/dev/null
        timeout 10 bluetoothctl scan on 2>/dev/null | grep "Device" || echo "No devices found"
        read -p "Press Enter..."
        ;;
    2)
        clear
        bluetoothctl paired-devices 2>/dev/null || echo "No paired devices"
        read -p "Press Enter..."
        ;;
    3)
        clear
        bluetoothctl show 2>/dev/null
        read -p "Press Enter..."
        ;;
    0) exit ;;
esac
done
