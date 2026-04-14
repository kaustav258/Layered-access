#!/bin/bash

# Backup script (WIP)
# TODO: Restrict permissions properly before production

echo "[*] Running backup..."

tar -czf /tmp/backup.tar.gz /home/alpha 2>/dev/null

echo "[*] Backup completed."

# NOTE:
# I can run some commands as delta without password (check sudoers)
# but only specific binaries are allowed...