# Lint and Consolidation

## Summary

`/idd-lint` is an explicit, user-invoked command that sweeps the IDD
artifacts for drift, duplication, broken anchors, and growth. It is not
run on every prompt. It complements per-task write-back with a
repo-wide pass, reports in chat, and changes files only with the user's
approval. Nothing it finds gates anything.

## Mental Model

Per-task write-back is local and best-effort. `/idd-lint` is global, and
it is where slow problems become visible: a premise no one checks
against, tickets that never close, rules that outlive their reason, and
growth no one decided.

What it checks:

- **Anchors and inbound edges** (1, 2). Every anchor, of all three
  forms, resolves; "who points at this" is built on demand,
  since inbound edges are not stored.
- **Duplicates and orphans** (3, 4). Wiki entries covering one concept
  are proposed for merging. A wiki entry is not an orphan for lacking a
  ticket that cites it: most concepts outlive every ticket.
- **Stale claims and Notes** (5, 6). Prose whose anchored code has moved,
  and `learned.md` Notes left by write-back, resolved or turned into open
  questions.
- **Dependency contracts and declared checks** (7, 8). Pins against the
  manifest, and the repository's own linters and tests, run on request.
- **Premise** (9). It exists, is the owner's, and nothing below it
  contradicts it.
- **Tickets** (10). Open repo tickets whose work is done, and specs marked
  `complete` under an earlier contract, are listed for closing.
- **Rules review** (11). Workaround rules whose ending condition is met,
  and rules that restate the premise, repeat another rule, or have
  outlived their rationale, are proposed for retirement. Only the user retires a rule.
- **Budgets** (12). Each limit in `conventions.md` `Budgets` against its
  measure.
- **Pressure** (13). Where fix commits pile up, the ratio of fixes to
  features by area, and any mechanism fixed three or more times.

It treats code as the record of what exists, never as the standard of
what is right, and never edits code to make the artifacts pass.

## Anchors

- `code::.github/prompts/idd-lint.prompt.md` — `/idd-lint` procedure
- `code::.github/copilot-instructions.md::§9` — Consistency Review Workflow
- `code::.github/copilot-instructions.md::§10` — Safety Rules
- `wiki::write-back-protocol::summary` — its per-task counterpart
- `wiki::premise::summary`, `wiki::tickets::mental-model`, `wiki::budgets::summary`, `wiki::faults::mental-model` — what checks 9 to 13 report on

## Decisions

- **2026-12** — Checks 9 to 13 added, and the Orphans check no longer
  counts a wiki entry no feature spec references. In a downstream
  product under v6, the premise sat unchecked as one rule among 33, no
  spec was retired until 41 were closed on one day, and fix commits
  outran feature commits 116:46 without any check showing it.

## Open Questions

- Should `/idd-lint` ever be auto-suggested by the agent (e.g., after a
  large refactor) or remain strictly user-invoked?

## Evidence

- `.github/prompts/idd-lint.prompt.md`
- `.github/copilot-instructions.md` §§5–7, §9, §10
- closed ticket `.github/idd/features/closed/06-idd-lint-command.md`, last commit `0e3b316`
