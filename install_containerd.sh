#!/bin/bash
set -e

echo "Updating system"

sudo apt update

echo "Installing containerd"

sudo apt install -y containerd

echo "Generating default config"

sudo mkdir -p /etc/containerd
containerd config default | sudo tee /etc/containerd/config.toml

echo "Restarting containerd"

sudo systemctl restart containerd
sudo systemctl enable containerd

echo "Containerd installed"