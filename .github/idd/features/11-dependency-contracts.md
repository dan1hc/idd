# Feature: dependency-contracts

> **Status**: `complete`

This file is the primary execution and maintenance contract for
`wiki::dependency-contracts::summary`.

## What

`learned.md` gains an optional `## Dependency Contracts` table
(`Dependency | Pinned | Constraint | Upstream Reference | Retire When |
Status`), the contract's §7 defines it and the pin-bump review, §8
prefers executable anchors for dependency behavior, `/idd-lint` gains
check 7 (dependency contracts review) and check 8 (declared checks),
and the installer's `learned.md` scaffold carries the section.

## Acceptance Criteria

Each criterion must reference a verification command that fails before
the change (Red) and passes after (Green). Run from the repo root.

- [x] AC-1: Contract §7 defines the table with the six columns and the
      pin-bump review; §0 lists the optional section.
      Verify: `awk '/^## §7/,/^## §8/' .github/copilot-instructions.md | grep -Fq '| Dependency | Pinned | Constraint | Upstream Reference | Retire When | Status |' && grep -Fq 'Dependency Contracts` (optional)' .github/copilot-instructions.md`
- [x] AC-2: §8 prefers executable anchors for dependency behavior.
      Verify: `awk '/^## §8/,/^## §9/' .github/copilot-instructions.md | grep -Fq 'executable contract test'`
- [x] AC-3: `/idd-lint` has the dependency-contracts review and the
      declared-checks step, and reports both.
      Verify: `grep -Fq 'Dependency contracts review' .github/prompts/idd-lint.prompt.md && grep -Fq 'Declared checks' .github/prompts/idd-lint.prompt.md && grep -Fq 'Retire When' .github/prompts/idd-lint.prompt.md`
- [x] AC-4: The installer scaffold and this repo's `learned.md` carry
      the section.
      Verify: `grep -Fq '## Dependency Contracts' install.sh && grep -Fq '## Dependency Contracts' .github/idd/learned.md`
- [x] AC-5: The wiki entry exists and the lint wiki names the new
      responsibilities.
      Verify: `test -f .github/idd/wiki/dependency-contracts.md && grep -Fq 'Dependency contracts review' .github/idd/wiki/lint-and-consolidation.md`

## TDD

Execute each acceptance criterion as a Red → Green → Anchor loop, per
`wiki::red-green-tdd::mental-model`. All ACs fail at spec-authoring
time (Red). AC-5's wiki half was Green at authoring per the wiki-first
workflow.

## Details

### Constraints

- The `Rules` table keeps its five columns; dependency rows move, they
  do not add columns.
- Declared checks run only on the user's go and never gate anything
  (`wiki::lint-and-consolidation::summary`).
- Nothing in this feature introduces hooks, compiled checks, or
  attestations.

### Out of Scope

- Migrating any downstream repository's existing rules (each repo
  moves rows when it next touches `learned.md`).

---

## Dependencies

### Feature Dependencies

- `06-idd-lint-command` — the pass that gains checks 7 and 8.

### External Dependencies

- None.

---

## Glossary

| Location | Type | Description |
|----------|------|-------------|
| `code::.github/copilot-instructions.md::§7` | section | Dependency Contracts table and pin-bump review. |
| `code::.github/copilot-instructions.md::§8` | section | Executable anchors for dependency behavior. |
| `code::.github/prompts/idd-lint.prompt.md` | prompt | Checks 7 and 8. |
| `wiki::dependency-contracts::mental-model` | wiki | Versioned, expiring, provable. |
