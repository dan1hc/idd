# Operating Contract

## Summary

`.github/copilot-instructions.md` is the operating contract for any agent
working in this repository. It defines the artifact set, the read and
trust order, bootstrap, tickets, implementation (proof, write-back,
faults, budgets), learned rules, anchors, consistency review, and the
safety rules. The premise says what the product is; the wiki describes
its concepts; the contract describes how the agent behaves.

## Mental Model

- The **premise** is the source of truth for **what the product must
  be**.
- The **contract** is the source of truth for **how the agent operates**.
- The **wiki** is the source of truth for **what the project is about**.
- Source code is the record of **what is built**, never of what is right.

Boundary rules:

- Framework-level mechanics (anchor grammar, read order, workflow steps,
  safety rules) live in the contract. They are not duplicated as wiki
  entries inside user projects.
- Project-level concepts (domain models, subsystem mental models,
  decisions) live in the wiki. They are not duplicated into the contract.
- The contract is one of the files every session loads, so its length
  is held to a budget like any other.
- This repo is special: the "project" *is* IDD itself, so its wiki
  describes IDD's own concepts. Other repos using IDD will not carry
  these entries.

## Decisions

- **2026-05** — The anchor grammar is documented in the contract and
  README, not seeded as a wiki entry, so every project using IDD does
  not carry identical framework boilerplate.
- **2026-12** — The contract places the premise second in the trust
  order, below only the user's explicit instructions, and states that code is evidence of what
  exists, never of what is right.

## Anchors

- `code::.github/copilot-instructions.md::§0` — Artifact Set
- `code::.github/copilot-instructions.md::§1` — Read Order and trust order
- `code::.github/copilot-instructions.md::§6` — Implementation Workflow
- `code::.github/copilot-instructions.md::§10` — Safety Rules
- `wiki::premise::summary` — what the contract ranks above itself
- `wiki::three-layer-model::summary` — what the contract orchestrates
- `wiki::budgets::mental-model` — why the contract's length is budgeted

## Evidence

- `.github/copilot-instructions.md`
- `.github/idd/wiki/anchor-grammar.md`
- closed ticket `.github/idd/features/closed/03-anchor-grammar.md`, last commit `0e3b316`
- closed ticket `.github/idd/features/closed/10-fenced-additive-install.md`, last commit `67f8fad` — how the contract reaches `CLAUDE.md` and `.cursorrules`
