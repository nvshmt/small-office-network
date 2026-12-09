# Stage 07 · Firewall and Scanner

FW now stands between the internet and R1 ([fw.nft](fw.nft)). It holds the public address (198.51.100.10) and
the NAT, lets the office start connections out, and drops and logs everything the internet tries to start in.
SCANNER, on the internet side (203.0.113.66), scans the office's public address. R1 keeps routing and the
Guest filter ([r1.nft](r1.nft)).

```
SCANNER (203.0.113.66) -- INTERNET
                            |
                            FW (198.51.100.10, NAT, drops and logs what comes in)
                            | 10.0.0.0/30
                            R1 (Guest filter, gateways .1, DHCP)
                            || trunk
                          SW-CORE, SW-A, SW-B, SW-C and the devices from stage 06
```

## Run it

```bash
cd stage-07-firewall-and-scanner
sudo containerlab deploy -t office.clab.yml
```

Give it about 20 seconds for DHCP.

## Try it

```bash
docker exec clab-office-scanner nmap -Pn -n -p 22,80,443,445 198.51.100.10   # the scan
docker exec clab-office-fw cat /var/log/fw-drops.log                          # what FW dropped
docker exec clab-office-staff-1 wget -qO- http://www.example.com/cgi-bin/whoami
```

Expected: every scanned port is `filtered`, FW's log has one line per probe from 203.0.113.66, and the
office still reaches the website (it still sees 198.51.100.10).

## Stop it

```bash
sudo containerlab destroy -t office.clab.yml --cleanup
```

---

© 2026 Novi Sushmita. All rights reserved.
