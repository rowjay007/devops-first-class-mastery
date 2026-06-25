# Local Environment Setup

Complete step-by-step setup for macOS (M1/M2/M3), Linux, and Windows WSL2.

> **Phase 1 note:** Lab 1.1 requires only a terminal. Install tools progressively as each lab needs them. Do not install everything on day one.

---

## Platform Detection

```bash
uname -s    # Darwin = macOS, Linux = Linux
uname -m    # arm64 = Apple Silicon, x86_64 = Intel/AMD
```

---

## macOS (M1/M2/M3) — Primary Platform

### 1. Homebrew (package manager)

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew --version
```

### 2. Shell

macOS defaults to zsh. Confirm:

```bash
echo $SHELL   # should show /bin/zsh
```

### 3. Git

```bash
brew install git
git --version
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### 4. Docker & Kubernetes (OrbStack — recommended)

```bash
brew install orbstack
```

OrbStack provides Docker and a local Kubernetes cluster. Verify after install:

```bash
docker --version
kubectl version --client
```

Enable Kubernetes in OrbStack settings if not auto-enabled.

### 5. Kubernetes Tools

```bash
brew install kubectl helm k9s kubectx
```

### 6. Infrastructure as Code (Phase 3)

```bash
brew install terraform terragrunt
```

### 7. Security Scanners (Phase 1, Lab 1.9)

```bash
brew install trivy hadolint
```

### 8. Cloud CLIs (Phase 7–9)

```bash
brew install azure-cli google-cloud-sdk awscli gh
```

### 9. pre-commit (Phase 1, Lab 1.5)

```bash
brew install pre-commit
```

### 10. HashiCorp Vault CLI (Phase 6)

```bash
brew install vault
```

---

## Linux (Ubuntu/Debian)

### 1. Base packages

```bash
sudo apt update && sudo apt install -y \
  git curl wget unzip jq build-essential
```

### 2. Docker

```bash
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER
# Log out and back in for group membership
docker --version
```

### 3. kind (local Kubernetes)

```bash
curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.24.0/kind-linux-amd64
chmod +x ./kind && sudo mv ./kind /usr/local/bin/kind
kind --version
```

### 4. kubectl & Helm

```bash
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl && sudo mv kubectl /usr/local/bin/
helm version  # install via https://helm.sh/docs/intro/install/
```

### 5. Terraform & Terragrunt

```bash
# Terraform: https://developer.hashicorp.com/terraform/install
# Terragrunt: https://terragrunt.gruntwork.io/docs/getting-started/install/
```

### 6. Security tools

```bash
# Trivy: https://aquasecurity.github.io/trivy/latest/getting-started/installation/
# hadolint: https://github.com/hadolint/hadolint#install
```

---

## Windows WSL2

### 1. Enable WSL2

```powershell
wsl --install
```

Restart, then open Ubuntu from the Start menu.

### 2. Follow Linux instructions above inside WSL2

Use **kind** for local Kubernetes (not OrbStack — macOS only).

### 3. Docker in WSL2

Option A: Docker Desktop with WSL2 backend  
Option B: Native Docker in WSL2 via `get.docker.com` script

---

## VS Code Extensions (Recommended)

Install in VS Code or Cursor:

| Extension | Purpose |
|-----------|---------|
| Docker | Container management |
| Kubernetes | Manifest editing |
| HashiCorp Terraform | IaC syntax |
| YAML | Config file editing |
| GitLens | Git history |
| Error Lens | Inline error display |

---

## Verification Script

After installing tools for your current phase, run:

```bash
echo "=== Tool Verification ==="
for cmd in git docker kubectl helm terraform; do
  if command -v $cmd &>/dev/null; then
    echo "✓ $cmd: $($cmd --version 2>&1 | head -1)"
  else
    echo "✗ $cmd: not installed (may not be needed yet)"
  fi
done
```

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `command not found` after brew install | Run `brew link <package>` or restart terminal |
| Docker permission denied (Linux) | `sudo usermod -aG docker $USER` then re-login |
| OrbStack K8s not starting | Open OrbStack → Settings → Kubernetes → Enable |
| WSL2 networking issues | `wsl --shutdown` then restart WSL |

Run `/diagnosing-bugs` in Cursor for structured troubleshooting.
