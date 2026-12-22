#!/usr/bin/env bash
# Launcher: puts baw on PATH, then runs fire.js from its own dir.
export PATH="$HOME/workspace/custom-connectors/custom.binance-agentic-wallet/node_modules/.bin:$PATH"
cd "$(dirname "$0")" && exec node fire.js "$@"
