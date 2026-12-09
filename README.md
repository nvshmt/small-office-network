# Small Office Network

A small office network, built one stage at a time with [Containerlab](https://containerlab.dev). Each stage is a
folder you can run on its own: the previous stage plus one new skill.

Every stage keeps the same device names and addresses.

## Run it

Open it in your browser with GitHub Codespaces, nothing to install:

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/nvshmt/small-office-network?quickstart=1)

The button starts a Codespaces machine (2 vCPU, 8 GB RAM) on the visitor's own GitHub account, free within their monthly Codespaces hours, with everything already set up.

To run it on your own computer instead, you need Docker: open the folder in VS Code and choose "Reopen in Container". Then, either way:

```bash
cd stage-00-hello-router
sudo containerlab deploy -t office.clab.yml            # start the stage
# ... follow that stage's README ...
sudo containerlab destroy -t office.clab.yml --cleanup # stop it and clean up
```

For another stage, `cd` into its folder and run the same commands (the file is always `office.clab.yml`). Stop the codespace when you are done.

## Stages

| Stage | Adds |
|---|---|
| [00 · Hello Router](stage-00-hello-router/) | One router joins the Staff and Guest networks |
| [01 · VLANs and Trunk](stage-01-vlans-and-trunk/) | A switch with VLAN 10 and 20, an 802.1Q trunk, router-on-a-stick |
| [02 · DHCP](stage-02-dhcp/) | Devices get their address and gateway from R1 |
| [03 · Core and Access Switches](stage-03-core-and-access-switches/) | A core switch, two access switches and two more devices |
| [04 · NAT and Internet](stage-04-nat-and-internet/) | The office reaches the internet through one public address |
| [05 · Guest Isolation](stage-05-guest-isolation/) | Guest cannot reach Staff, but still reaches the internet |
| [06 · Server VLAN](stage-06-server-vlan/) | VLAN 30 with a web server and a DNS server for the office's names |
| [07 · Firewall and Scanner](stage-07-firewall-and-scanner/) | An edge firewall that drops and logs a scan from the internet |
| [08 · Security Sensor](stage-08-security-sensor/) | A mirror port and Suricata, which alerts on Guest traffic to Staff |

## Addresses

| Network | VLAN | Subnet | Gateway |
|---|---|---|---|
| Staff | 10 | 10.10.10.0/24 | 10.10.10.1 |
| Guest | 20 | 10.20.20.0/24 | 10.20.20.1 |
| Servers | 30 | 10.30.30.0/24 | 10.30.30.1 |
| Office public address | | 198.51.100.10 | 198.51.100.1 |

The public addresses (198.51.100.0/24, 192.0.2.0/24, 203.0.113.0/24) are ranges set aside for documentation,
so nothing in the network ever reaches a real host on the internet.

---

© 2026 Novi Sushmita. All rights reserved.
