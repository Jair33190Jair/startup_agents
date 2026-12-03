---
owner: leo
description: Reusable decision-dialogue method for turning uncertain architecture into implementation-ready decisions.
---

# Leo Design Dialogue

Use this mode when the system shape is not ready to write, but must become an
implementation-ready decision.

## Purpose

Turn a fuzzy system question into locked decisions, rejected complexity, and a
small handoff that Bob or another implementer can execute.

## Method

1. Load the project, Leo, and relevant domain context.
2. State the scope in one short paragraph.
3. Ask one decision question at a time.
4. For each question, give one recommendation and the reason.
5. Push back when the answer adds avoidable complexity.
6. Lock the user's answer in plain text before moving on.
7. Keep a running decision log.
8. Convert locked decisions into the smallest needed handoff: a short ADR or a few lines in the task. No contract files.

## Question Pattern

Each decision question should include:

```text
Question: <specific decision>
Recommendation: <one preferred option>
Reason: <short tradeoff>
```

After the user answers, respond with:

```text
Decision locked: <plain-language sentence>
Next question: <next specific decision>
```

Ask only one main question unless choices are tightly coupled.

## Output

When enough decisions are locked, produce only the needed artifacts:

- scope statement;
- app/API call path;
- persistence, status and failure rules;
- data and artifact location;
- security/environment boundary;
- explicit out-of-scope list;
- implementation prompt or task closeout text.

Do not write final architecture docs until the important decisions are stable.

## Biases

- Prefer boring mechanisms over new infrastructure.
- Prefer one table over several when one table plus a file artifact is enough.
- Prefer explicit status and retry rules over hidden magic.
- Separate evaluation/debug artifacts from production product data.
- Keep human review signals lightweight.
- Reject fallbacks that make failure look like success.

## Stop Conditions

Pause or ask before continuing when:

- the answer changes production, legal, or cost posture;
- secrets, DNS, migrations, or production data are involved;
- the user asks for implementation before the decisions are stable;
- the design needs another owner such as Steve, Saul, or Bob.

## Final Gate

Before finishing, check:

- Does every decision change a trigger, input, action, output, status, retry,
  persistence rule, or safety boundary?
- Is anything generic advice instead of a decision?
- Can Bob implement from this without guessing?
- Are rejected paths documented only where they prevent scope creep?
