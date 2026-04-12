---
name: land
description: Use when a change is ready to finalize, commit, push, or merge. Validates repo state, runs final checks, performs non-interactive git steps, and reports the final landed result.
---

# Land

Use this skill when the work is complete and the next step is to ship it cleanly.

## Workflow

1. Inspect branch and worktree state with `git status --short --branch`.
2. Review the diff so the commit only contains intended changes.
3. Run the relevant verification commands before creating the final commit.
4. Stage the exact files being landed.
5. Create a focused non-interactive commit message.
6. Push the branch.
7. If the repo uses GitHub pull requests, create or update the PR and merge with non-interactive commands.
8. Confirm the final branch state and summarize commit, branch, and tag or PR result.

## Guardrails

- Do not use interactive git commands.
- Do not use destructive reset commands unless the user explicitly asks for them.
- Do not merge with failing validation unless the user explicitly accepts that risk.
- If a remote or permission is missing, stop and report the blocker instead of guessing.
