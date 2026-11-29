# atu-infrastructure

Infrastructure for ATU Nieruchomości

## Terraform

- [atu-vps](./terraform/atu-vps)
  - OVH VPS infrastructure with Ubuntu 24.04
  - TLS keys for SSH access
  - [cloudnative-pg-backup](./terraform/atu-vps/cloudnative-pg-backup) - AWS S3 bucket for PostgreSQL backups
  - [velero-backup](./terraform/atu-vps/velero-backup) - AWS S3 bucket for Velero backups
  - [ses-service-user](./terraform/atu-vps/ses-service-user) - AWS SES service user for email

## Ansible

- [atu-vps](./ansible/atu-vps)
  - System configuration and hardening
  - Firewall setup
  - inotify and journalctl configuration
  - System updates and reboots

## Kubernetes

- [atu-vps](./kubernetes/atu-vps)
  - [install](./kubernetes/atu-vps/install) - k0s cluster installation with Cilium CNI
  - [applications](./kubernetes/atu-vps/applications) - Kubernetes applications:
    - ArgoCD - `argocd` for GitOps continuous deployment
    - Cert Manager - `cert-manager` for automated TLS certificates
    - Sealed Secrets - `sealed-secrets` for encrypted secret management
    - Cilium - `cilium` eBPF-based CNI and network security
    - Envoy Gateway - `envoy-gateway` Gateway API ingress with per-IP rate limiting
    - OpenEBS - `openebs` cloud-native storage
    - CloudNative PG - `cloudnative-pg` PostgreSQL operator
    - Velero - `velero` for backup and disaster recovery
    - Velero UI - `velero-ui` web interface for backup management
    - Grafana - `grafana` for monitoring and observability
    - eKartoteka - `ekartoteka` production deployment
    - eKartoteka Staging - `ekartoteka-staging` staging environment
    - ATU Website - `atu-website` company website
    - Rybbit - `rybbit` real user analytics
