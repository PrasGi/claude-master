# Standup skill

## Trigger
Invoked via `/standup` or "what did I work on today", "write my standup",
"summarize today's work".

## What this skill does
Generates a standup summary from git history, open PRs, and Jira tickets.
Format is ready to paste into Slack or a standup tool.

## Protocol

### Step 1 — Gather data
```bash
# Today's commits by the current user
git log --since="yesterday 6pm" --until="now" \
  --author="$(git config user.name)" \
  --format="%h %s" --no-merges

# Current branch and its upstream status
git status -sb

# Recently modified files
git diff --name-only HEAD~5..HEAD 2>/dev/null | head -20
```

If GitHub MCP is available: fetch open PRs for current repo.
If Jira MCP is available: fetch in-progress tickets assigned to the user.

### Step 2 — Generate standup

Output format (Slack-ready):
```
*Yesterday / Today*
• [what was done — from commits + ticket context]
• [another item]

*In progress*
• [current branch/PR/ticket]

*Blockers*
• [any blockers, or "none"]

*PRs needing review*
• [link if available]
```

### Rules
- Group related commits into one item — don't list every commit.
- Use the ticket/PR title, not the raw commit message.
- Translate technical actions into human-readable outcomes:
  "Add index on users.email" → "Improved user lookup performance"
  "Fix null pointer in OrderService" → "Fixed order processing bug"
- Keep each item to one line.
- If no commits today: say so honestly, note what's in progress.
- Blockers: only real blockers, not vague "working on it" items.
