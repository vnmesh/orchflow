# Description
OrchFlow is a KCL-based kernel orchestration component library.

# Features
1. Flexible orchestration: Build kernel functionality like stacking building blocks
2. Hot update: Replace components without affecting the overall operation
3. Canary update: Load different versions of components simultaneously and direct different traffic to different components for canary deployment
4. Isolation: Create multiple namespaces and workgroups to work together
5. Stability: Services built with stable foundational components naturally have good stability

# Usage Example
```
# Compile KLC
sudo ./build_klc.sh

# Load KLC into the kernel
sudo ./install_klc.sh

# Load the cnip and ipacl examples
sudo klctool load orch orch/cnip.orch
sudo klctool load orch orch/ipacl.orch

# Display the current component composition
sudo klctool tree gw -s

# IPACL can be paused
sudo klctool disable group ipacl

# Re-enable IPACL
sudo klctool enable group ipacl

# Unload the ipacl functionality
sudo klctool unload group ipacl

# Unload the cnip functionality
sudo klctool unload group cnip
```
# Description
| Name | Description |
| --- | --- |
| orch/ipacl.orch | IPACL functionality |
| orch/cnip.orch | Only allow domestic IPs to access the local machine |
| orch/doorbell.orch | Doorbell system. Access to the local machine is only allowed after ringing the doorbell |
| orch/proc.orch | Only allow processes with specified names to access the network |

