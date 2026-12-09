#!/bin/sh
# Author: Novi Sushmita
#
# DHCP client hook for the office devices. It runs Alpine's own udhcpc script, which sets the address,
# gateway and DNS servers, with one change: Docker mounts /etc/resolv.conf into the container, so it can be
# written to but not replaced. The DNS servers go to a spare file first and are then copied in.
mkdir -p /etc/udhcpc
echo 'RESOLV_CONF=/tmp/resolv.conf' > /etc/udhcpc/udhcpc.conf
/usr/share/udhcpc/default.script "$@"
[ -s /tmp/resolv.conf ] && cat /tmp/resolv.conf > /etc/resolv.conf
exit 0
