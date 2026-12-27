#!/usr/bin/env bash
set -euo pipefail
sudo apt update
sudo apt install -y build-essential git git-lfs python3 python3-venv python3-pip iverilog graphviz unzip wget
mkdir -p "$HOME/iftracker-repro" "$HOME/iftracker-repro/bin"
cd "$HOME/iftracker-repro"
wget -O if_tracker.zip https://cadforassurance.org/wp-content/uploads/if_tracker.zip
unzip -o if_tracker.zip
chmod +x if_tracker
mv -f if_tracker bin/if_tracker
bin/if_tracker --help
