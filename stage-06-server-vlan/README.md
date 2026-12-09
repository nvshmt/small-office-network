# Stage 06 · Server VLAN

A third switch, SW-C, holds the servers in VLAN 30: WEB-SRV (the office intranet) and DNS-SRV, which answers for
the office's own names like web.office.lan ([dns.conf](dns.conf)). Staff get DNS-SRV from DHCP; Guest get a
public DNS server and cannot reach Staff or the servers ([firewall.nft](firewall.nft)).

```
                 INTERNET (website 192.0.2.80, public DNS 192.0.2.53)
                   |
                   R1 (NAT, Guest filter, gateways .1, DHCP)
                   || trunk
                 SW-CORE
          trunk /     |     \ trunk
            SW-A    SW-B     SW-C
           /   \    /   \    /    \
     STAFF-1 GUEST-1 STAFF-2 GUEST-2 WEB-SRV DNS-SRV
                                     .10     .53   (10.30.30.0/24)
```

## Run it

```bash
cd stage-06-server-vlan
sudo containerlab deploy -t office.clab.yml
```

Give it about 20 seconds for DHCP.

## Try it

```bash
docker exec clab-office-staff-1 cat /etc/resolv.conf                          # nameserver 10.30.30.53
docker exec clab-office-staff-1 wget -qO- http://web.office.lan               # the intranet, by name
docker exec clab-office-staff-2 wget -qO- http://www.example.com/cgi-bin/whoami
docker exec clab-office-guest-1 cat /etc/resolv.conf                          # nameserver 192.0.2.53
docker exec clab-office-guest-1 wget -qO- -T 3 http://10.30.30.10             # blocked
```

Expected: Staff open the intranet by name and the public website through DNS-SRV; Guest uses the public DNS
server and cannot reach WEB-SRV (the download times out).

## Stop it

```bash
sudo containerlab destroy -t office.clab.yml --cleanup
```

---

© 2026 Novi Sushmita. All rights reserved.
