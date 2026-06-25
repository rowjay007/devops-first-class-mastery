# AWS Setup Guide

> **When to use:** Phase 9 — AWS Cloud Deployment  
> Complete this guide before starting Phase 9 labs.

---

## Prerequisites

- Phase 8 completed (GCP deployment experience)
- AWS account (free tier available for 12 months)
- Tools installed per [LOCAL_SETUP.md](LOCAL_SETUP.md): `aws` CLI, Terraform, kubectl

---

## Steps (Phase 9)

1. Create an AWS account at https://aws.amazon.com/free/
2. Install AWS CLI: `brew install awscli` (macOS)
3. Configure credentials: `aws configure`
   - Access Key ID and Secret Access Key from IAM console
   - Default region: `us-east-1` (or your preferred region)
4. Create an IAM user with programmatic access (never use root account for CLI)
5. Verify: `aws sts get-caller-identity`

Detailed lab instructions will be added in Phase 9.

---

## Cost Management

- Set an AWS Budget alert
- Tag all resources: `Project=devops-mastery`, `Environment=dev`
- Tear down resources after each lab session
