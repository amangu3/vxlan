#!/bin/bash
# Auto-generated: copy configs FROM running containers TO local config/ folder
# Run AFTER: containerlab deploy -t vxlan_nobinds.yaml
# Run BEFORE: containerlab destroy -t vxlan_nobinds.yaml

set -e

# ── leaf01  (container: clab-vxlan-leaf01) ──
docker cp clab-vxlan-leaf01:/etc/network/interfaces config/leaf01/interfaces
docker cp clab-vxlan-leaf01:/etc/frr/daemons        config/leaf01/daemons
docker cp clab-vxlan-leaf01:/etc/frr/frr.conf       config/leaf01/frr.conf

# ── leaf02  (container: clab-vxlan-leaf02) ──
docker cp clab-vxlan-leaf02:/etc/network/interfaces config/leaf02/interfaces
docker cp clab-vxlan-leaf02:/etc/frr/daemons        config/leaf02/daemons
docker cp clab-vxlan-leaf02:/etc/frr/frr.conf       config/leaf02/frr.conf

# ── spine01  (container: clab-vxlan-spine01) ──
docker cp clab-vxlan-spine01:/etc/network/interfaces config/spine01/interfaces
docker cp clab-vxlan-spine01:/etc/frr/daemons        config/spine01/daemons
docker cp clab-vxlan-spine01:/etc/frr/frr.conf       config/spine01/frr.conf

# ── server01  (container: clab-vxlan-server01) ──
docker cp clab-vxlan-server01:/etc/network/interfaces config/server01/interfaces
docker cp clab-vxlan-server01:/etc/frr/daemons        config/server01/daemons
docker cp clab-vxlan-server01:/etc/frr/frr.conf       config/server01/frr.conf

# ── server02  (container: clab-vxlan-server02) ──
docker cp clab-vxlan-server02:/etc/network/interfaces config/server02/interfaces
docker cp clab-vxlan-server02:/etc/frr/daemons        config/server02/daemons
docker cp clab-vxlan-server02:/etc/frr/frr.conf       config/server02/frr.conf

echo "✅ Configs copied from containers for: leaf01, leaf02, spine01, server01, server02"
echo "Now run: containerlab destroy -t vxlan_nobinds.yaml && containerlab deploy -t vxlan.yaml"
