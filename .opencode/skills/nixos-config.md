---
name: nixos-config
description: Conventions and workflow for this NixOS flake (layout, host option, hm alias, secrets, rebuild). Use whenever creating or editing files in this repository.
---

# NixOS config conventions

## Layout

- `lib/` — flake machinery: `host.nix` (host option), `home-manager.nix`, `mkConfigurations.nix`
- `hosts/<name>/<name>.nix` — entry point per host (asus, dell, base, swprod)
- `modules/<topic>.nix` — one concern per file; some are foldered (`vscode/`, `hyprland/`)

## Core patterns

- `host` is a custom option (lib/host.nix), passed to every module via
  `_module.args`: username, gitUsername, gitEmail, timeZone, stateVersion,
  flakePath. Use it, never hardcode "alex".
- Per-user config goes through `hm.${host.username}` (alias for
  home-manager.users.<user>), not direct home-manager.* options.
- Config files that live in this repo are symlinked with `mkOutOfStoreSymlink`
  into `~/.config/...` inside an `hm.${host.username}.home.file` block.
  Repo file must exist — git-tracked, not just on disk.
- Host files repeat their import lists on purpose; do not deduplicate into
  shared defaults. Unimported modules are dormant, not dead weight — deleting
  them is a user decision.
- `hardware-gen.nix` files are generated — never hand-edit.

## Adding a package or tool

- System-wide CLI: `environment.systemPackages` in the topic module, with
  `with pkgs;` and a trailing comment per package. User apps: `hm...home.packages`.
- Check availability first: `nix eval nixpkgs#<pkg>.version` (empty or error = wrong name).
- Reuse existing topic modules; create a new module only for a new concern,
  then add one import line to the host file under the right comment group.
- To disable for a host: comment the import line in that host file.

## Secrets

- agenix only: rules in `modules/secrets/agenix-rules.nix` map each
  `<host>-*.pem.age` to per-host public keys. Never commit plain secrets;
  never put secrets in plain Nix options.

## Workflow (required)

1. `nix flake check` before finish.
2. New/renamed files thay need `git add -N <file>` — warn user that `git add` is needed.
3. Never bump `stateVersion` without explicit user instruction; read the
   release notes if asked. Hosts use different values by design.
