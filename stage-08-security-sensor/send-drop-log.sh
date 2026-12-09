#!/bin/sh
# Author: Novi Sushmita
#
# Runs on FW. Reads every packet the firewall drops (nftables logs them to NFLOG group 1), keeps a copy in
# /var/log/fw-drops.log and sends each line to SENSOR as a syslog message (UDP port 514).
tcpdump -l -n -tttt -i nflog:1 2>/dev/null | while read -r line; do
  echo "$line" >> /var/log/fw-drops.log
  echo "<132>fw: $line" | socat -u - UDP-SENDTO:10.0.0.6:514
done
