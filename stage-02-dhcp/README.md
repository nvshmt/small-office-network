# Stage 02 · DHCP

R1 hands out addresses in both VLANs with dnsmasq ([dhcp.conf](dhcp.conf)). STAFF-1 and GUEST-1 have no fixed
address any more: they ask for one, and R1 gives each its reserved address and gateway.

```
STAFF-1 (DHCP: 10.10.10.11) --+
                              SW-1 ==trunk== R1 (gateways .1, DHCP server)
GUEST-1 (DHCP: 10.20.20.11) --+
```

## Run it

```bash
cd stage-02-dhcp
sudo containerlab deploy -t office.clab.yml
```

Give it about 20 seconds after the deploy: R1 installs its DHCP server first, and the devices keep asking
until it answers.

## Try it

```bash
docker exec clab-office-staff-1 ip -4 addr show eth1        # 10.10.10.11, from DHCP
docker exec clab-office-staff-1 ip route                    # default via 10.10.10.1
docker exec clab-office-r1 cat /var/lib/misc/dnsmasq.leases # R1's list of handed-out addresses
docker exec clab-office-staff-1 ping -c 3 10.20.20.11
```

Expected: STAFF-1 has 10.10.10.11 and GUEST-1 has 10.20.20.11, both in R1's lease list, and 0% packet loss.

## Stop it

```bash
sudo containerlab destroy -t office.clab.yml --cleanup
```

---

© 2026 Novi Sushmita. All rights reserved.
