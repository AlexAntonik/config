---
name: devops-docs
description: Rules and reference index for operating Kubernetes, Docker, Go, NixOS and IaC tooling (kubectl, helm, terraform, ansible, fluxcd, argocd). Use when the user asks to deploy, debug or operate containers, clusters, or infrastructure, or to write manifests, values files, or CI/CD steps.
---

# DevOps operations

## Tool selection order

1. MCP tools first when a suitable one exists:
   - `kubernetes_*` (mcp-k8s-go) — read and inspect cluster resources
   - `docker_*` (mcp-server-docker) — containers, images, volumes, networks
   - `nixos_*` (mcp-nixos) — search NixOS packages and options
   - `go_*` (gopls mcp) — Go diagnostics, references, go-to-definition
2. CLI from the reference files when no MCP tool covers the operation.
3. Never web-search for NixOS package names or options — use the nixos MCP.

## Safety gates (hard rules)

Confirm the exact target with the user before any of these. Read-only
commands do not need confirmation:

- `kubectl delete`, `apply` outside the project's namespace, `rollout undo`
- `helm rollback`, `uninstall`, and upgrades on a shared/production cluster
- `terraform apply`, `destroy`, `state mv|rm` — always `plan` first and show
  a summary of what changes
- `ansible-playbook` — run `--check --diff` before a real run
- `docker system prune`, `volume rm`, anything removing data

## Conventions

- Pin versions in manifests and charts; never deploy `:latest` or floating tags.
- Prefer server-side dry-run: `kubectl apply --dry-run=server`.
- Before creating manifest/chart files, ask which layout the repo uses
  (kustomize, helm, plain YAML) and follow it.
- Secrets never go into manifests or git — use the secret manager the repo
  already has (SOPS, agenix); if none exists, ask.
- Compose files are for local runs; production targets get k8s manifests.
