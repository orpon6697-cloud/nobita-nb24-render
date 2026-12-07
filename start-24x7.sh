#!/bin/bash
# NOBITA NB24 — phone thekei jotokkhon chalu rakha jay (supervisor loop).
# Server ba tunnel morle abar auto-start hobe. Link ta LINK.txt te thakbe.
# Kintu phone off / app kill hole bondho hoye jabe — permanent 24/7 er jonno
# VPS/hosting e deploy koro (DEPLOY-24x7.md dekho).
cd "$(dirname "$0")"
export ADMIN_PASSWORD="${ADMIN_PASSWORD:-NB24}"
export PORT=20001
export HOST=127.0.0.1
export NOBITA_AUTOSTART="${NOBITA_AUTOSTART:-0}"

while true; do
  echo "[supervisor] webapp start hocche..."
  python3 webapp.py >> webapp.log 2>&1 &
  WPID=$!
  sleep 6
  echo "[supervisor] cloudflare tunnel start hocche..."
  cloudflared tunnel --url http://127.0.0.1:20001 --no-autoupdate > tunnel.log 2>&1 &
  CPID=$!
  sleep 12
  grep -oE 'https://[a-z0-9.-]+trycloudflare\.com' tunnel.log | head -1 > LINK.txt
  echo "[supervisor] LIVE LINK: $(cat LINK.txt 2>/dev/null)"
  wait $WPID $CPID
  echo "[supervisor] kichu bondho hoise, 3s por abar start..."
  sleep 3
done
