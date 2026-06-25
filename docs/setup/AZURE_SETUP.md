# Azure Setup Guide

> **When to use:** Phase 7 — Azure Cloud Deployment  
> Complete this guide before starting Phase 7 labs.

---

## Prerequisites

- Phase 1–6 completed
- Azure account (free tier or student account acceptable for learning)
- Tools installed per [LOCAL_SETUP.md](LOCAL_SETUP.md): `az` CLI, Terraform, kubectl

---

## Steps (Phase 7)

1. Create an Azure account at https://azure.microsoft.com/free/
2. Install Azure CLI: `brew install azure-cli` (macOS) or see Microsoft docs
3. Login: `az login`
4. Create a subscription (or use existing)
5. Set default subscription: `az account set --subscription "<subscription-id>"`
6. Create a resource group for learning: `az group create --name devops-mastery-rg --location eastus`

Detailed lab instructions will be added in Phase 7. This is a placeholder to satisfy repository structure.

---

## Cost Management

- Set a budget alert in Azure Cost Management
- Tag all resources: `project=devops-mastery`, `environment=dev`
- Tear down resources after each lab session
