---
name: git
description: Git workflow rules for this machine. MUST be loaded before ANY state-changing git operation (add, commit, push, branch, merge, rebase, reset, stash, checkout, clean, tag). Read-only inspection (status, log, diff) does not require it.
---

# Git rules

## Hard limit — read first

The ONLY git action you may perform autonomously is **staging the current
changes**:

```sh
git add <files>
git add -A
```

Everything else requires the user's **explicit, specific approval in the
current conversation**. This includes, non-exhaustively:

- `commit`, `push`, `pull`, `fetch` + merge, `clone` into existing dirs
- `branch`, `checkout` / `switch`, `merge`, `rebase`, `cherry-pick`
- `reset`, `restore`, `revert`, `stash` (including `stash pop/drop`)
- `tag`, `clean`, `rm`, `mv`
- any remote operation, any command with `--force` / `--hard` / `--amend`

Approval rules:

- Approval is per-action and per-scope. "Do the release" is not approval
  for `push --force`. When in doubt — ask.
- A direct user request ("commit this", "push to origin") counts as
  approval for exactly that action, not for follow-up actions.
- Never rewrite published history (`rebase`, `reset`, `amend` on pushed
  branches) even when asked, without a second explicit confirmation.
- If a command would destroy uncommitted work (`checkout .`, `reset --hard`,
  `clean`), refuse until the user confirms the exact loss.

## Conventions

- Prefer reading state first (`status`, `log --oneline -10`, `diff`,
  `branch -vv`) and reporting it before proposing actions.
- Never commit secrets or files matching known secret patterns; if you see
  one staged, stop and report.
- Commit messages: follow the established practice of the target
  repository — read the recent `git log` first and match its style
  (language, format, prefixes, scope conventions). If the repository has
  no clear convention yet, ask the user instead of picking one yourself.
