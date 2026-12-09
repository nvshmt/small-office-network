# Stage 04 · NAT and Internet

R1 gets a second cable, to the internet, with one public address (198.51.100.10). Every office device reaches
the internet through it: R1 swaps the private source address for its public one (NAT, in [firewall.nft](firewall.nft)).

INTERNET stands in for the internet. It has one public website (192.0.2.80) that shows each visitor's address,
and no route to the office's private networks.

```
INTERNET (198.51.100.1, website 192.0.2.80)
   |
   R1 (198.51.100.10, NAT)
   || trunk
 SW-CORE, SW-A, SW-B and the four devices from stage 03
```

## Run it

```bash
cd stage-04-nat-and-internet
sudo containerlab deploy -t office.clab.yml
```

Give it about 20 seconds for DHCP.

## Try it

```bash
docker exec clab-office-staff-1 wget -qO- http://192.0.2.80/cgi-bin/whoami
docker exec clab-office-guest-2 wget -qO- http://192.0.2.80/cgi-bin/whoami
```

Expected, from both devices:

```
You came from 198.51.100.10
```

The website sees R1's public address, never 10.10.10.11 or 10.20.20.12.

## Stop it

```bash
sudo containerlab destroy -t office.clab.yml --cleanup
```

---

© 2026 Novi Sushmita. All rights reserved.
