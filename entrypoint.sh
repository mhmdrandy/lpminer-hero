#!/usr/bin/env bash
# ENV-driven lpminer launcher. Salad set: WALLET (wajib), optional POOL/DIFF/WORKER/ALGO.
# HeroMiners default. Worker = $(hostname) kalau gak di-set → mappable via CSV instance_id.
set -u

POOL="${POOL:-stratum+tcp://pearl.herominers.com:1200}"
ALGO="${ALGO:-pearl}"
DIFF="${DIFF:-2000000}"          # 2M default untuk 5080
WORKER="${WORKER:-$(hostname)}"
: "${WALLET:?WALLET env required}"

echo "[entrypoint] pool=$POOL algo=$ALGO diff=$DIFF worker=$WORKER"
cd /opt || exit 1
while true; do
  ./lpminer --algo "$ALGO" --pool "$POOL" --wallet "${WALLET}=${DIFF}.${WORKER}"
  echo "[entrypoint] lpminer exited, restart in 5s"
  sleep 5
done
