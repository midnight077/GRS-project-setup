#!/bin/bash
set -e

echo "Loading kernel modules"

sudo modprobe overlay
sudo modprobe br_netfilter

echo "Setting sysctl parameters"

sudo tee /etc/sysctl.d/k8s.conf <<EOF
net.bridge.bridge-nf-call-iptables  = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip_forward                 = 1
EOF

sudo sysctl --system

echo "Kernel networking configured"