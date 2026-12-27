# If-Tracker VM reproduction starter kit

Recommended VM: Ubuntu 22.04 LTS x86-64, 4 vCPU, 8 GB RAM, 40 GB disk.

1. Run `bash VM_SETUP_UBUNTU22.sh` inside the VM.
2. Run `bash run_minimal.sh`.
3. Save `out/iftracker.log` and send it back for the next step.

The minimal RTL is a small static-information-flow test modeled after the paper's AXI4-Lite eavesdropping case. It is not the authors' original AXI4-Lite benchmark.
