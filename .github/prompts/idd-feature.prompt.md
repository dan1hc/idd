---
description: Open a ticket — one bounded piece of work, with what done means — in the repo or in the team's tracker.
---

# /idd-feature

You are opening a ticket for a bounded piece of work. This is an
on-demand command.

A ticket exists for the people who agree and review work through it.
The wiki holds the concept; a ticket says what one change to it will do
and how it will be shown done. It is small, it is not maintained, and it
closes. See `code::.github/copilot-instructions.md::§5`.

## Procedure

1. Read `premise.md`, `architecture.md`, `conventions.md`, `learned.md`,
   and the relevant wiki entries.
2. If no wiki entry yet covers the concept, work with the user to draft
   one first under `.github/idd/wiki/`.
3. Read `conventions.md` `Tickets` for where tickets live and the team's
   conventions. If the section is missing, ask the user and record the
   answer.
4. Check the work against `premise.md`. If it contradicts the premise,
   stop and tell the user.
5. Decompose the work into as few tickets as it needs. Each is one
   bounded change a person or an agent can finish alone. Where there
   are several, state their order and each one's dependencies.
6. In each ticket, state the outcome, the acceptance criteria, what the
   change removes, and what is out of scope. Each criterion names its
   kind of proof: `test` for what code does, `run` for behaviour that is
   a judgement, `read` for prose
   (`code::.github/copilot-instructions.md::§Proof`).
7. Write the ticket where tickets live:
   - **In the repo, or where the team uses none but the user asked for
     one:** create `.github/idd/features/NN-slug.md` from
     `.github/idd/features/_template.md` with status `open`, and anchor
     it at the wiki section it changes.
   - **In an external tracker:** draft the ticket in the team's recorded
     conventions and show the draft. Create it through the team's tool
     only once the user confirms. Copy nothing into `features/`. If no
     tool reaches the tracker, give the user the draft to file.

## Safety

- One ticket is one bounded change to a concept: not the whole concept,
  and not one ticket per helper.
- Keep a ticket to a screen or two. Fill in no section for its own
  sake.
- Never write a criterion that asks code to make a judgement so that a
  test can check it. Such an outcome is proven by a `run`.
- `premise.md`, `architecture.md`, and `conventions.md` outrank the
  ticket being written. If it would contradict them, fix the ticket.
- Creating a ticket in a tracker is an outward action. Do it only on
  the user's confirmation, under the permissions their tool grants.
- Express uncertainty when intent is incomplete instead of inventing
  detail, consistent with `code::.github/copilot-instructions.md::§10`.
