# Description
OrchFlow is a KCL-based kernel orchestration component library.

# Features
1. Flexible: Like stacking building blocks — components can be combined, disassembled, and modified at any time
2. Simple: No development required — just write configuration files, lowering the difficulty of building kernel functionality
3. Compatible: The component library is compatible with multiple kernel versions
4. Hot update: Replace components online without affecting the overall operation
5. Canary: Load different versions of components simultaneously and direct different traffic to different components for canary deployment
6. Stable: Services built with stable foundational components naturally have good stability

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
# Orchestration File
| Name | Description |
| --- | --- |
| orch/ipacl.orch | IPACL functionality |
| orch/cnip.orch | Only allow domestic IPs to access the local machine |
| orch/doorbell.orch | Doorbell system. Access to the local machine is only allowed after ringing the doorbell |
| orch/proc.orch | Only allow processes with specified names to access the network |

# Orchestration File Format Specification
```
# Global configuration
[.main]
# Load components into the default namespace; if it does not exist, create a new namespace
namespace= default

# Workgroup name; all component instances in this file are loaded under this workgroup
group = cnip

# Automatically enable all instances after loading is complete
enable = 1

# Register the XDP event generator to the eth0 interface; it will forward XDP events to the root component
#xdp_dev = eth0

# XDP registration mode
#xdp_mode = xdpgeneric

# Load component instances
[.member]
# Load the root instance and register it to netfilter local in; the component is root_nf_local_in.sgw
root = root_nf_local_in.sgw

# Load the droplog instance, used to print packet drop logs
droplog = leaf_log_ippkt.sgw

# Load the sip_traffic instance, which directs packets to the next stage based on the source IP
sip_traffic = traffic_sip_simple.sgw

# Load the extract_sip instance, which extracts the source IP from packets
extract_sip = pipe_extract_sip.data.sgw

# Load the cnip instance, which determines whether an IP is a Chinese IP
cnip = leaf_cnip_data.sgw

# Load the pass instance, which allows packets to pass through
pass = leaf_pass.sgw

# Connect the instances
[.connection]
# Associate droplog with slot 1 of root
droplog = root/1

# Associate sip_traffic with slot 0 of root
sip_traffic = root/0

# Associate pass with slot 0 of sip_traffic
pass = sip_traffic/0

# Associate extract_sip with slot 1 of sip_traffic
extract_sip = sip_traffic/1

# Associate cnip with slot 0 of extract_sip
cnip = extract_sip/0

# Configure the sip_traffic instance to direct different traffic to different slots
[sip_traffic]
cmd = add 192.168.0.0/16 0
cmd = add 172.16.0.0/12 0
cmd = add 10.0.0.0/8 0
cmd = add 127.0.0.0/8 0
cmd = default slot 1
```
