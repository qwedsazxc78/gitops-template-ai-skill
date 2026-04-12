# gitops-template-ai-skill

給初學者的 Kustomize + ArgoCD GitOps 實作範本，搭配 Zeus AI Agent 進行自動化驗證與程式碼審查。

## 這個 Repo 是什麼？

本範本提供一套完整的 GitOps 目錄結構，涵蓋三個環境（dev / stg / prd），使用 Kustomize 管理環境差異，並附有 ArgoCD Application CRD 設定。適合想學習 GitOps 工作流程的工程師，或想快速建立標準化專案結構的團隊。

## 目錄結構

```
.
├── base/                  # 共用 K8s 資源（所有環境共享）
│   ├── kustomization.yaml
│   ├── app.deployment.yaml
│   ├── app.service.yaml
│   ├── app.ingress.yaml
│   ├── app.hpa.yaml
│   └── app.pdb.yaml
├── overlays/              # 各環境的 Kustomize 覆蓋層
│   ├── dev/               # 開發環境設定（replica 少、資源限制寬鬆）
│   ├── stg/               # 測試環境設定（中等規格）
│   └── prd/               # 正式環境設定（高可用、嚴格限制）
├── argocd/                # ArgoCD Application CRD 定義
│   ├── dev.yaml
│   ├── stg.yaml
│   └── prd.yaml
└── scripts/
    └── validate.sh        # 本地驗證腳本（kustomize build 全環境）
```

## 本地驗證

### 單一環境驗證

```bash
kustomize build overlays/dev
kustomize build overlays/stg
kustomize build overlays/prd
```

### 全環境一鍵驗證

```bash
bash scripts/validate.sh
```

輸出範例：
```
=== Validating overlays/dev ===
PASS: overlays/dev

=== Validating overlays/stg ===
PASS: overlays/stg

=== Validating overlays/prd ===
PASS: overlays/prd

=== Results: 3 passed, 0 failed ===
```

## 使用 Zeus AI Agent

Zeus 是專為 GitOps 專案設計的 AI Agent，可自動驗證 Kustomize 結構、審查 ArgoCD 設定、並給出改善建議。

### 安裝方式

```bash
# 全域安裝（推薦）
npx devops-ai-skill

# 或使用 pnpm
pnpm dlx devops-ai-skill
```

### 啟動方式

在 Claude Code 中開啟本 Repo，輸入以下指令：

| 指令 | 用途 |
|------|------|
| `*full` | 完整分析：結構 + 驗證 + 建議 |
| `*review` | 程式碼審查：YAML 品質與最佳實踐 |
| `*health` | 健康檢查：快速掃描常見問題 |
| `*diagram` | 產生架構圖 |
| `*status` | 顯示各環境部署狀態 |

### 使用步驟

1. 安裝 `devops-ai-skill` 套件
2. 在 Claude Code 開啟本 Repo
3. 輸入 `*full` 開始完整分析

---

## English

A Kustomize + ArgoCD GitOps practice template for beginners, with Zeus AI Agent integration for automated validation and code review.

### What is this?

This template provides a complete GitOps directory structure with three environments (dev / stg / prd), using Kustomize for environment-specific configuration and ArgoCD Application CRDs for deployment management.

### Directory Structure

- `base/` — Shared K8s manifests (Deployment, Service, Ingress, HPA, PDB)
- `overlays/{dev,stg,prd}/` — Per-environment Kustomize patches
- `argocd/{dev,stg,prd}.yaml` — ArgoCD Application CRDs
- `scripts/validate.sh` — Local validation script

### Validate Locally

```bash
# Single environment
kustomize build overlays/dev

# All environments at once
bash scripts/validate.sh
```

### Use with Zeus Agent

1. Install the plugin: `npx devops-ai-skill`
2. Open this repo in Claude Code
3. Run `*full` for a complete analysis, or `*review` for a focused code review

Zeus will validate Kustomize overlays, check ArgoCD configurations, and provide actionable improvement suggestions.
