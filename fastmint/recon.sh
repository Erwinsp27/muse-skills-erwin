#!/usr/bin/env bash
# fast FCFS recon: ./recon.sh <url> [--contract 0x..] [--wallet 0x..]
export PATH="$HOME/workspace/custom-connectors/custom.binance-agentic-wallet/node_modules/.bin:$PATH"
cd "$(dirname "$0")" && exec node recon.js "$@"
