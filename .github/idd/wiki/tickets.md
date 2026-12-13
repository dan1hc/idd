# Tickets

## Summary

A ticket is one bounded piece of work, agreed before it is built: what
done means and what is out of scope. It exists for the people who
coordinate and review through it, and is optional. A feature spec under
`.github/idd/features/` is a ticket kept in the repo, a stand-in for the
ticket a team would otherwise keep in a tracker. The wiki describes the
system; a ticket describes one change to it, and closes.

## Mental Model

Where tickets live is the team's choice, recorded in `conventions.md`
`Tickets`:

- **None.** Work is agreed in conversation and recorded by its commit.
  The default, and the right one for one person working with an agent.
- **In the repo.** A feature spec written from `features/_template.md`.
- **In an external tracker.** The tracker's ticket is the spec, read,
  drafted, and moved through the tool the team has connected, in the
  team's own conventions. Nothing is copied into `features/`; the key is
  cited in commits and in wiki Evidence. IDD names no tracker and ships
  no adapter: where no tool reaches it, the agent says so and asks.

A ticket, wherever it lives:

- **Is small.** A few outcomes a person would recognise, each naming its
  kind of proof, and what the change removes.
- **Is not maintained.** Work that changes shape gets a new ticket or a
  wiki change. A ticket revised again and again has become a concept,
  and the concept belongs in the wiki.
- **Closes.** What lasts (decisions, anchors into code) is folded into
  the wiki entry, whose Evidence gains one line naming the ticket and its
  last commit. A repo ticket is set to `closed` and moved to
  `features/closed/`, which is never loaded, swept, or anchored.
- **Owns nothing.** Tests belong to mechanisms and anchors to the wiki,
  so closing a ticket orphans neither.

`/idd-feature` opens a ticket from a wiki concept when the user asks, or
when `Tickets` says the work requires one, and never for every change by
default. Creating or moving an external ticket is an outward action,
taken only on the user's word.

## Anchors

- `code::.github/copilot-instructions.md::§5` — Tickets
- `code::.github/prompts/idd-feature.prompt.md` — `/idd-feature`, which opens one
- `code::.github/idd/features/_template.md` — the shape of a repo ticket
- `wiki::proof::mental-model` — the kinds of proof a ticket's outcomes name
- `wiki::wiki-first-workflow::mental-model` — where a ticket sits in the flow
- `wiki::brownfield-discovery::mental-model` — how an external tracker's conventions are learned

## Decisions

- **2026-05** — Feature files are many-to-one with wiki entries. Derive as
  many bounded files as the requested change needs, and order them for
  sequential LLM execution with explicit dependencies.
- **2026-12** — Replaced. A feature spec is a ticket: optional, small,
  unmaintained, and closed when done. Specs had become a second, larger
  description of the system. A downstream product under v6 wrote 141
  specs (54,354 lines) in a month; one reached 2,735 lines over 24
  commits, and none was retired until 41 were closed on one day. The
  owner, 2026-12-13: "spec is basically a stand-in for JIRA tickets (for
  enterprise teams)... so yes, some will still want that abstraction
  layer". So tickets stay, where a team wants them, and end.

## Evidence

- `.github/copilot-instructions.md` §5
- `.github/prompts/idd-feature.prompt.md`
- closed ticket `.github/idd/features/closed/09-idd-feature-prompt.md`, last commit `0e3b316`
- Downstream product under IDD v6, 2026-10-30 to 2026-12-02: its spec
  counts, lengths, and retirement dates as above.
