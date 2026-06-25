# DevOps First Class Mastery

A production-grade, open-source learning curriculum that takes you from **zero DevOps experience** to **enterprise-ready platform engineer** — with hands-on labs, real tools, and certification preparation.

No prior DevOps experience required. Basic comfort with a terminal is enough to begin.

---

## How to Start (Complete Beginner Path)

### 1. Clone this repository

```bash
git clone https://github.com/YOUR_USERNAME/devops-first-class-mastery.git
cd devops-first-class-mastery
```

### 2. Install agent skills

This curriculum uses two professional agent skill systems. Install both before your first session:

```bash
# Codebase auditor & plan writer — produces specs in plans/, never implements
npx skills add shadcn/improve

# Engineering discipline & grilling system
npx skills@latest add mattpocock/skills
```

After installing mattpocock/skills, run this **once** in Cursor:

```
/setup-matt-pocock-skills
```

This configures the issue tracker, triage labels, and documentation layout for this repository.

### 3. Open your roadmap

Read **[ROADMAP.md](ROADMAP.md)** — it tells you exactly where you are, what's next, and how to track progress.

### 4. Set up your local environment

Follow **[docs/setup/LOCAL_SETUP.md](docs/setup/LOCAL_SETUP.md)** for your operating system (macOS, Linux, or Windows WSL2).

### 5. Start Phase 1

Open **[phase-01-foundations/README.md](phase-01-foundations/README.md)** and begin Lab 1.1.

Before every lab, run `/grill-with-docs` to align understanding and update `CONTEXT.md`.

---

## What You'll Learn

| Phase | Topic |
|-------|-------|
| 1 | Linux, networking, Git, Docker, local environment |
| 2 | Kubernetes locally (OrbStack / kind) |
| 3 | Terraform, Terragrunt, Infrastructure as Code |
| 4 | GitHub Actions, ArgoCD, GitOps |
| 5 | Prometheus, Grafana, Loki, alerting, SLOs |
| 6 | Vault, Pod Security, OPA, supply chain security |
| 7 | Azure (AKS, ACR, Key Vault, Azure Monitor) |
| 8 | GCP (GKE, Artifact Registry, Secret Manager) |
| 9 | AWS (EKS, ECR, Secrets Manager, CloudWatch) |
| 10 | Capstone project + CKA certification prep |

---

## Repository Structure

```
devops-first-class-mastery/
├── ROADMAP.md          ← Start here for progress tracking
├── README.md           ← You are here
├── CONTEXT.md          ← Shared vocabulary (built by /grill-with-docs)
├── DESIGN.md           ← Architecture decisions
├── CLAUDE.md           ← AI agent instructions
├── plans/              ← Audit plans from /improve
├── docs/
│   ├── setup/          ← Local + cloud account setup guides
│   ├── glossary/       ← Beginner-friendly definitions
│   └── adr/            ← Architecture Decision Records
├── phase-01-foundations/
├── phase-02-kubernetes-local/
├── ... (phases 3–10)
└── templates/          ← Reusable Dockerfile, Helm, Terraform, CI templates
```

Every phase folder contains:

- `README.md` — goals, prerequisites, instructions
- `labs/` — hands-on exercises
- `notes/` — your learning notes
- `assessment/` — practical tasks and rubric

---

## Agent Skills

### shadcn/improve — Codebase Auditor & Plan Writer

| Command | When to Run |
|---------|-------------|
| `/improve` | Full audit at the start of each new phase |
| `/improve quick` | Fast hotspot check mid-phase |
| `/improve security` | After every security or hardening lab |
| `/improve branch` | Before every pull request or phase completion |
| `/improve reconcile` | At the start of every new session |
| `/improve next` | When deciding what to tackle next within a phase |
| `/improve execute <plan>` | Dispatch a cheaper model to implement a plan |
| `/improve --issues` | Publish outstanding plans as GitHub issues |

### mattpocock/skills — Engineering Discipline

| Command | When to Run |
|---------|-------------|
| `/grill-with-docs` | Before every lab — aligns understanding, updates CONTEXT.md |
| `/tdd` | Red-green-refactor for scripting and automation |
| `/diagnosing-bugs` | Structured diagnosis for broken pipelines or clusters |
| `/improve-codebase-architecture` | At least once per phase |
| `/to-prd` | Before significant labs — turn discussion into a spec |
| `/to-issues` | Break specs into executable issues |
| `/grill-me` | Planning and design decisions outside of code |
| `/handoff` | End of long sessions — compact state for next session |
| `/teach` | Multi-session teaching loop for complex concepts |
| `/triage` | Move GitHub issues through triage |
| `/git-guardrails-claude-code` | Install in Phase 1 — blocks dangerous git operations |

---

## Behavioral Standards

- **Security → Correctness → Reliability → Maintainability → Simplicity → Performance**
- Conventional Commits for all commits (learner's name only — no AI co-authorship)
- Production-grade configs only — no toy examples or shortcuts
- Run `/improve reconcile` at the start of every session
- Run `/grill-with-docs` before every lab

---

## Certifications Prepared For

- CKA / CKS (Kubernetes)
- AZ-400 (Azure DevOps)
- GCP Professional Cloud DevOps Engineer
- AWS DevOps Engineer Professional

---

## Contributing

This is a learning repository. Fork it, work through the phases, and adapt it to your pace. Issues and improvements welcome.

---

## License

MIT
# devops-first-class-mastery
