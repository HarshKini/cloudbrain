# 🚀 CloudBrain - Kubernetes Monitoring with Prometheus & Grafana

This project demonstrates how to set up **Prometheus** and **Grafana** for monitoring a Kubernetes (K3s) cluster on AWS EC2 using Terraform & SSM.  
It shows real-time cluster metrics, node health, pod status, and visual dashboards for DevOps observability.  

---

## 📌 Features
- ✅ Kubernetes (K3s) cluster deployed on AWS EC2  
- ✅ Infrastructure automated with **Terraform**  
- ✅ Metrics collected via **Prometheus**  
- ✅ Dashboards built with **Grafana**  
- ✅ Secure port-forwarding with **AWS SSM Session Manager**  
- ✅ Visual monitoring for CPU, memory, network, and pods  

---

## 🏗️ Architecture
```plaintext
Terraform → AWS EC2 → K3s Cluster → Prometheus → Grafana → Dashboards
