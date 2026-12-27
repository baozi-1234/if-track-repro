#!/usr/bin/env bash
set -euo pipefail
ROOT=$(cd "$(dirname "$0")" && pwd)
BIN=${IFTRACKER_BIN:-$HOME/iftracker-repro/bin/if_tracker}
mkdir -p "$ROOT/out"
iverilog -g2012 -s soc -o "$ROOT/out/soc.vvp" "$ROOT/rtl/minimal_eavesdrop.v"
"$BIN" \
  --toplevel soc \
  --use-arbitrary-signals \
  --taint-source soc.cpu_wdata \
  --taint-target soc.ram_out \
  --dump-path \
  --dump-constraint \
  --dump-line-numbers \
  --summary \
  "$ROOT/rtl/minimal_eavesdrop.v" \
  > "$ROOT/out/iftracker.log" 2>&1
cat "$ROOT/out/iftracker.log"
