#!/bin/bash

set -e

echo "Updating system"

sudo apt update
sudo apt upgrade -y

echo "Installing required packages"

sudo apt install -y \
apt-transport-https \
ca-certificates \
curl \
gnupg \
lsb-release

echo "Installing Docker"

sudo apt install -y docker.io

sudo systemctl enable docker
sudo systemctl start docker

echo "Disabling swap"

sudo swapoff -a
sudo sed -i '/ swap / s/^/#/' /etc/fstab

echo "Adding Kubernetes repository"

sudo mkdir -p /etc/apt/keyrings

curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.31/deb/Release.key \
| sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg

echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.31/deb/ /" \
| sudo tee /etc/apt/sources.list.d/kubernetes.list

sudo apt update

echo "Installing Kubernetes tools"

sudo apt install -y kubelet kubeadm kubectl

sudo apt-mark hold kubelet kubeadm kubectl

echo "Installation complete"