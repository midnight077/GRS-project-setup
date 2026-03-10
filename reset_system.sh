#!/bin/bash
set -e

echo "Resetting Kubernetes..."

sudo kubeadm reset -f || true

echo "Removing Kubernetes packages..."

sudo apt-get purge -y kubeadm kubectl kubelet kubernetes-cni || true

echo "Removing container runtimes..."

sudo apt-get purge -y docker.io docker-ce docker-ce-cli containerd containerd.io || true

sudo rm -rf /etc/containerd
sudo rm -rf /etc/kubernetes
sudo rm -rf ~/.kube

echo "Cleaning packages..."

sudo apt-get autoremove -y
sudo apt-get autoclean

echo "Reset complete"