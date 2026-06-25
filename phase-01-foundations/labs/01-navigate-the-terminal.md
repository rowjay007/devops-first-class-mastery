# Lab 1.1 — Navigate the Terminal Like a DevOps Engineer

**Phase:** 1 — Foundations  
**Estimated time:** 45–60 minutes  
**Prerequisites:** None

---

## Before You Start

Run `/grill-with-docs` and confirm you can answer:

1. What is a shell, and why do DevOps engineers live in it?
2. What is the difference between a command, an argument, and a flag?
3. Why does `PATH` matter when a command is "not found"?

Update `CONTEXT.md` with your definitions before proceeding.

---

## Learning Objectives

By the end of this lab you will be able to:

- Navigate the filesystem confidently using absolute and relative paths
- Inspect files, permissions, and ownership
- Chain commands with pipes and redirects
- Use `man` and `--help` to learn any command on your own
- Explain why these skills matter in production incident response

---

## Part 1 — Know Where You Are

Open a terminal. Run each command and **write down what you observe** in `notes/01-terminal-notes.md`.

```bash
# Where am I?
pwd

# What's here?
ls
ls -la

# Go home, then back
cd ~
pwd
cd -
pwd
```

**Production reasoning:** During an incident, the first question is always "where am I and what's on this machine?" `pwd` and `ls -la` are your orientation tools on any Linux server, container, or jump host.

---

## Part 2 — Navigate Like You Mean It

```bash
# Create a practice workspace inside this repo
cd phase-01-foundations/labs
mkdir -p practice-workspace/{configs,scripts,logs}
cd practice-workspace

# Verify structure
find . -type f -o -type d | sort

# Create files
touch configs/app.env
echo "INFO: service started" > logs/app.log
echo '#!/usr/bin/env bash' > scripts/hello.sh
echo 'echo "Hello from $(whoami) on $(hostname)"' >> scripts/hello.sh
chmod +x scripts/hello.sh
```

Run `./scripts/hello.sh`. If you get "Permission denied", diagnose why using `ls -la scripts/hello.sh`.

**Checkpoint:** You should see `rwx` permissions on `hello.sh`. If not, fix with `chmod +x`.

---

## Part 3 — Pipes, Redirects, and Filters

These are the building blocks of every log-parsing and debugging session.

```bash
# Redirect stdout to a file (overwrite)
echo "deployment v1.2.3 complete" > logs/deploy.log

# Append to a file
echo "health check passed" >> logs/deploy.log

# Pipe: send stdout of one command as stdin to another
cat logs/app.log logs/deploy.log | sort

# Count lines in a log file
wc -l logs/app.log

# Search for a pattern (case-insensitive)
grep -i "error" logs/app.log || echo "No errors found (good)"

# Combine: find all .sh files and show their first line
find . -name "*.sh" -exec head -1 {} \;
```

**Production reasoning:** During outages you will pipe `kubectl logs`, `journalctl`, or CloudWatch output through `grep`, `awk`, and `sort` hundreds of times. Master these now.

---

## Part 4 — Environment and PATH

```bash
# Show your shell
echo $SHELL

# Show PATH — directories searched for commands
echo $PATH

# Set a temporary variable (this session only)
export LAB_ENV="phase-01-local"
echo $LAB_ENV

# Find where a command lives
which docker
which git
which kubectl
```

If `which docker` returns nothing, Docker is not installed yet — that's expected. Note it in your notes; you'll install it in a later lab per `docs/setup/LOCAL_SETUP.md`.

**Update CONTEXT.md:** Define `shell`, `PATH`, `stdin`, `stdout`, `stderr`, `pipe`, `redirect`, and `permission (rwx)`.

---

## Part 5 — Read the Manual

Pick any command from this lab. Learn it without Google:

```bash
man ls
# or
ls --help
```

Write one thing you learned in `notes/01-terminal-notes.md`.

**Production reasoning:** Enterprise environments often have air-gapped systems. `man` and `--help` work offline. Dependence on search engines for basic flags is a weakness.

---

## Part 6 — Cleanup (Optional)

```bash
cd ..
rm -rf practice-workspace
```

Only run this after you've committed your notes. In production, you never delete without understanding what you're removing.

---

## Verification Checklist

- [ ] Created `notes/01-terminal-notes.md` with observations from each part
- [ ] Successfully ran `hello.sh` with correct permissions
- [ ] Demonstrated at least one pipe and one redirect
- [ ] Updated `CONTEXT.md` with Phase 1 shell vocabulary definitions
- [ ] Can explain why `chmod +x` was needed without looking it up

---

## Self-Assessment Questions

Answer in your notes file. Be honest — gaps here become weak areas in `ROADMAP.md`.

1. What is the difference between `>` and `>>`?
2. What does `ls -la` show that `ls` does not?
3. Why is `set -euo pipefail` recommended at the top of production shell scripts? (Preview for Lab 1.2)
4. A colleague says `command not found` for `kubectl`. What are the first two things you check?

---

## What's Next

- Update [ROADMAP.md](../../ROADMAP.md) — mark Lab 1.1 complete
- Proceed to **Lab 1.2 — Shell Scripting Fundamentals**
- Run `/grill-with-docs` before starting Lab 1.2
