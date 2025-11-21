# Renovate Version Promotion for Ekartoteka

## Overview

This document describes the custom Renovate configuration for promoting versions from ekartoteka-staging to ekartoteka production environments.

## How It Works

### Custom Managers

Two custom regex managers have been configured in `renovate.json`:

1. **ekartoteka-app**: Tracks the application version (`ghcr.io/nasus20202/atu-ekartoteka`)
2. **ekartoteka-postgres**: Tracks the PostgreSQL version (`ghcr.io/cloudnative-pg/postgresql`)

### Marker Comments

Special comment markers are used to identify which versions should be tracked:

```yaml
# renovate-promote: ekartoteka-app
- name: migrations
  image: ghcr.io/nasus20202/atu-ekartoteka:0.3.0
```

```yaml
# renovate-promote: ekartoteka-postgres
imageName: ghcr.io/cloudnative-pg/postgresql:18.1
```

### Behavior

#### Staging Environment

- **Path**: `kubernetes/atu-vps/applications/ekartoteka-staging/`
- **Auto-merge**: ✅ Enabled
- **Behavior**: Renovate automatically updates to the latest versions from Docker Hub and auto-merges the PRs

#### Production Environment

- **Path**: `kubernetes/atu-vps/applications/ekartoteka/`
- **Auto-merge**: ❌ Disabled
- **Labels**: `version-promotion`, `production`
- **Behavior**: Renovate creates PRs when new versions are available, but requires manual review and approval

## Files Tracked

### Application Deployments

- `kubernetes/atu-vps/applications/ekartoteka-staging/deployment.yaml`
- `kubernetes/atu-vps/applications/ekartoteka/deployment.yaml`

Both the init container (migrations) and main container images are tracked.

### PostgreSQL Clusters

- `kubernetes/atu-vps/applications/ekartoteka-staging/pg-cluster.yaml`
- `kubernetes/atu-vps/applications/ekartoteka/pg-cluster.yaml`

## Workflow

1. **New version released** → Renovate detects new version in Docker registry
2. **Staging update** → Renovate creates PR for staging environment
3. **Auto-merge** → PR is automatically merged (during automerge schedule: 0-7 AM)
4. **Staging deployment** → ArgoCD deploys to staging
5. **Production PR** → Renovate creates PR for production with same version
6. **Manual review** → Team reviews and approves the production PR
7. **Production deployment** → ArgoCD deploys to production after merge

## Configuration Details

### Custom Manager Regex Patterns

**Application:**

```regex
# renovate-promote: (?<depName>ekartoteka-app)\s+- name: \w+\s+image:\s*ghcr\.io/nasus20202/atu-ekartoteka:(?<currentValue>[\w.-]+)
```

**PostgreSQL:**

```regex
# renovate-promote: (?<depName>ekartoteka-postgres)\s+imageName:\s*ghcr\.io/cloudnative-pg/postgresql:(?<currentValue>[\w.-]+)
```

### Package Rules

```json
{
  "matchDepNames": ["ekartoteka-app", "ekartoteka-postgres"],
  "matchPaths": ["kubernetes/atu-vps/applications/ekartoteka-staging/*"],
  "automerge": true
}
```

```json
{
  "matchDepNames": ["ekartoteka-app", "ekartoteka-postgres"],
  "matchPaths": ["kubernetes/atu-vps/applications/ekartoteka/*"],
  "automerge": false,
  "labels": ["version-promotion", "production"]
}
```

## Benefits

1. **Automated staging updates**: Staging always runs the latest versions
2. **Controlled production releases**: Production updates require manual approval
3. **Version consistency**: Both app and database versions are tracked together
4. **Clear audit trail**: PRs provide clear history of version changes
5. **Reduced manual work**: No need to manually check for new versions

## Maintenance

To add more environments or applications:

1. Add the `# renovate-promote: <dep-name>` comment before the image/imageName line
2. Add corresponding custom manager in `renovate.json`
3. Add package rules to control automerge behavior
4. Ensure the regex pattern matches your file structure
