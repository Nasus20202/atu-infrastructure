# atu-infrastructure

Infrastructure for ATU Nieruchomości - A comprehensive infrastructure-as-code repository for managing VPS infrastructure, Kubernetes applications, and automation.

## 📁 Repository Structure

### Infrastructure Projects

- **[terraform/atu-vps](terraform/atu-vps)** - Terraform configuration for provisioning OVH VPS infrastructure, AWS S3 backup storage, and SES email service
- **[ansible/atu-vps](ansible/atu-vps)** - Ansible playbooks for VPS configuration, firewall setup, system updates, and maintenance
- **[kubernetes/atu-vps/install](kubernetes/atu-vps/install)** - k0s Kubernetes cluster installation and configuration with Cilium CNI and ArgoCD

### Application Projects

- **[kubernetes/atu-vps/applications/ekartoteka](kubernetes/atu-vps/applications/ekartoteka)** - Production deployment of eKartoteka application with PostgreSQL database
- **[kubernetes/atu-vps/applications/ekartoteka-staging](kubernetes/atu-vps/applications/ekartoteka-staging)** - Staging environment for eKartoteka application
- **[kubernetes/atu-vps/applications/atu-website](kubernetes/atu-vps/applications/atu-website)** - ATU Nieruchomości company website
- **[kubernetes/atu-vps/applications/rybbit](kubernetes/atu-vps/applications/rybbit)** - Rybbit application deployment with PostgreSQL database

### Infrastructure Services

- **[kubernetes/atu-vps/applications/argocd](kubernetes/atu-vps/applications/argocd)** - GitOps continuous deployment tool for managing Kubernetes applications
- **[kubernetes/atu-vps/applications/velero](kubernetes/atu-vps/applications/velero)** - Kubernetes backup and disaster recovery solution
- **[kubernetes/atu-vps/applications/velero-ui](kubernetes/atu-vps/applications/velero-ui)** - Web interface for Velero backup management
- **[kubernetes/atu-vps/applications/cert-manager](kubernetes/atu-vps/applications/cert-manager)** - Automated TLS certificate management
- **[kubernetes/atu-vps/applications/sealed-secrets](kubernetes/atu-vps/applications/sealed-secrets)** - Encrypted secret management for Kubernetes
- **[kubernetes/atu-vps/applications/cloudnative-pg](kubernetes/atu-vps/applications/cloudnative-pg)** - PostgreSQL operator for Kubernetes
- **[kubernetes/atu-vps/applications/cilium](kubernetes/atu-vps/applications/cilium)** - eBPF-based CNI and network security
- **[kubernetes/atu-vps/applications/openebs](kubernetes/atu-vps/applications/openebs)** - Cloud-native storage solution
- **[kubernetes/atu-vps/applications/grafana](kubernetes/atu-vps/applications/grafana)** - Monitoring and observability dashboards

### Configuration

- **[renovate.json](renovate.json)** - Automated dependency updates configuration
- **[.github/workflows](.github/workflows)** - CI/CD workflows for deployment validation

## 📖 Documentation

- **[Kubernetes Applications README](kubernetes/atu-vps/applications/README.md)** - Details about backups and disaster recovery
- **[Kubernetes Installation README](kubernetes/atu-vps/install/README.md)** - k0s cluster setup and configuration guide
