# :zap: GitOps Template AI Skill

[![Kustomize](https://img.shields.io/badge/Kustomize-v1beta1-326CE5?logo=kubernetes&logoColor=white)](https://kustomize.io/)
[![ArgoCD](https://img.shields.io/badge/ArgoCD-Autopilot-EF7B4D?logo=argo&logoColor=white)](https://argoproj.github.io/cd/)
[![devops-ai-skill](https://img.shields.io/npm/v/devops-ai-skill?label=devops-ai-skill&color=CB3837&logo=npm)](https://github.com/qwedsazxc78/devops-ai-skill)
[![License](https://img.shields.io/github/license/qwedsazxc78/gitops-template-ai-skill)](LICENSE)
[![ENVIRONMENTS](https://img.shields.io/badge/ENVIRONMENTS-3-blue)](#目錄結構)
[![K8S RESOURCES](https://img.shields.io/badge/K8S_RESOURCES-5-326CE5)](#目錄結構)
[![OVERLAYS](https://img.shields.io/badge/OVERLAYS-3-green)](#目錄結構)
[![YAML FILES](https://img.shields.io/badge/YAML_FILES-20-yellow)](#目錄結構)

> 給初學者的 Kustomize + ArgoCD GitOps 實作範本 — 搭配 **Zeus AI Agent** 進行自動化驗證與程式碼審查。

:rocket: [快速開始](#使用步驟) · :file_folder: [目錄結構](#目錄結構) · :white_check_mark: [本地驗證](#本地驗證) · :hammer_and_wrench: [Zeus Agent](#使用-zeus-ai-agent) · :globe_with_meridians: [GitHub Repo](https://github.com/qwedsazxc78/devops-ai-skill)

[English](README.md) | 繁體中文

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

#### 全域安裝（推薦）

一次安裝，所有專案都能用：

```bash
git clone https://github.com/qwedsazxc78/devops-ai-skill.git
cd devops-ai-skill
bash scripts/install-global.sh          # 自動偵測已安裝的 CLI
```

自動偵測 Claude Code / Codex CLI / Gemini CLI / Antigravity，並安裝至各平台的全域設定路徑。

<details>
<summary><strong>Marketplace（僅限 Claude Code）</strong></summary>

```bash
/plugin marketplace add qwedsazxc78/devops-ai-skill
/plugin install devops@devops-ai-skill
```

</details>

<details>
<summary><strong>跨平台（npx skills）— 僅安裝 Skills</strong></summary>

```bash
# 自動偵測已安裝的 AI agents 並路由 skills
npx skills add qwedsazxc78/devops-ai-skill
```

> 僅安裝 9 個 Skills (SKILL.md)，不包含 agents 與 pipelines。完整體驗請使用上方的**全域安裝**方式。

</details>

> 完整安裝選項請參考 [devops-ai-skill repo](https://github.com/qwedsazxc78/devops-ai-skill)。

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
