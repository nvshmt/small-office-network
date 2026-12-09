# Stage 01 · VLANs and Trunk

A switch (SW-1) puts STAFF-1 in VLAN 10 and GUEST-1 in VLAN 20. One 802.1Q trunk carries both VLANs to R1,
which has one sub-interface per VLAN (router-on-a-stick).

```
STAFF-1 (10.10.10.11) --VLAN 10--+
                                 SW-1 ==trunk (VLAN 10, 20)== R1 (eth1.10 .1, eth1.20 .1)
GUEST-1 (10.20.20.11) --VLAN 20--+
```

## Run it

```bash
cd stage-01-vlans-and-trunk
sudo containerlab deploy -t office.clab.yml
```

## Try it

```bash
docker exec clab-office-staff-1 ping -c 3 10.20.20.11      # STAFF-1 to GUEST-1, through R1
docker exec clab-office-staff-1 traceroute -n 10.20.20.11  # R1 (10.10.10.1) first, then GUEST-1
docker exec clab-office-sw-1 bridge vlan show              # the switch's VLAN table
```

Expected: 0% packet loss, and this VLAN table on SW-1:

```
eth1   10 PVID Egress Untagged     access port, VLAN 10 (Staff)
eth2   20 PVID Egress Untagged     access port, VLAN 20 (Guest)
eth3   10                          trunk to R1: VLAN 10 and 20, tagged
       20
```

## Stop it

```bash
sudo containerlab destroy -t office.clab.yml --cleanup
```

---

© 2026 Novi Sushmita. All rights reserved.
