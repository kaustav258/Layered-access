#!/bin/bash

# Start cron (optional)
service cron start

echo "[+] Starting SSH server on port 22..."

# Run SSH daemon in foreground
exec /usr/sbin/sshd -D