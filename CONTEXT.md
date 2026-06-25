# CONTEXT.md — Shared Language Document

> Built and maintained by `/grill-with-docs`. Every DevOps concept, tool name, environment name, and architectural term used in this repository must be defined here.

---

## How to Use This File

- Before starting any lab, run `/grill-with-docs` to align understanding and update this file
- When you encounter a new term, add it here before using it elsewhere
- When terminology changes, update here first, then propagate to labs and configs
- Agents and learners must speak the vocabulary defined in this document

---

## Environments

| Name | Description | Used In |
|------|-------------|---------|
| `local` | Developer's machine — macOS M1/M2/M3, Linux, or WSL2 | Phase 1–6 |
| `dev` | Development cloud environment | Phase 7–9 |
| `staging` | Pre-production cloud environment | Phase 7–9 |
| `production` | Production cloud environment | Phase 7–9 |

---

## Phase 1 Vocabulary

> Placeholders — fill in definitions as you learn each concept in `/grill-with-docs` sessions.

### Linux & Shell

| Term | Definition | First Encountered |
|------|------------|-------------------|
| `shell` | _[Define during Lab 1.1]_ | Lab 1.1 |
| `PATH` | _[Define during Lab 1.1]_ | Lab 1.1 |
| `stdin` / `stdout` / `stderr` | _[Define during Lab 1.1]_ | Lab 1.1 |
| `pipe` | _[Define during Lab 1.1]_ | Lab 1.1 |
| `redirect` | _[Define during Lab 1.1]_ | Lab 1.1 |
| `permission` (rwx) | _[Define during Lab 1.1]_ | Lab 1.1 |
| `environment variable` | _[Define during Lab 1.2]_ | Lab 1.2 |

### Networking

| Term | Definition | First Encountered |
|------|------------|-------------------|
| `DNS` | _[Define during Phase 1 networking labs]_ | — |
| `TCP/IP` | _[Define during Phase 1 networking labs]_ | — |
| `HTTP/HTTPS` | _[Define during Phase 1 networking labs]_ | — |
| `port` | _[Define during Phase 1 networking labs]_ | — |
| `load balancer` | _[Define during Phase 1 networking labs]_ | — |

### Git & Version Control

| Term | Definition | First Encountered |
|------|------------|-------------------|
| `repository` | _[Define during Git labs]_ | — |
| `branch` | _[Define during Git labs]_ | — |
| `commit` | _[Define during Git labs]_ | — |
| `Conventional Commits` | _[Define during Git labs]_ | — |
| `branch protection` | _[Define during Git labs]_ | — |
| `pre-commit hook` | _[Define during Git labs]_ | — |

### Containers & Docker

| Term | Definition | First Encountered |
|------|------------|-------------------|
| `container` | _[Define during Docker labs]_ | — |
| `image` | _[Define during Docker labs]_ | — |
| `Dockerfile` | _[Define during Docker labs]_ | — |
| `multi-stage build` | _[Define during Docker labs]_ | — |
| `Docker Compose` | _[Define during Docker labs]_ | — |
| `container registry` | _[Define during Docker labs]_ | — |

### Security Scanning

| Term | Definition | First Encountered |
|------|------------|-------------------|
| `Trivy` | _[Define during security scanning labs]_ | — |
| `hadolint` | _[Define during Dockerfile linting labs]_ | — |
| `vulnerability scan` | _[Define during security scanning labs]_ | — |

---

## Tool Registry

| Tool | Purpose | Install Guide |
|------|---------|---------------|
| Docker | Container runtime | [LOCAL_SETUP.md](docs/setup/LOCAL_SETUP.md) |
| Git | Version control | [LOCAL_SETUP.md](docs/setup/LOCAL_SETUP.md) |
| pre-commit | Git hook framework | [LOCAL_SETUP.md](docs/setup/LOCAL_SETUP.md) |
| Trivy | Container vulnerability scanner | [LOCAL_SETUP.md](docs/setup/LOCAL_SETUP.md) |
| hadolint | Dockerfile linter | [LOCAL_SETUP.md](docs/setup/LOCAL_SETUP.md) |

---

## Architectural Decisions

See `docs/adr/` for formal Architecture Decision Records. Summary of key decisions:

| Decision | ADR | Status |
|----------|-----|--------|
| Local Kubernetes: OrbStack (macOS) / kind (Linux) | [001](docs/adr/001-local-kubernetes-choice.md) | Accepted |
