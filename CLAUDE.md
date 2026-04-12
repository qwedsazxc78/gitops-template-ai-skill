# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

A Kustomize + ArgoCD GitOps template with three environments (dev/stg/prd). Uses Kustomize overlays for environment-specific configuration and ArgoCD Application CRDs for automated deployment.

## Validation Commands

```bash
# Validate a single environment
kustomize build overlays/dev
kustomize build overlays/stg
kustomize build overlays/prd

# Validate all environments at once
bash scripts/validate.sh

# YAML linting
yamllint -c .yamllint.yml .

# YAML formatting
yamlfmt -conf .yamlfmt .
```

## Architecture

### Layering Model

```
base/ (shared K8s manifests) → overlays/{dev,stg,prd}/ (patches + env vars) → argocd/*.yaml (deployment CRDs)
```

- **base/**: Canonical Kubernetes resources (Deployment, Service, Ingress, HPA). All overlays inherit from here via `resources: [../../base]`. Note: `app.pdb.yaml` exists but is NOT referenced in `base/kustomization.yaml`.
- **overlays/**: Each environment has its own `kustomization.yaml` with image tag overrides, resource limit patches, and ConfigMapGenerator/SecretGenerator for env vars. Production (`prd`) additionally patches HPA for scaling (2-3 replicas).
- **argocd/**: One Application CRD per environment. All use automated sync with prune + selfHeal enabled, targeting `https://kubernetes.default.svc` (in-cluster). Repository URL is a placeholder (`your-org`) that must be updated.

### Environment Progression

| Aspect | dev | stg | prd |
|--------|-----|-----|-----|
| Image tag | `latest` | `stable` | `v1.0.0` |
| CPU request/limit | 100m/200m | 200m/400m | 250m/500m |
| Memory request/limit | 128Mi/256Mi | 256Mi/512Mi | 512Mi/1Gi |
| LOG_LEVEL | debug | info | warning |
| HPA replicas | base (1/1) | base (1/1) | 2-3 |

### Naming Convention

All resources use the pattern `gitops-template-ai-skill` for names, namespace, labels, and selectors. Environment-specific Ingress hosts follow `{env}-gitops-template.example.com`.

## Zeus AI Agent

This repo is designed to work with the Zeus GitOps AI Agent (`npx devops-ai-skill`). Key commands: `*full`, `*review`, `*health`, `*diagram`, `*status`.
