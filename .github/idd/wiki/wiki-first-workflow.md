# Wiki-First Workflow

## Summary

New intent enters IDD through the wiki. A change is checked against the
premise, a durable concept it touches is thought through in the wiki
before code is written, the work is built and proven, and write-back
brings the wiki's facts into line with the new code. A ticket is used
when the team wants one, and closes when the work is done.

## Mental Model

1. **Check the premise.** A change that contradicts it is raised with the
   user before anything is built.
2. **Think in the wiki.** The user and the agent work out the concept,
   subsystem, or decision as wiki entries. No code is written here.
3. **Open a ticket, if wanted.** When the user asks or `conventions.md`
   `Tickets` requires one, `/idd-feature` opens a small ticket from the
   wiki concept. Otherwise the work is agreed in conversation.
4. **Build and prove.** The change says what it removes, and each outcome
   is proven by its kind of proof.
5. **Write back and close.** Facts in the wiki and any open ticket are
   corrected to match the code; what lasts from the ticket is folded into
   the wiki, and the ticket closes.
6. **Lint on demand.** `/idd-lint` is run when the artifact set feels
   noisy, after large changes, or to see budgets and pressure.

Trivial work may skip step 2. The default is wiki-first, because a
concept described once in the wiki is what later work reads; a ticket
stops being read when it closes.

## Anchors

- `code::.github/copilot-instructions.md::§6` — Implementation Workflow
- `code::.github/copilot-instructions.md::§5` — Tickets
- `code::.github/prompts/idd-feature.prompt.md` — opening a ticket
- `wiki::premise::summary` — step 1
- `wiki::tickets::summary` — step 3
- `wiki::proof::summary` — step 4
- `wiki::write-back-protocol::summary` — step 5
- `wiki::lint-and-consolidation::summary` — step 6

## Decisions

- **2026-12** — Until v6 the flow was wiki, then feature specs, then
  sequential execution under Red / Green TDD, then write-back. Now the
  premise is checked first, the ticket step is optional, each outcome is
  proven by its kind of proof, and the ticket closes into the wiki rather
  than living beside it as a second description of the system.

## Evidence

- `.github/copilot-instructions.md` §§5–6
- `.github/prompts/idd-feature.prompt.md`
- closed ticket `.github/idd/features/closed/09-idd-feature-prompt.md`, last commit `0e3b316`
