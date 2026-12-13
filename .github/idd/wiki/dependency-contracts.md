# Dependency Contracts

## Summary

Some learned rules are not team choices at all — they exist because a
dependency behaves a certain way at a certain version, and application
code has to route around it. Mixing those into the `Rules` table hides
their expiry date: nobody remembers which rows a version bump should
retire, and stale workarounds outlive the bug they worked around.
`learned.md` therefore keeps a separate `## Dependency Contracts`
table whose rows carry the exact pinned version, an upstream reference,
and a checkable *retire-when* condition, and whose constraints anchor
to executable contract tests rather than prose.

## Mental Model

A dependency contract is a fact about someone else's code that your
code depends on. It has three properties a product rule does not:

1. **It is versioned.** The behavior is true of `ft3==1.1.3`, not of
   ft3. `Pinned` copies the manifest's exact pin so the row and the
   repository can be compared mechanically.
2. **It expires.** `Retire When` (`ft3 >= 2.0.0`) is the condition
   under which the workaround should be removed. A pin bump makes
   retirement a lookup, not an act of memory.
3. **It is provable.** The strongest record of "the dependency does X"
   is a test in the repository that asserts X against the installed
   version. The row cites that test as its anchor; the prose only
   explains the workaround. When the dependency changes, the test
   fails first and tells you exactly which row to revisit.

Workflow: a pin bump triggers `/idd-lint` check 7 — compare pins, flag
rows whose retire-when is now satisfied, confirm the cited tests exist
— and the user decides what to retire. Nothing retires silently.

A dependency contract is the clearest case of a rule that leaves. The
contract now asks the same of every workaround in `Rules`: its `Status`
says what ends it, and `/idd-lint` check 11 proposes its retirement.

## Anchors

- `code::.github/copilot-instructions.md::§7` — the Dependency
  Contracts subsection: table shape and pin-bump review
- `code::.github/copilot-instructions.md::§8` — executable anchors for
  dependency behavior
- `code::.github/prompts/idd-lint.prompt.md` — check 7, dependency
  contracts review
- `wiki::lint-and-consolidation::summary` — the pass that surfaces
  retirement candidates
- `wiki::proof::mental-model` — a contract test is a `test` of someone
  else's mechanism

## Decisions

- **2026-09 — Separate table, not a column.** Adding a `Retire When`
  column to `Rules` would leave it empty for product rules and blur
  the distinction that matters at bump time. A dedicated section is
  what a version bump reviews, in full, and nothing else.
- **2026-09 — Executable anchors over prose for dependency behavior.**
  A downstream deployment kept a contract test (`test_ft3_runtime_contracts.py`)
  asserting ten observed behaviors of its framework pin; that file
  became the release checklist for the framework's next major version.
  Prose could not have served that role.

## Evidence

- Starworld `learned.md` and `wiki/ft3-runtime-contracts.md`: four
  approved rules and a full audit entry that exist only to route around
  ft3 1.1.3 behavior, with no recorded expiry — the drift this entry
  prevents.
- closed ticket `.github/idd/features/closed/11-dependency-contracts.md`, last commit `4519a26`
- ft3 2.0 planning (2026-09): the framework maintainer asked for
  exactly this — upstream references, retire-when conditions, and the
  contract test list — as the coordination input for a breaking release.
