#!/bin/bash
# Intelligent Barrier Client Monitor
# This script ensures barrierc only runs when the server is reachable.

SERVER_IP="100.127.196.96" # REPLACE WITH YOUR SERVER TAILSCALE IP
PORT="24800"

while true; do
    # 1. Check if Tailscale interface is up
    if tailscale ip -4 | grep -q '100.'; then
        
        # 2. Check if the server port is reachable
        if nc -zv -w 2 $SERVER_IP $PORT >/dev/null 2>&1; then
            
            # 3. Launch barrierc if not running
            if ! pgrep -x "barrierc" > /dev/null; then
                export DISPLAY=:0
                export XAUTHORITY=$(find /run/user/$UID/gdm/ -name Xauthority | head -n 1)
                
                /usr/bin/barrierc -f --no-tray --enable-crypto $SERVER_IP:$PORT &
            fi
            sleep 60 # Connected, check again in 1 minute
        else
            # Server not found, cleanup if necessary
            pkill -x "barrierc"
            sleep 20 # Wait before next check
        fi
    else
        sleep 10 # Waiting for Tailscale
    fi
done
