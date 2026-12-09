# Small Office Network

A small office network, built one stage at a time with [Containerlab](https://containerlab.dev). Each stage is a
folder you can run on its own: the previous stage plus one new skill.

Every stage keeps the same device names and addresses, and each finished stage has a git tag (`stage-00`, `stage-01`, ...).

## Run it in your browser

<a href="https://codespaces.new/nvshmt/small-office-network?quickstart=1"><img src="https://gitlab.com/rdodin/pics/-/wikis/uploads/d78a6f9f6869b3ac3c286928dd52fa08/run_in_codespaces-v1.svg" alt="Run in GitHub Codespaces"></a>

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
