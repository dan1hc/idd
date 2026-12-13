# Budgets

## Summary

Budgets are limits the owner sets, recorded in `conventions.md`
`Budgets`: how long the whole test suite may take on one machine, what
one test may cost, and how long the files every session loads, a wiki
entry, and a ticket may be. Over budget, the remedy is to delete or
merge. Nothing gates on a budget; `/idd-lint` reports each against its
limit.

## Mental Model

A budget is intent, like the premise, and only the user changes one. It
makes growth visible at the moment it happens rather than months later,
when a slow suite or a long contract has become the way things are.

- **When a change would cross a budget,** the agent says so before making
  it.
- **Over budget,** the answer is fewer tests, shorter prose, one
  mechanism where there were two. Sharding, running selected tests, and
  caching make a large suite faster without making it smaller; they hide
  the growth, so they are the user's choice and never the default answer.
- **Nothing gates.** A budget is reported, not enforced. An earlier IDD
  compiled rules into gates and found that they belonged in the runtime,
  not the intent layer.

Files every session loads are budgeted because each line in them costs
attention on every task. A wiki entry is budgeted so it stays a concept,
not a manual; a ticket so it stays one bounded change.

## Anchors

- `code::.github/copilot-instructions.md::§6` — Implementation Workflow, its Budgets subsection
- `code::.github/copilot-instructions.md::§2` — asking for budgets when none are recorded
- `code::.github/idd/conventions.md::§Budgets` — this repository's own budgets
- `code::.github/prompts/idd-lint.prompt.md` — check 12, Budgets
- `wiki::lint-and-consolidation::mental-model` — where budgets are reported

## Decisions

- **2026-12** — Owner-set budgets, reported and never enforced. A
  downstream product under v6 saw median CI time on main go from 6 to 27
  minutes in a month although sharding was added partway; an earlier one
  met 23-minute test runs and "hours a spec", and its workarounds were
  carried into the next product as learned rules. In both, the growth was
  met with ways to run the suite faster or around it, never with a limit
  anyone had set.
- **2026-12** — No gate. IDD versions 2 to 5 (2026-07 and 2026-08)
  compiled rules into gates, hooks, and attestations; commit 97df921
  (2026-09-29) removed them: "Deterministic correctness belongs in the
  runtime, not in gates bolted onto the intent layer."

## Evidence

- `.github/copilot-instructions.md` §2, §6 Budgets
- commit 97df921
- Downstream products under IDD v6: CI history and learned rules as above.
