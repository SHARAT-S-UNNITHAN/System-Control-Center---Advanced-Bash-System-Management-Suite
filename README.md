# System Control Center - Advanced Bash System Management Suite

> **A professional, all-in-one Linux system administration tool with an interactive terminal interface.**

[![Version](https://img.shields.io/badge/version-1.0-blue.svg)](https://github.com/SHARAT-S-UNNITHAN/System-Control-Center---Advanced-Bash-System-Management-Suite)
[![Bash](https://img.shields.io/badge/bash-5.0+-green.svg)](https://www.gnu.org/software/bash/)
[![License](https://img.shields.io/badge/license-MIT-orange.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](http://makeapullrequest.com)

---

## 📋 Table of Contents
- [Overview](#overview)
- [✨ Features](#-features)
- [🚀 Quick Start](#-quick-start)
- [📦 Modules](#-modules)
- [🛠️ Requirements](#%EF%B8%8F-requirements)
- [📸 Screenshots](#-screenshots)
- [🔧 Configuration](#-configuration)
- [🤝 Contributing](#-contributing)
- [📄 License](#-license)
- [👨‍💻 Author](#-author)

---

## 📖 Overview

**System Control Center** is a powerful, terminal-based system management suite that consolidates essential administration tools into one intuitive interface. Built entirely in **Bash**, it provides real-time monitoring and control over every critical aspect of your Linux system.

Perfect for system administrators, DevOps engineers, network managers, and Linux enthusiasts who prefer the efficiency of the command line without sacrificing functionality or visual clarity.

---

## ✨ Features

### 🎨 **Interactive Dashboard**
- Color-coded, intuitive terminal UI
- Real-time system overview at a glance
- Keyboard-friendly navigation

### 🖥️ **System Management**
- CPU usage and statistics
- Memory (RAM) monitoring
- Disk space analysis
- Process management

### 🌐 **Network Tools**
- IP address management
- Network interface status
- Port scanning
- Internet speed testing

### 📡 **WiFi Analyzer**
- Available network scanning
- Signal strength monitoring
- Security protocol detection
- Channel analysis

### 📶 **Bluetooth Manager**
- Device discovery
- Pairing management
- Signal strength monitoring
- Connection control

### 🔒 **Security Suite**
- Firewall management (iptables)
- Port security scanning
- System hardening checks
- Vulnerability assessment

### 📊 **Live Monitor**
- Real-time performance graphs
- System log viewer
- Historical data tracking
- Alert system

---

## 🚀 Quick Start

### Installation

```bash
# Clone the repository
git clone https://github.com/SHARAT-S-UNNITHAN/System-Control-Center---Advanced-Bash-System-Management-Suite.git

# Navigate to the directory
cd System-Control-Center---Advanced-Bash-System-Management-Suite

# Make the launcher executable
chmod +x syscontrol.sh

# Run the application
./syscontrol.sh
```

### First Run
The application will automatically detect your system configuration and present the main dashboard. Use the number keys to navigate between modules.

---

## 📦 Modules

### 1. System Module 🖥️
**Functions:**
- View CPU load and core usage
- Monitor memory consumption
- Analyze disk partitions
- Manage running processes
- Display detailed system information

### 2. Network Module 🌐
**Functions:**
- Show IP addresses (local and public)
- Display MAC addresses
- Scan open ports
- Test internet speed
- Monitor network traffic

### 3. WiFi Analyzer 📡
**Functions:**
- Scan available WiFi networks
- Display signal strength (dBm)
- Show security protocols (WPA2, WPA3, etc.)
- Analyze channel interference
- Connect to networks

### 4. Bluetooth Module 📶
**Functions:**
- Discover nearby devices
- Pair/unpair devices
- Check connection status
- Monitor signal strength
- Send/receive files

### 5. Security Module 🔒
**Functions:**
- Configure firewall rules
- Scan for open ports
- Check system hardening status
- Run vulnerability scans
- View security logs

### 6. Monitor Module 📊
**Functions:**
- Display real-time system graphs
- View system logs
- Monitor service status
- Set performance alerts
- Export reports

---

## 🛠️ Requirements

| Requirement | Minimum Version |
|-------------|-----------------|
| **Operating System** | Linux (any distribution) |
| **Bash** | 5.0 or higher |
| **Sudo Privileges** | Required for certain modules |
| **Internet** | Required for network modules |

### Dependencies
The tool uses standard Linux utilities that are pre-installed on most distributions:
- `awk`, `grep`, `sed`
- `top`, `free`, `df`
- `ip`, `ifconfig`, `ping`
- `iwconfig`, `bluetoothctl`
- `iptables` (for security module)

---

## 📸 Screenshots



```
┌────────────────────────────────────────────────────────────┐
│                                                           │
│   ███████╗██╗   ██╗███████╗ ██████╗ ██████╗ ███╗   ██╗  │
│   ██╔════╝╚██╗ ██╔╝██╔════╝██╔════╝██╔═══██╗████╗  ██║  │
│   ███████╗ ╚████╔╝ ███████╗██║     ██║   ██║██╔██╗ ██║  │
│   ╚════██║  ╚██╔╝  ╚════██║██║     ██║   ██║██║╚██╗██║  │
│   ███████║   ██║   ███████║╚██████╗╚██████╔╝██║ ╚████║  │
│   ╚══════╝   ╚═╝   ╚══════╝ ╚═════╝ ╚═════╝ ╚═╝  ╚═══╝  │
│                                                           │
│          SYSTEM CONTROL CENTER v1.0                       │
│                                                           │
├────────────────────────────────────────────────────────────┤
│  ═══ SYSTEM OVERVIEW ═══                                 │
│  Host:     myserver.local                                 │
│  IP:       192.168.1.100                                 │
│  CPU:      15%                                           │
│  RAM:      4.2/16GB                                      │
│  Disk:     120/500GB                                     │
├────────────────────────────────────────────────────────────┤
│  [1] System   [2] Network   [3] WiFi   [4] Bluetooth     │
│  [5] Security [6] Monitor   [0] Exit                     │
└────────────────────────────────────────────────────────────┘
```

---

## 🔧 Configuration

### Customizing Settings
Configuration files are located in the `config/` directory:

```bash
config/
├── system.conf      # System monitoring settings
├── network.conf     # Network preferences
├── wifi.conf        # WiFi scanner options
├── security.conf    # Security module config
└── monitor.conf     # Monitor display settings
```

### Module Development
The modular architecture allows easy extension:

```bash
# Create a new module
mkdir -p modules/my_module
cat > modules/my_module/my_module.sh << 'EOF'
#!/bin/bash
# Your module code here
EOF
chmod +x modules/my_module/my_module.sh
```

---

## 🤝 Contributing

We welcome contributions! Here's how you can help:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/AmazingFeature`)
3. **Commit** your changes (`git commit -m 'Add some AmazingFeature'`)
4. **Push** to the branch (`git push origin feature/AmazingFeature`)
5. **Open** a Pull Request

### Guidelines
- Maintain code quality and consistency
- Update documentation as needed
- Test thoroughly before submitting
- Follow the existing code structure

---

## 📄 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2026 Sharat S Unnithan

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction...
```

---

## 👨‍💻 Author

**Sharat S Unnithan**
- GitHub: [@SHARAT-S-UNNITHAN](https://github.com/SHARAT-S-UNNITHAN)
- Project: [System Control Center](https://github.com/SHARAT-S-UNNITHAN/System-Control-Center---Advanced-Bash-System-Management-Suite)

---

## ⭐ Support

If you find this project useful, please consider:
- **Starring** the repository on GitHub
- **Sharing** it with your network
- **Contributing** code, documentation, or suggestions
- **Reporting** issues and requesting features

---

<div align="center">
  Made with ❤️ by Sharat S Unnithan
</div>
