# :zap: GitOps Template AI Skill

[![Kustomize](https://img.shields.io/badge/Kustomize-v1beta1-326CE5?logo=kubernetes&logoColor=white)](https://kustomize.io/)
[![ArgoCD](https://img.shields.io/badge/ArgoCD-Autopilot-EF7B4D?logo=argo&logoColor=white)](https://argoproj.github.io/cd/)
[![devops-ai-skill](https://img.shields.io/npm/v/devops-ai-skill?label=devops-ai-skill&color=CB3837&logo=npm)](https://github.com/qwedsazxc78/devops-ai-skill)
[![License](https://img.shields.io/github/license/qwedsazxc78/gitops-template-ai-skill)](LICENSE)
[![ENVIRONMENTS](https://img.shields.io/badge/ENVIRONMENTS-3-blue)](#directory-structure)
[![K8S RESOURCES](https://img.shields.io/badge/K8S_RESOURCES-5-326CE5)](#directory-structure)
[![OVERLAYS](https://img.shields.io/badge/OVERLAYS-3-green)](#directory-structure)
[![YAML FILES](https://img.shields.io/badge/YAML_FILES-20-yellow)](#directory-structure)

> A Kustomize + ArgoCD GitOps practice template for beginners — with **Zeus AI Agent** integration for automated validation and code review.

:rocket: [Quick Start](#quick-start) · :file_folder: [Directory Structure](#directory-structure) · :white_check_mark: [Validation](#local-validation) · :hammer_and_wrench: [Zeus Agent](#using-zeus-ai-agent) · :globe_with_meridians: [GitHub Repo](https://github.com/qwedsazxc78/devops-ai-skill)

English | [繁體中文](README.zh-TW.md)

## What is this?

This template provides a complete GitOps directory structure with three environments (dev / stg / prd), using Kustomize for environment-specific configuration and ArgoCD Application CRDs for deployment management. Ideal for engineers learning GitOps workflows or teams looking to bootstrap a standardized project structure.

## Directory Structure

```
.
├── base/                  # Shared K8s resources (all environments)
│   ├── kustomization.yaml
│   ├── app.deployment.yaml
│   ├── app.service.yaml
│   ├── app.ingress.yaml
│   ├── app.hpa.yaml
│   └── app.pdb.yaml
├── overlays/              # Per-environment Kustomize overlays
│   ├── dev/               # Development (fewer replicas, relaxed limits)
│   ├── stg/               # Staging (moderate specs)
│   └── prd/               # Production (HA, strict limits)
├── argocd/                # ArgoCD Application CRD definitions
│   ├── dev.yaml
│   ├── stg.yaml
│   └── prd.yaml
└── scripts/
    └── validate.sh        # Local validation script (kustomize build all envs)
```

## Local Validation

### Single Environment

```bash
kustomize build overlays/dev
kustomize build overlays/stg
kustomize build overlays/prd
```

### All Environments at Once

```bash
bash scripts/validate.sh
```

Example output:

```
=== Validating overlays/dev ===
PASS: overlays/dev

=== Validating overlays/stg ===
PASS: overlays/stg

=== Validating overlays/prd ===
PASS: overlays/prd

=== Results: 3 passed, 0 failed ===
```

## Using Zeus AI Agent

Zeus is an AI Agent designed for GitOps projects. It can automatically validate Kustomize structures, review ArgoCD configurations, and provide actionable improvement suggestions.

### Installation

#### Global Install (recommended)

Install once, available across ALL projects:

```bash
git clone https://github.com/qwedsazxc78/devops-ai-skill.git
cd devops-ai-skill
bash scripts/install-global.sh          # Auto-detect installed CLIs
```

Auto-detects Claude Code / Codex CLI / Gemini CLI / Antigravity and installs to their global config paths.

<details>
<summary><strong>Marketplace (Claude Code only)</strong></summary>

```bash
/plugin marketplace add qwedsazxc78/devops-ai-skill
/plugin install devops@devops-ai-skill
```

</details>

<details>
<summary><strong>Cross-Platform (npx skills) — Skills only</strong></summary>

```bash
# Auto-detects installed AI agents and routes skills accordingly
npx skills add qwedsazxc78/devops-ai-skill
```

> Installs only the 9 Skills (SKILL.md), not the full pack with agents & pipelines. For the full experience, use **Global Install** above.

</details>

> See the [devops-ai-skill repo](https://github.com/qwedsazxc78/devops-ai-skill) for all install options.

### Commands

Open this repo in Claude Code and use the following commands:

| Command | Purpose |
|---------|---------|
| `*full` | Full analysis: structure + validation + suggestions |
| `*review` | Code review: YAML quality & best practices |
| `*health` | Health check: quick scan for common issues |
| `*diagram` | Generate architecture diagram |
| `*status` | Show deployment status per environment |

### Quick Start

1. Install `devops-ai-skill`
2. Open this repo in Claude Code
3. Run `*full` to start a complete analysis
