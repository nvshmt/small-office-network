# Stage 00 · Hello Router

One router (R1) joins the Staff and Guest networks, so STAFF-1 and GUEST-1 can reach each other.

```
STAFF-1 (10.10.10.11) ---- R1 ---- GUEST-1 (10.20.20.11)
        10.10.10.0/24              10.20.20.0/24
```

## Run it

```bash
cd stage-00-hello-router
sudo containerlab deploy -t office.clab.yml
```

## Try it

```bash
docker exec clab-office-staff-1 ping -c 3 10.20.20.11      # STAFF-1 to GUEST-1, through R1
docker exec clab-office-staff-1 traceroute -n 10.20.20.11  # the path: R1 first, then GUEST-1
docker exec clab-office-r1 vtysh -c 'show ip route'        # R1's routing table
```

Expected: 0% packet loss, `ttl=63` (one router on the way), and two `C` (connected) routes on R1:

```
C>* 10.10.10.0/24 is directly connected, eth1
C>* 10.20.20.0/24 is directly connected, eth2
```

## Stop it

```bash
sudo containerlab destroy -t office.clab.yml --cleanup
```

---

© 2026 Novi Sushmita. All rights reserved.
