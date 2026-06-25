# ADR 001: Local Kubernetes Runtime Choice

## Status

Accepted

## Date

2026-06-25

## Context

Phase 2 requires a local Kubernetes cluster for hands-on labs. Learners use macOS (primary), Linux, or Windows WSL2. The choice must be:

- Fast to start and tear down
- Compatible with standard `kubectl` workflows
- Suitable for Helm, Ingress, and RBAC labs
- Free and open source

## Decision

| Platform | Runtime |
|----------|---------|
| macOS (M1/M2/M3) | **OrbStack** (primary) |
| Linux | **kind** (Kubernetes in Docker) |
| Windows WSL2 | **kind** |

**Fallback:** k3d (lightweight k3s in Docker) if kind has compatibility issues.

## Rationale

- **OrbStack** on macOS: Native Apple Silicon support, integrated Docker and Kubernetes, significantly lower resource usage than Docker Desktop + kind, fast cluster creation.
- **kind** on Linux/WSL2: Industry-standard for local K8s development, used in CI pipelines worldwide, no proprietary dependencies.
- **k3d** as fallback: Lighter than kind for resource-constrained machines.

## Consequences

- Phase 2 labs will document OrbStack setup for macOS and kind setup for Linux/WSL2
- All kubectl/Helm commands remain identical across platforms
- `LOCAL_SETUP.md` must include platform-specific installation steps

## Alternatives Considered

| Alternative | Rejected Because |
|-------------|------------------|
| Docker Desktop + kind | Heavy resource usage on macOS; Docker Desktop licensing concerns |
| minikube | Slower startup; less commonly used in enterprise CI |
| k3s alone | Different API defaults; less representative of cloud K8s |
| MicroK8s | Snap dependency on Linux; less portable |
