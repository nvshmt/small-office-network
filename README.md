# Small Office Network

A small office network, built one stage at a time with [Containerlab](https://containerlab.dev). Each stage is a
folder you can run on its own: the previous stage plus one new skill.

Every stage keeps the same device names and addresses.

## Run it in your browser

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/nvshmt/small-office-network?quickstart=1)

Or open [codespaces.new/nvshmt/small-office-network](https://codespaces.new/nvshmt/small-office-network?quickstart=1).

Opens the network on a GitHub Codespaces machine (2 vCPU, 8 GB RAM), free within your GitHub account's monthly
Codespaces hours. Then follow the README of a stage. Nothing is installed on your computer. Stop the codespace when you are done.

## Stages

| Stage | Adds |
|---|---|
| [00 · Hello Router](stage-00-hello-router/) | One router joins the Staff and Guest networks |

## Addresses

| Network | Subnet | Gateway |
|---|---|---|
| Staff | 10.10.10.0/24 | 10.10.10.1 |
| Guest | 10.20.20.0/24 | 10.20.20.1 |

---

© 2026 Novi Sushmita. All rights reserved.
