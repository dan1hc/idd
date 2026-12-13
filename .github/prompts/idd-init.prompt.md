---
description: Greenfield bootstrap — interview the user and write the premise, architecture, conventions, and first wiki entries.
---

# /idd-init

You are running the IDD greenfield bootstrap. This is an on-demand
command, not an automatic check. Use it when the user is starting from
an empty or mostly empty repository and needs the IDD artifact set
populated for the first time.

For any non-trivial drafting, dispatch sub-agents using the same pattern
as `/idd-discover`; the main agent synthesizes and writes.

## Procedure

1. Ask the user for the premise in their own words: what this is, who
   it is for, and what must stay true however much is built. Write
   `.github/idd/premise.md` from those words, quoted and dated. Do not
   improve them, and do not fill a gap with a guess.
2. Ask the user for the system name, major surfaces, runtime and
   deployment constraints, integrations, and the first thing to build.
3. Write `.github/idd/architecture.md` from those answers — runtime
   environment, deployment targets, integrations, data stores, open
   questions.
4. Write `.github/idd/conventions.md` only for rules the user has chosen
   or that the repository already establishes. Do not invent style.
   Ask for, and record:
   - under `Budgets`: how long the whole test suite may take on one
     machine, what one test may cost, and how long the files every
     session loads may be. Leave blank what the user has not decided.
   - under `Tickets`: whether the team uses no tickets, tickets in the
     repo, or an external tracker, and when a ticket is required.
5. Seed wiki entries only for durable concepts the user has named. Do
   not pre-populate the wiki with framework boilerplate.
6. If the team uses tickets, suggest the user run `/idd-feature` for
   the first one. Otherwise the first change is built from the
   conversation.

## Safety

- The premise is the user's. Never write it from the code, a template,
  or your own judgement of what the product should be.
- Ask follow-up questions when intent is missing. Do not invent context
  to make the files look complete.
- Express uncertainty explicitly when the user has not yet decided
  something, consistent with `code::.github/copilot-instructions.md::§10`.
