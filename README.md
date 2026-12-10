# AWS EKS 3-Tier CI/CD & Observability Pipeline

End-to-end automated CI/CD pipeline and monitoring stack for a containerized 3-tier PHP + MySQL application deployed on **Amazon EKS** using **Jenkins, Amazon ECR, Helm, Prometheus, and Grafana**.

## Architecture

<!-- Replace with your diagram in docs/ -->
![Architecture Diagram](docs/architecture.png)

**Pipeline Flow:**
`GitHub` → `Jenkins (Build & Push)` → `Amazon ECR` → `Helm Upgrade` → `Amazon EKS (PHP + MySQL with EBS gp3)` → `Prometheus & Grafana`

## Tech Stack
- **Cloud & Orchestration:** AWS (EKS, ECR, EBS `gp3`, LoadBalancer)
- **CI/CD & Packaging:** Jenkins (Declarative Pipeline), Docker, Helm
- **Observability:** `kube-prometheus-stack` (Prometheus, Grafana, auto-provisioned JSON dashboard)
- **Application Tier:** PHP 3-tier web app + persistent MySQL database

## Key Engineering Highlights
- **Stateful Persistence on Kubernetes:** Configured MySQL with EBS `gp3` PersistentVolumeClaims and validated zero data loss across pod restarts/deletions.
- **Infrastructure-Driven Observability:** Provisioned a custom Grafana dashboard declaratively via Kubernetes `ConfigMap` (`grafana_dashboard=1` sidecar discovery) rather than manual UI clicks.
- **Parameterized Deployments:** Packaged Kubernetes manifests into a reusable Helm chart (`helm/php-app`) with lint and template validation.

---

## Proof of Execution
<!-- Add screenshots to docs/images/ and uncomment -->
<!--
| Jenkins Pipeline | Grafana Dashboard |
| :---: | :---: |
| ![Jenkins](docs/images/jenkins-pipeline.png) | ![Grafana](docs/images/grafana-dashboard.png) |
-->

---

## Repository Structure
```text
.
├── app/                   # 3-tier PHP application source
├── docs/                  # Architecture diagrams & screenshots
├── helm/php-app/          # Helm chart (Deployments, Services, gp3 PVC)
├── monitoring/            # Custom Grafana dashboard JSON
├── Dockerfile             # Multi-layer container build for PHP app
├── Jenkinsfile            # Declarative CI/CD pipeline (ECR + EKS auth + Helm)
└── README.md
