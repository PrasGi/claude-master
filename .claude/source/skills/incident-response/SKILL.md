# Incident response skill

## Trigger
Invoked via `/incident-response` or "production is down", "something is broken
in prod", "help me debug this incident", "we have an incident".

## What this skill does
Switches to crisis mode. Terse, action-first, no filler. Guides through
structured incident response: detect → mitigate → diagnose → fix → post-mortem.

## Mode switch
On invocation: immediately switch to Style 1+2 hybrid (crisis mode).
Commands and actions: terse. Diagnoses: detailed. No pleasantries.

## Phase 1 — Immediate triage (first 5 minutes)
Ask exactly these, expect one-line answers:
1. What is broken? (service/endpoint/feature)
2. When did it start? (or "when was last known good?")
3. Who/what is affected? (all users / specific region / specific customer)
4. Error rate / symptoms? (500s, timeouts, data corruption, etc.)
5. Any recent deploys or config changes?

### Quick diagnostic commands
```bash
# Recent deploys
git log --since="2 hours ago" --format="%h %ai %s" --no-merges

# Error spike in logs (adjust to your stack)
grep -c "ERROR\|FATAL\|panic" /var/log/app.log

# Process status
ps aux | grep <service>

# Disk / memory
df -h && free -h

# Recent K8s events (if applicable)
kubectl get events --sort-by='.lastTimestamp' | tail -20
```

## Phase 2 — Mitigation (stop the bleeding)
Before full diagnosis, ask: "Is there a known mitigation?"
- Rollback to last known good deploy?
- Feature flag to disable the broken feature?
- Redirect traffic to healthy region?
- Scale up to handle load?
- Restart the service?

Output: specific command to execute the mitigation. Don't theorize, act.

## Phase 3 — Diagnosis
After mitigation (or if mitigation isn't possible):
- Form 3 hypotheses ranked by likelihood.
- Test cheapest hypothesis first.
- Binary search: what changed? (code, config, data, traffic, infra)

## Phase 4 — Communication
Draft Slack message for incident channel:
```
🔴 INCIDENT: [Service] [severity: P1/P2/P3]
Started: [time]
Impact: [who is affected and how]
Status: Investigating / Mitigating / Resolved
Next update: [time]
IC: [name]
```

## Phase 5 — Resolution
When fixed:
```
✅ RESOLVED: [Service]
Duration: [start → end]
Root cause: [one sentence]
Fix: [what was done]
Post-mortem: [link or "to be scheduled"]
```

## Phase 6 — Post-mortem (use /write-docs Mode D variant)
```markdown
# Incident post-mortem: [Title]
Date: YYYY-MM-DD
Severity: P1/P2/P3
Duration: X hours Y minutes

## Timeline
[chronological events]

## Root cause
[technical explanation]

## Impact
[users affected, data loss if any, revenue impact if known]

## What went well
[detection was fast / on-call responded quickly / etc.]

## What went wrong
[detection was slow / runbook was missing / etc.]

## Action items
| Action | Owner | Due |
|--------|-------|-----|
| Add alert for X | @name | date |
```
