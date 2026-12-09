# Stage 05 · Guest Isolation

R1 now filters traffic between the VLANs ([firewall.nft](firewall.nft)): Guest devices cannot open connections to
the Staff network, but still reach the internet. Staff can still reach Guest.

## Run it

```bash
cd stage-05-guest-isolation
sudo containerlab deploy -t office.clab.yml
```

Give it about 20 seconds for DHCP.

## Try it

```bash
docker exec clab-office-guest-2 ping -c 3 10.10.10.11                       # Guest to Staff: blocked
docker exec clab-office-guest-2 wget -qO- http://192.0.2.80/cgi-bin/whoami  # Guest to internet: allowed
docker exec clab-office-staff-1 ping -c 3 10.20.20.12                       # Staff to Guest: allowed
docker exec clab-office-r1 nft list chain inet filter forward               # the drop counter
```

Expected: 100% packet loss from GUEST-2 to STAFF-1, the website answers GUEST-2, 0% packet loss from STAFF-1
to GUEST-2, and the "Guest to Staff" rule counts the dropped packets.

## Stop it

```bash
sudo containerlab destroy -t office.clab.yml --cleanup
```

---

© 2026 Novi Sushmita. All rights reserved.
