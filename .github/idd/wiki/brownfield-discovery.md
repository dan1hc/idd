# Brownfield Discovery

## Summary

Brownfield discovery is the IDD workflow for bringing an existing
repository under IDD. `/idd-discover` reads repository evidence first and
seeds `architecture.md`, `conventions.md`, and the wiki without asking
the user to restate what the repository already shows. What the code
cannot show, it asks: the premise, the budgets, and where tickets live.

## Mental Model

The repository describes what the system is: code, configs, docs, CI
files, and deployment descriptors. It never says what the system should
be. So discovery records facts from the code and asks the user for
intent.

- `architecture.md` records runtime and deployment reality.
- `conventions.md` records rules visible in the repository or chosen by
  the user, plus the `Budgets` the user sets and the `Tickets` section.
- Wiki entries record durable concepts, not every helper or file. What
  the code does is described as what exists, never as the design.
- `learned.md` stays reserved for explicit user-approved rules.
- `premise.md` is asked for in the user's own words. It is never inferred
  from the code, however consistent the code looks.

**External trackers.** Where the team keeps tickets in a tracker it has
connected a tool for, discovery reads a sample of recent tickets,
read-only, to learn how the team writes them: fields, states, how
outcomes and scope are phrased. It records those conventions under
`conventions.md` `Tickets` for the user to approve. It creates or moves
nothing in the tracker.

Sub-agents may scan broad surfaces and draft bounded summaries; the main
agent owns synthesis, conflicts, and final writes. Where the evidence is
ambiguous, the output records uncertainty instead of inventing intent.
Discovery opens no tickets.

## Anchors

- `code::.github/prompts/idd-discover.prompt.md` - `/idd-discover` command procedure
- `code::.github/copilot-instructions.md::§3` - Brownfield Discovery Workflow pointer
- `code::.github/copilot-instructions.md::§5` - Tickets, including external trackers
- `wiki::premise::summary` - why the premise is asked, not inferred
- `wiki::tickets::mental-model` - the three places tickets can live
- `wiki::budgets::summary` - the limits asked for
- `wiki::sub-agent-discovery::mental-model` - delegation model used during broad scans

## Decisions

- **2026-05** - Brownfield discovery describes existing repository facts
  and seeds concept context; it does not invent product intent or create
  feature files without a selected wiki concept.
- **2026-12** - Discovery asks for the premise, budgets, and where tickets
  live, and learns an external tracker's conventions from a read-only
  sample. Code shows what exists, not what was meant: a downstream
  product's wiki, written up from its code, had come to describe a
  defect as the design.

## Evidence

- `.github/prompts/idd-discover.prompt.md`
- `.github/copilot-instructions.md` §2, §3, §5, §10
- closed ticket `.github/idd/features/closed/07-idd-discover-prompt.md`, last commit `0e3b316`
- `.github/idd/wiki/sub-agent-discovery.md`
