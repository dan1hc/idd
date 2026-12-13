# Premise

## Premise

> Write applications, not source code.

> IDD is not a runtime wrapper around the model. IDD is the
> natural-language layer where applications are now authored, reviewed,
> and maintained.

IDD is a contract a model reads: Markdown kept in the repository, in
which a person and a model hold what a product is, what must stay true
of it, and what has been decided, so that the model can build and
maintain the code.

## Holds

- **IDD is Markdown a model reads, and nothing that runs.** It ships no
  runtime, gate, hook, compiled check, or attestation. "Deterministic
  correctness belongs in the runtime, not in gates bolted onto the
  intent layer."
- **It ships no adapter for a team's systems, and lists none as
  supported.** A team's own tools reach its tracker and its other
  systems. IDD says where things live and learns their conventions.
- **Installing never takes over a shared file.** What IDD adds to a
  file a team also owns stays inside its own markers.
- **Everything IDD has a team write has an exit.** Tickets close, rules
  retire, and over a budget the remedy is to delete.
- **No one is made to keep tickets, and a team that wants them has
  them.** "Spec is basically a stand-in for JIRA tickets (for
  enterprise teams)... so yes, some will still want that abstraction
  layer."
- **What every session loads stays small.** The contract is read at the
  start of every session in every repository that installs it.

## Evidence

- `README.md` — the two quotations under Premise, the owner's own.
- Commit `97df921`, 2026-09-29 — the first Hold's quotation, and the
  removal of versions 2 to 5's gates, hooks, and attestations.
- `install.sh`, `inject_idd_block` — the third Hold.
- The owner, 2026-12-13 — the fifth Hold's quotation, and approval of
  the second, fourth, and sixth.
- Assembled on 2026-12-13 from those words and decisions. The owner has
  not yet read it as one statement; until they do, the quotations are
  the premise and the rest is a reading of it.
