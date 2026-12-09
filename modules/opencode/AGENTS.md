# Agent instructions

## Mandatory skill loading

Load the matching skill with the `skill` tool BEFORE acting in these areas.
Do this every session, even if you believe you remember the rules — the
skill files are the source of truth and may have changed.

- **Git** — before ANY state-changing git operation (anything beyond
  read-only `status` / `log` / `diff`). Load the `git` skill first and
  follow its limits strictly: without explicit user approval, staging is
  the maximum allowed action.
- **DevOps** — before running or advising on Kubernetes, Docker, Go
  tooling, NixOS/Nix, Terraform, Ansible, Helm, ArgoCD/Flux, or CI/CD
  work. Load the `devops-docs` skill first and follow its safety gates.

If a skill is missing, fails to load, or does not cover the situation,
say so explicitly and ask the user instead of improvising.

Read-only inspection does not require loading a skill.
