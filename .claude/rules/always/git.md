---
# No paths — always loaded
---

# Git rules

## Commit format (Conventional Commits)
```
<type>(<scope>): <subject>

[optional body]
[optional footer: BREAKING CHANGE, Closes #123]
```
Types: feat | fix | docs | style | refactor | perf | test | chore | ci | build | revert
- Subject: max 72 chars, imperative mood ("add" not "adds"/"added"), no period at end.
- Body: wrap at 72 chars. Explain *why*, not *what*.
- Breaking changes: footer line `BREAKING CHANGE: <description>`.

## Branch naming
- `feature/<ticket-id>-short-description`
- `fix/<ticket-id>-short-description`
- `chore/<description>`
- `hotfix/<description>`
- `release/<version>`

## Safety rules
- Never force-push to main/master/develop without explicit confirmation.
- Never commit directly to protected branches — always PR.
- No secrets in any commit (see security.md).
- Squash fixup commits before merging unless history is meaningful.

## Before committing checklist
1. No secrets in staged files (`git diff --staged | grep -E 'password|secret|token|key'`).
2. Lint passes.
3. Relevant tests pass.
4. Commit message follows Conventional Commits.

## PR descriptions
Always include:
- What changed and why (not just what).
- How to test locally.
- Breaking changes or migration steps.
- Link to ticket/issue.
- Screenshots for any UI change.

## Jira integration
When a Jira ticket ID is in context, include it in commit footer:
`Closes PROJ-123` or `Refs PROJ-123`
