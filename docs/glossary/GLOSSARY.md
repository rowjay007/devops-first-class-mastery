# Glossary

Beginner-friendly definitions of every tool and concept encountered in this curriculum.
Updated as new phases introduce new terms.

---

## A

**ArgoCD** — A GitOps continuous delivery tool for Kubernetes. It watches a Git repository and automatically syncs the cluster state to match what's declared in Git.

**ADR (Architecture Decision Record)** — A short document capturing an important architectural decision, the context, and the consequences. Stored in `docs/adr/`.

---

## C

**CI/CD (Continuous Integration / Continuous Delivery)** — Automating the process of building, testing, and deploying code every time changes are committed.

**Container** — A lightweight, isolated runtime environment that packages an application and its dependencies. Runs consistently anywhere Docker is installed.

**Conventional Commits** — A commit message format: `type(scope): description`. Example: `feat(docker): add multi-stage build`.

---

## D

**DevOps** — A set of practices combining software development (Dev) and IT operations (Ops) to shorten the development lifecycle and deliver reliable software continuously.

**Docker** — A platform for building, shipping, and running containers.

**Dockerfile** — A text file with instructions for building a Docker image.

**DNS (Domain Name System)** — Translates human-readable domain names (like `google.com`) into IP addresses computers use to connect.

---

## G

**Git** — A distributed version control system that tracks changes to files over time.

**GitOps** — An operational model where the desired state of infrastructure is declared in Git, and automated tools reconcile the live environment to match.

---

## H

**Helm** — A package manager for Kubernetes. Charts are reusable templates for deploying applications.

**hadolint** — A linter for Dockerfiles that checks for best practices and common mistakes.

---

## I

**Infrastructure as Code (IaC)** — Managing infrastructure through machine-readable configuration files (like Terraform) instead of manual console clicks.

**Ingress** — A Kubernetes resource that manages external access to services in a cluster, typically HTTP/HTTPS routing.

---

## K

**kubectl** — The command-line tool for interacting with Kubernetes clusters.

**Kubernetes (K8s)** — An open-source container orchestration platform that automates deploying, scaling, and managing containerized applications.

---

## O

**OrbStack** — A fast, lightweight alternative to Docker Desktop for macOS. Includes integrated Kubernetes support.

---

## P

**Pod** — The smallest deployable unit in Kubernetes. One or more containers that share storage and network.

**Prometheus** — An open-source monitoring and alerting toolkit. Collects metrics as time-series data.

**pre-commit** — A framework for managing Git pre-commit hooks that run checks before each commit.

---

## R

**RBAC (Role-Based Access Control)** — A security model that restricts system access based on roles assigned to users or service accounts.

---

## T

**Terraform** — An Infrastructure as Code tool by HashiCorp. Provisions and manages cloud resources using declarative configuration files.

**Terragrunt** — A thin wrapper around Terraform that provides extra tools for keeping configurations DRY across multiple environments.

**Trivy** — A comprehensive security scanner for containers, filesystems, and IaC. Detects vulnerabilities and misconfigurations.

---

## V

**Vault (HashiCorp Vault)** — A secrets management tool. Stores and tightly controls access to tokens, passwords, certificates, and encryption keys.
