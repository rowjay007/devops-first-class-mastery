# DESIGN.md — Infrastructure & Architecture Design

> Architectural decisions and infrastructure design rationale for each phase.
> Updated as designs evolve. Formal decisions are recorded in `docs/adr/`.

---

## Design Principles

1. **Infrastructure as Code** — no manual console changes in shared environments
2. **GitOps** — cluster state driven by Git, never by imperative commands
3. **Least privilege** — RBAC, network policies, and IAM scoped to minimum required access
4. **Observable by default** — metrics, logs, and traces on every service
5. **Secure by default** — secrets never in Git, non-root containers, image scanning in CI
6. **Multi-cloud competence** — same application pattern on Azure, GCP, and AWS

---

## Phase 1 — Foundations (Current)

No infrastructure architecture yet. Phase 1 establishes:

- Standardized local development environment
- Git workflow with branch protection and pre-commit hooks
- Docker multi-stage build patterns
- Container image scanning pipeline (local)

---

## Phase 2 — Local Kubernetes (Planned)

```
┌─────────────────────────────────────────┐
│  Developer Machine (OrbStack / kind)    │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐ │
│  │ Frontend│  │ Backend │  │  Redis  │ │
│  │  (Pod)  │  │  (Pod)  │  │  (Pod)  │ │
│  └────┬────┘  └────┬────┘  └────┬────┘ │
│       └────────────┼────────────┘      │
│              Ingress Controller         │
└─────────────────────────────────────────┘
```

---

## Cloud Architecture (Phases 7–9 — Planned)

Same application deployed on each cloud with equivalent components:

| Component | Azure | GCP | AWS |
|-----------|-------|-----|-----|
| Kubernetes | AKS | GKE | EKS |
| Registry | ACR | Artifact Registry | ECR |
| Secrets | Key Vault | Secret Manager | Secrets Manager |
| Monitoring | Azure Monitor | Cloud Monitoring | CloudWatch |
| Networking | VNet + NSG | VPC + Cloud NAT | VPC + Security Groups |

---

## Observability Stack (Phase 5 — Planned)

```
App → Prometheus (metrics) → Grafana (dashboards)
    → Loki (logs)          → Alertmanager → Slack
    → Tempo (traces)
```

---

## Decision Log

| Date | Decision | ADR | Phase |
|------|----------|-----|-------|
| 2026-06-25 | OrbStack for macOS local K8s, kind for Linux | [001](docs/adr/001-local-kubernetes-choice.md) | 2 |
