# /commit

Analyze staged changes and write a Conventional Commits message.

## Steps

1. Run:
```bash
git diff --staged --stat
git diff --staged
```

2. Analyze what changed:
   - What is the primary intent? (feat, fix, refactor, chore, docs, test, perf, ci)
   - What is the scope? (module, file group, or domain area)
   - Is there a breaking change?
   - Does a ticket ID appear in the branch name?

3. Extract ticket ID from branch if present:
```bash
git branch --show-current
```
Pattern: `feature/PROJ-123-description` → ticket is `PROJ-123`.

4. Write the commit message following this format:
```
<type>(<scope>): <subject>

[body — only if the why isn't obvious from the subject]

[footer: Closes PROJ-123 | BREAKING CHANGE: ...]
```

Rules:
- Subject: max 72 chars, imperative mood ("add" not "adds"), no period at end.
- Body: explain WHY, not WHAT. Omit if subject is self-explanatory.
- Footer: include ticket if found, BREAKING CHANGE if applicable.
- Never fabricate scope — use the actual changed module/directory.

5. Output the message in a code block ready to copy.
   Then offer: "Run `git commit -m '...'` or edit first?"

## Examples

Bad: `git commit -m "fixes"`
Good: `git commit -m "fix(auth): handle expired JWT during token refresh"`

Bad: `git commit -m "update user service"`
Good: `git commit -m "feat(user): add email verification on signup\n\nRequires EMAIL_SERVICE_URL env var. Closes PROJ-456"`
