#!/bin/bash

# Create users
useradd -m bravo
useradd -m alpha
useradd -m delta

echo "bravo:bravo123" | chpasswd
echo "alpha:alphaxb283bc28b73e38yex8" | chpasswd
echo "delta:deltaxni2uxr2iurbyc237ry" | chpasswd

# Set ownership of home dirs
chown -R bravo:bravo /home/bravo
chown -R alpha:alpha /home/alpha

# -------------------------------
# Create protected flag directories
# -------------------------------
mkdir /home/bravo/flags
mkdir /home/alpha/flags
mkdir /home/delta/flags

# Move flags
cp /tmp/flags/flag1.txt /home/bravo/flags/flag1.txt
cp /tmp/flags/flag2.txt /home/alpha/flags/flag2.txt
cp /tmp/flags/flag3.txt /home/delta/flags/flag3.txt

# 🔐 Protect flags (Docker-safe)
chown -R root:root /home/bravo/flags
chown -R root:root /home/alpha/flags
chown -R root:root /home/delta/flags

chmod 444 /home/*/flags/flag*.txt
chmod 555 /home/*/flags

# -------------------------------
# Stage 1 (bravo → alpha)
# -------------------------------
echo "alpha:alphaxb283bc28b73e38yex8" >/.config
chmod 644 /.config

echo "Maybe check /opt directory..." > /home/bravo/hint.txt
chown bravo:bravo /home/bravo/hint.txt
# -------------------------------
# Stage 2 (alpha → delta)
# -------------------------------
echo "alpha ALL=(delta) NOPASSWD: /usr/bin/vim" >> /etc/sudoers

# -------------------------------
# Permissions
# -------------------------------
chmod 755 /home/bravo
chmod 750 /home/alpha
chmod 700 /home/delta

# Cleanup
rm -rf /flags /tmp/flags