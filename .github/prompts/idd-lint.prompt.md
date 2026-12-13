---
description: Sweep the IDD artifacts for drift, broken anchors, tickets to close, rules to retire, crossed budgets, and where fixes pile up.
---

# /idd-lint

You are running the IDD lint and consolidation pass. This is an
on-demand command, not an automatic check. It complements the per-task
Write-Back Protocol by performing a repo-wide reconciliation, and it is
the one pass that looks at the sum of the work, not at one change.

## Scope

Sweep these artifacts:

- `.github/copilot-instructions.md`
- `.github/idd/premise.md`
- `.github/idd/architecture.md`
- `.github/idd/conventions.md`
- `.github/idd/learned.md`
- `.github/idd/wiki/*.md`
- `.github/idd/features/*.md` (open tickets; never `features/closed/`)

## Checks

For each, produce findings, not file mutations:

1. **Anchor resolution.** Walk every `code::`, `feature::`, and `wiki::`
   anchor and confirm the target exists. A `feature::` anchor resolves
   only against an open ticket.
2. **Inbound-edge view.** Materialize "who points at this" for each
   wiki entry and each open ticket. Do not persist this view.
3. **Duplicate or overlapping concepts.** Flag wiki entries that have
   drifted into covering the same concept; propose a merge.
4. **Orphans.** Surface wiki entries that anchor no code and that
   nothing anchors, and open tickets whose concept has no wiki entry.
   Ask the user whether to keep, merge, or remove each.
5. **Stale claims.** Flag wiki prose whose anchored code has moved or
   changed shape since the entry was last touched.
6. **`learned.md` Notes drain.** Walk Notes left by write-back. List
   recorded defects (code that contradicts the premise, a rule, or a
   Decision) on their own. For the rest, either resolve in place or
   convert each into an Open Question on the relevant wiki entry.
7. **Dependency contracts review.** For each row of `learned.md`
   `## Dependency Contracts` (`code::.github/copilot-instructions.md::§7`):
   compare `Pinned` against the repository's actual manifest pin and
   flag drift; flag rows whose `Retire When` condition the current pin
   satisfies as retirement candidates; confirm the cited contract test
   still exists (it is an anchor like any other). Propose, never
   retire silently.
8. **Declared checks.** If `conventions.md` `Languages And Tooling`
   names linters, formatters, or test tooling with a runnable command,
   offer to run them and report failures as findings alongside the
   rest of this report. They are the repository's own checks surfaced
   by the lint pass — never gates, never run without the user's go.
9. **Premise.** Flag a missing or unfilled `premise.md`. Flag learned
   rules, wiki entries, and open tickets that contradict it, and code
   this pass finds contradicting it.
10. **Tickets.** List open tickets whose work is done, specs marked
    `complete` under an earlier contract, open tickets over their budget
    or revised more than twice since work began, and anchors that point
    at closed tickets. Propose closing; move nothing without the user's
    go.
11. **Rules review.** For each row of `learned.md` `Rules`: does its
    rationale still hold, is the condition in its `Status` met, does it
    restate the premise or another rule? Propose retirement; only the
    user retires a rule.
12. **Budgets.** For each row of `conventions.md` `Budgets`, report the
    measured value against the limit. Count lines and tests directly;
    take suite and per-test time from check 8 if it ran, or from a
    recent CI run the user points at. Flag budgets that are not set,
    and test files named for a ticket or a fix rather than for the
    mechanism they test.
13. **Pressure.** From version history, report where fixes pile up: the
    files and areas with the most fix commits, the ratio of fix to
    feature commits by area and how it has moved, and any mechanism
    fixed three or more times. Tell a fix from a feature by the commit
    convention `conventions.md` records or the history shows; if they
    cannot be told apart, say so and skip. Name each as a candidate for
    the stop rule (`code::.github/copilot-instructions.md::§Faults`).

## Output

Write a single structured report into the chat with these sections:

- Broken anchors
- Inbound-edge view (per artifact)
- Duplicate or overlapping concepts
- Orphans
- Stale claims
- Defects recorded, and other `learned.md` Notes
- Dependency contracts (pin drift, retirement candidates, missing tests)
- Declared checks (only when run)
- Premise
- Tickets to close
- Rules to retire
- Budgets
- Pressure

## Safety

- Treat source code as authoritative for what exists. Never edit source
  code to make docs pass. Code that contradicts the premise is reported
  as a defect, never reconciled into the prose.
- Mutate files only after explicit user approval for each proposed
  change, consistent with `code::.github/copilot-instructions.md::§10`.
- Do not introduce persistent `Backlinks` tables; the inbound-edge view
  is materialized for this report only and discarded.
