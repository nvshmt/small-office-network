# Office Network Lab

A small office network, built one stage at a time with [Containerlab](https://containerlab.dev). Each stage is a
folder you can run on its own: the previous stage plus one new skill. The last stage matches the topology on my
portfolio: Staff, Guest and Server VLANs, a firewall, and a security sensor.

Every stage keeps the same device names and addresses, and each finished stage has a git tag (`stage-00`, `stage-01`, ...).

## Run it in your browser

<a href="https://codespaces.new/nvshmt/office-network-lab?quickstart=1"><img src="https://gitlab.com/rdodin/pics/-/wikis/uploads/d78a6f9f6869b3ac3c286928dd52fa08/run_in_codespaces-v1.svg" alt="Run in GitHub Codespaces"></a>

Opens the lab on a GitHub Codespaces machine (2 vCPU, 8 GB RAM), free within your GitHub account's monthly
Codespaces hours. Then follow the README of a stage. Nothing is installed on your computer. Stop the codespace when you are done.

## Stages

| Stage | Adds | Status |
|---|---|---|
| [00 · Hello Router](stage-00-hello-router/) | One router joins the Staff and Guest networks | Done |
| 01 · VLANs and Trunk | Switches, VLAN 10 and 20, an 802.1Q trunk, router-on-a-stick | Planned |
| 02 · DHCP | Devices get their address from R1 | Planned |
| 03 · NAT and Internet | The office reaches the internet through one public address | Planned |
| 04 · ACL | Guest cannot reach Staff, but still reaches the internet | Planned |
| 05 · Server VLAN | VLAN 30 with a web server and a DNS server | Planned |
| 06 · Firewall and Sensor | An edge firewall, a mirror port and a sensor that logs traffic | Planned |

## Addresses

| Network | VLAN | Subnet | Gateway |
|---|---|---|---|
| Staff | 10 | 10.10.10.0/24 | 10.10.10.1 |
| Guest | 20 | 10.20.20.0/24 | 10.20.20.1 |
| Server | 30 | 10.30.30.0/24 | 10.30.30.1 |
