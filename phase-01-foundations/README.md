# Phase 1 — Foundations & Local Environment Setup

**Goal:** Build the bedrock. A DevOps engineer who cannot navigate Linux, understand networking, or work confidently with Git and containers is not ready for anything that follows.

---

## Prerequisites

- A computer running macOS, Linux, or Windows WSL2
- Willingness to use the terminal
- No prior DevOps experience required

---

## Topics Covered

1. Linux fundamentals and shell scripting
2. Networking (DNS, TCP/IP, HTTP/S, ports, load balancing)
3. Git workflows, Conventional Commits, branch protection
4. pre-commit hooks and `/git-guardrails-claude-code`
5. Docker internals, multi-stage Dockerfiles, Docker Compose
6. Image scanning with Trivy, Dockerfile linting with hadolint
7. Local environment standardization

---

## Labs

| # | Lab | Status |
|---|-----|--------|
| 1.1 | [Navigate the Terminal Like a DevOps Engineer](labs/01-navigate-the-terminal.md) | In Progress |
| 1.2 | Shell Scripting Fundamentals | Not Started |
| 1.3 | Networking Essentials for DevOps | Not Started |
| 1.4 | Git Workflows & Conventional Commits | Not Started |
| 1.5 | pre-commit Hooks & Git Guardrails | Not Started |
| 1.6 | Docker Fundamentals | Not Started |
| 1.7 | Multi-Stage Dockerfiles | Not Started |
| 1.8 | Docker Compose & Local Services | Not Started |
| 1.9 | Container Security Scanning | Not Started |

---

## Agent Skills for This Phase

| Skill | When |
|-------|------|
| `/grill-with-docs` | Before every lab |
| `/diagnosing-bugs` | Any broken environment |
| `/git-guardrails-claude-code` | Install permanently in Lab 1.5 |

---

## Deliverables

- [ ] Working local Docker environment
- [ ] Properly structured Git repository with pre-commit hooks
- [ ] Multi-stage Dockerfile for a sample application
- [ ] Passing Trivy scan on sample image
- [ ] `CONTEXT.md` initialized with Phase 1 vocabulary

---

## Assessment

Complete the practical tasks in [assessment/](assessment/) and self-score against the rubric before advancing to Phase 2.

---

## Per-Phase Gates

See [ROADMAP.md](../ROADMAP.md) for the full gate checklist. All 10 gates must pass before Phase 2.
