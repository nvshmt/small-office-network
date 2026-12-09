# Stage 03 · Core and Access Switches

The office grows to two access switches. Each has a Staff port and a Guest port and a trunk to the core switch,
and the core switch has one trunk to R1. STAFF-2 and GUEST-2 join through DHCP.

```
                 R1 (gateways .1, DHCP)
                 || trunk
               SW-CORE
         trunk /       \ trunk
           SW-A         SW-B
          /    \       /    \
    STAFF-1  GUEST-1 STAFF-2  GUEST-2
      .11      .11     .12      .12
```

## Run it

```bash
cd stage-03-core-and-access-switches
sudo containerlab deploy -t office.clab.yml
```

Give it about 20 seconds for DHCP.

## Try it

```bash
docker exec clab-office-staff-1 traceroute -n 10.10.10.12  # STAFF-1 to STAFF-2: same VLAN, no router
docker exec clab-office-staff-1 traceroute -n 10.20.20.12  # STAFF-1 to GUEST-2: through R1
```

Expected: STAFF-2 is one hop away (the switches carry VLAN 10 from SW-A to SW-B through the core),
while GUEST-2 is reached through R1 (10.10.10.1).

## Stop it

```bash
sudo containerlab destroy -t office.clab.yml --cleanup
```

---

© 2026 Novi Sushmita. All rights reserved.
