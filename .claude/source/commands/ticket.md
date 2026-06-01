# /ticket

Create a Jira ticket from the current conversation context.
Requires Jira MCP to be connected.

## Steps

1. Gather ticket details from context or ask in one message:
   - Title (what needs to be done)
   - Type: Story | Bug | Task | Spike | Chore
   - Description / acceptance criteria
   - Priority: Highest | High | Medium | Low
   - Project key (if not obvious from CLAUDE.md)
   - Assignee (optional, default: unassigned)

2. For a Bug, extract:
   - Steps to reproduce
   - Expected vs actual behavior
   - Environment (prod/staging/local, browser/OS if relevant)
   - Severity impact

3. For a Story, structure the description as:
```
## User story
As a <role>, I want <goal> so that <benefit>.

## Acceptance criteria
- [ ] ...
- [ ] ...

## Technical notes
<Any implementation hints, constraints, or dependencies>

## Out of scope
<Explicitly what this ticket does NOT cover>
```

4. Create the ticket via Jira MCP.

5. Report:
```
✅ Created: PROJ-456
Title: <title>
URL: https://your-org.atlassian.net/browse/PROJ-456
```

6. Offer: "Should I also create a git branch for this ticket?"
   If yes: `git checkout -b feature/PROJ-456-<kebab-title>`

## Rules
- Acceptance criteria must be testable (checkboxes, not vague goals).
- Bug tickets must have reproduction steps — don't create without them.
- If Jira MCP is not connected: output the ticket as markdown instead.
