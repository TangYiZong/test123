#!/bin/bash
echo "Starting background networking tools..."

# ⚠️ CRITICAL ENGINEERING NOTE:
# You cannot use 'wg-quick' or standard WireGuard here. 
# Flux's Git Deploy containers do NOT have 'sudo' or kernel 'NET_ADMIN' rights.

# Instead, download and run a Userspace VPN (like Tailscale or Wireproxy)
# Example: Downloading Tailscale to run in userspace mode
wget https://pkgs.tailscale.com/stable/tailscale_1.62.0_amd64.tgz
tar xzf tailscale_1.62.0_amd64.tgz

# Run tailscale daemon in userspace (no root required)
./tailscale_1.62.0_amd64/tailscaled --tun=userspace-networking --socks5-server=localhost:1055 &
sleep 5
./tailscale_1.62.0_amd64/tailscale up --authkey=${TAILSCALE_AUTH_KEY} --advertise-exit-node