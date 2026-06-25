# GCP Setup Guide

> **When to use:** Phase 8 — GCP Cloud Deployment  
> Complete this guide before starting Phase 8 labs.

---

## Prerequisites

- Phase 7 completed (Azure deployment experience)
- Google Cloud account with billing enabled (free credits available for new accounts)
- Tools installed per [LOCAL_SETUP.md](LOCAL_SETUP.md): `gcloud` CLI, Terraform, kubectl

---

## Steps (Phase 8)

1. Create a GCP account at https://cloud.google.com/free
2. Install gcloud CLI: `brew install google-cloud-sdk` (macOS)
3. Initialize: `gcloud init`
4. Create a project: `gcloud projects create devops-mastery-<unique-id>`
5. Enable billing on the project
6. Set default project: `gcloud config set project devops-mastery-<unique-id>`

Detailed lab instructions will be added in Phase 8.

---

## Cost Management

- Set a budget alert in Cloud Billing
- Label all resources: `project=devops-mastery`, `environment=dev`
- Tear down resources after each lab session
