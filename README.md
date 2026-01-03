# Barrier + Tailscale Intelligent Auto-Connection

This repository provides a robust, low-resource solution for automatically connecting **Barrier** (keyboard and mouse sharing) over a **Tailscale** network.

## Features
- **Intelligent Monitoring**: A bash script that checks if the server is online before attempting to connect.
- **Zero Resource Waste**: Passive monitoring with `nc` (netcat) consumes 0% CPU when not connected.
- **Systemd Integration**: Runs as a user service, ensuring persistence across reboots.
- **SSL Ready**: Configuration for secure encrypted communication.
- **Network Independent**: Works flawlessly over Tailscale, bypassing router changes or local IP shifts.

## Repository Structure
- `monitor/barrier-monitor.sh`: The core logic for re-connection.
- `systemd/barrier-monitor.service`: Configuration to run the monitor as a service.
- `config/barrier.conf.example`: Example screen alignment configuration.

## Setup Instructions

### 1. Requirements
- Linux on both Server and Client.
- [Tailscale](https://tailscale.com/) installed and authenticated.
- [Barrier](https://github.com/debauchee/barrier) installed on both.
- `netcat` (nc) installed on the client laptop.

### 2. Server Configuration
On your main computer (the one with the keyboard/mouse):
1. Copy `config/barrier.conf.example` to `~/.local/share/barrier/barrier.conf`.
2. Edit the file to match your screen names (`hostname`).
3. (Optional) Configure SSL fingerprints in `~/.local/share/barrier/SSL/Fingerprints/TrustedClients.txt`.

### 3. Client (Laptop) Configuration
1. Copy `monitor/barrier-monitor.sh` to `~/.local/bin/`.
2. Edit `SERVER_IP` in the script with your Server's Tailscale IP.
3. Make it executable: `chmod +x ~/.local/bin/barrier-monitor.sh`.
4. Copy `systemd/barrier-monitor.service` to `~/.config/systemd/user/`.
5. Enable and start:
   ```bash
   systemctl --user daemon-reload
   systemctl --user enable barrier-monitor.service
   systemctl --user start barrier-monitor.service
   ```

## Why this exists?
Standard Barrier autostart often fails if the network (Tailscale/WiFi) isn't ready or if the server starts after the client. This "Intelligent Monitor" handles the order of operations and network latency automatically.
