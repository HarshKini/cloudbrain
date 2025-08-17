#!/usr/bin/env bash
set -euo pipefail

echo "[1/8] Update packages"
sudo dnf -y update

echo "[2/8] Install basic tools"
sudo dnf -y install curl tar gzip git

echo "[3/8] Install kubectl"
KUBECTL_VER=$(curl -L -s https://dl.k8s.io/release/stable.txt)
curl -L -o kubectl https://dl.k8s.io/release/${KUBECTL_VER}/bin/linux/amd64/kubectl
sudo install -m 0755 kubectl /usr/local/bin/kubectl
rm -f kubectl

echo "[4/8] Install Helm"
curl -L https://get.helm.sh/helm-v3.14.4-linux-amd64.tar.gz -o helm.tgz
tar xzf helm.tgz
sudo install -m 0755 linux-amd64/helm /usr/local/bin/helm
rm -rf linux-amd64 helm.tgz

echo "[5/8] Install K3s (single node)"
curl -sfL https://get.k3s.io | sh -
sudo systemctl enable k3s
sudo systemctl status k3s --no-pager || true

echo "[6/8] Make kubeconfig usable for ec2-user"
sudo mkdir -p /home/ec2-user/.kube
sudo cp /etc/rancher/k3s/k3s.yaml /home/ec2-user/.kube/config
sudo chown -R ec2-user:ec2-user /home/ec2-user/.kube

echo "[7/8] Wait for node to be Ready"
export KUBECONFIG=/etc/rancher/k3s/k3s.yaml
for i in {1..30}; do
  kubectl get nodes && kubectl get ns && break || sleep 5
done

echo "[8/8] Create namespaces"
kubectl create namespace monitoring --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace cloudbrain --dry-run=client -o yaml | kubectl apply -f -

echo "✅ K3s ready."
