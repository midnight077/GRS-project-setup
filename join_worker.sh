#!/bin/bash

set -e

echo "Joining worker node to Kubernetes cluster..."

sudo kubeadm join 192.168.52.106:6443 \
--token vmurpu.nt1fp7upu0o26u41 \
--discovery-token-ca-cert-hash sha256:4aee674bcd6b228d243db7d7151b5eb226dd061a3357e239136f634e1fcdffb3

echo "Worker node successfully joined the cluster."