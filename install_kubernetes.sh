#!/bin/bash
set -e

echo "Installing prerequisites"

sudo apt install -y apt-transport-https ca-certificates curl gpg

echo "Adding Kubernetes repository"

sudo mkdir -p /etc/apt/keyrings

curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.31/deb/Release.key \
| sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg

echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] \
https://pkgs.k8s.io/core:/stable:/v1.31/deb/ /" \
| sudo tee /etc/apt/sources.list.d/kubernetes.list

sudo apt update

echo "Installing kubelet kubeadm kubectl"

sudo apt install -y kubelet kubeadm kubectl

sudo apt-mark hold kubelet kubeadm kubectl

echo "Disabling swap"

sudo swapoff -a
sudo sed -i '/ swap / s/^/#/' /etc/fstab

echo "Kubernetes tools installed"