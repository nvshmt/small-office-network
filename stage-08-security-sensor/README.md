# Stage 08 · Security Sensor

SENSOR watches the office. The core switch copies every packet that enters it to SENSOR (a mirror port), where
Suricata raises an alert when a Guest device tries to reach Staff or the servers ([office.rules](office.rules)).
FW sends SENSOR a line for every packet it drops ([send-drop-log.sh](send-drop-log.sh)), such as each probe from
SCANNER. This is the full office network.

```
SCANNER -- INTERNET
             |
             FW (drops and logs) ............ drop log ............
             |                                                    :
             R1                                                   :
             || trunk                                             :
           SW-CORE ............... mirror port ................ SENSOR (Suricata)
       trunk /  |  \ trunk
        SW-A  SW-B  SW-C, and the devices from stage 06
```

## Run it

```bash
cd stage-08-security-sensor
sudo containerlab deploy -t office.clab.yml
```

Give it about 30 seconds: SENSOR installs Suricata.

## Try it

```bash
docker exec clab-office-guest-2 ping -c 2 10.10.10.11                         # Guest to Staff, blocked by R1
docker exec clab-office-scanner nmap -Pn -n -p 22,80,443,445 198.51.100.10   # scan, dropped by FW
docker exec clab-office-sensor cat /var/log/suricata/fast.log                 # Suricata's alerts
docker exec clab-office-sensor cat /var/log/fw.log                            # FW's drop log, on SENSOR
```

Expected: an alert "OFFICE Guest device pinged a Staff device" from 10.20.20.12 to 10.10.10.11, and one line
in fw.log for each probe from 203.0.113.66.

## Stop it

```bash
sudo containerlab destroy -t office.clab.yml --cleanup
```

---

© 2026 Novi Sushmita. All rights reserved.
