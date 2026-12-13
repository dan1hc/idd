---
description: Brownfield discovery — seed the premise, architecture, conventions, and wiki entries from the user and existing repository evidence.
---

# /idd-discover

You are running the IDD brownfield discovery pass. This is an on-demand
command, not an automatic check. Use it when the user wants the
repository understood or decomposed into IDD artifacts for the first
time, or when a major refactor has invalidated existing artifacts.

Dispatch sub-agents for the initial scans (manifests, lint and CI
configs, representative source) and for drafting `architecture.md`
sections and seed wiki entries. Sub-agents return bounded summaries; the
main agent owns synthesis, conflict resolution, and the final writes to
artifact files. The main agent is the only writer.

## Procedure

1. Read manifests, formatter configs, lint configs, CI workflows,
   deployment descriptors, and representative source files.
2. Ask the user for the premise in their own words. Offer what the
   README and product docs say as a starting point, marked as a draft.
   Record nothing in `.github/idd/premise.md` the user has not approved.
3. Seed bounded wiki entries under `.github/idd/wiki/` for the durable
   concepts you discover (architecture patterns, integrations, runtime
   topology decisions). Each wiki entry follows `wiki/_template.md`.
4. Populate `.github/idd/conventions.md` with patterns that are actually
   visible in the repository.
   - Under `Budgets`, record what can be counted without running
     anything (how many tests there are, how long the files every
     session loads are) as measurements, and ask the user for the
     limits.
   - Under `Tickets`, record where the team's tickets live. If they are
     in an external tracker a connected tool can reach, read a sample of
     recent tickets and record the conventions you find — issue types,
     required fields, how criteria are worded, workflow states, how
     branches and commits cite a ticket — for the user to approve. If
     they are in the repo, list specs marked `complete` under an earlier
     contract as closed tickets to move on the user's go.
5. Populate `.github/idd/architecture.md` with the runtime and
   deployment reality: where the code runs, how it is built, what it
   integrates with, what topology and data stores it depends on.
6. Where the code contradicts the approved premise, record it as a
   defect in `learned.md` Notes and tell the user. Do not describe it
   as the design.
7. If evidence is ambiguous, record that ambiguity in `Open Questions`
   or `Evidence` instead of guessing.

## Safety

- Do not create one wiki entry per trivial helper.
- Do not execute project code, builds, tests, or deploy commands unless
  the user explicitly asks.
- Read a tracker only. Create, change, or move nothing in it during
  discovery.
- Treat source code as authoritative for what exists, never for what is
  right. Discovery describes what is already there; it does not invent
  intent, and the code is never the source of the premise.
- Express uncertainty explicitly when repository evidence is incomplete,
  consistent with `code::.github/copilot-instructions.md::§10`.
