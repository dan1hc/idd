# Write-Back Protocol

## Summary

At the end of every task that changes source code, the agent corrects the
facts in the wiki and in any open ticket to match what the code now says:
names, anchors, and descriptions of what exists. Write-back follows code
for facts and never makes code right. Where code contradicts the premise,
a learned rule, or a wiki Decision, the contradiction is recorded as a
defect, and the intent stays as written.

## Mental Model

Steps:

1. **Identify changed symbols.** Functions, classes, methods, or contract
   sections added, removed, or renamed by the task.
2. **Sweep anchors.** Find every anchor in a wiki entry or an open ticket
   that points at those symbols. Closed tickets are never swept.
3. **Repair facts in place.** Rename an anchor whose symbol was renamed,
   correct a description of what exists, and remove a claim whose symbol
   is gone.
4. **Record what cannot be repaired.** It becomes a Note in `learned.md`,
   surfaced by the next `/idd-lint` pass rather than failing the task.

The line write-back does not cross is between a fact and an intent. A
renamed function is a fact. A Decision that says how the system must
behave, or a premise that says what it is, is intent. When the code
departs from intent, write-back leaves the intent alone, records the
defect in `learned.md` Notes, and tells the user.

Constraints:

- **Never fail the task.** Degrading to a `learned.md` Note is preferred
  over blocking work.
- **No backlink bookkeeping.** Inbound edges are not stored, so there is
  nothing to reciprocate.

## Anchors

- `code::.github/copilot-instructions.md::§6` — Implementation Workflow, its Write-Back Protocol subsection
- `code::.github/idd/learned.md::§Notes` — where defects and unrepaired anchors go
- `wiki::premise::summary` — intent write-back never rewrites
- `wiki::anchor-grammar::summary` — what is being repaired
- `wiki::lint-and-consolidation::summary` — where Notes are drained

## Decisions

- **2026-12** — Narrowed to facts. Until v6 the rule was "code wins":
  prose followed source on every conflict. Now code wins on names,
  anchors, and descriptions of what exists, never on what is right. Under
  the old rule
  write-back rewrote a downstream product's wiki to describe code that
  contradicted the product's premise as the design, so the wiki stopped
  recording the intent the code had departed from.

## Evidence

- `.github/copilot-instructions.md` §6 Write-Back Protocol
- `.github/idd/learned.md`
- closed ticket `.github/idd/features/closed/04-write-back-protocol.md`, last commit `0e3b316`
- Downstream product under IDD v6, 2026-10-30 to 2026-12-02: its wiki
  history.
