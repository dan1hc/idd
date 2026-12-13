# IDD: Intent-Driven Development

[![North Star: Premise → Wiki → Build → Proof](https://img.shields.io/badge/North%20Star-Premise%20%E2%86%92%20Wiki%20%E2%86%92%20Build%20%E2%86%92%20Proof-0f766e?style=for-the-badge)](#north-star)
[![Interface: Copilot Chat](https://img.shields.io/badge/Interface-Copilot%20Chat-1d4ed8?style=for-the-badge)](#use-it-in-chat)
[![Artifacts: Markdown First](https://img.shields.io/badge/Artifacts-Markdown%20First-d97706?style=for-the-badge)](#artifact-model)
[![Paradigm: IaC for Software Intent](https://img.shields.io/badge/Paradigm-IaC%20for%20Software%20Intent-b91c1c?style=for-the-badge)](#why-this-matters)
[![License: LGPL-3.0](https://img.shields.io/badge/License-LGPL--3.0-111827?style=for-the-badge)](#license)

Write applications, not source code.

IDD is a repo-native contract for describing software in natural language.
You and Copilot maintain the intent — a premise in your own words, a
wiki of concepts, architecture, conventions, learned rules — and the
model maintains the code. It is dramatically more productive than
hand-writing every line, and it gets better every time the model does.

> IDD is not a runtime wrapper around the model.
>
> IDD is the natural-language layer where applications are now authored,
> reviewed, and maintained. Source code becomes a compiled artifact of
> the intent stored in the repo.

## North Star

Intent in IDD flows in one direction: **premise → wiki → build → proof →
write-back**.

- The premise says, in your own words, what the product is and what must
  stay true however much is built. Every change is judged against it.
  Copilot never writes it from the code.
- You and Copilot think in the wiki. A concept, subsystem, or feature is
  fleshed out as one or more wiki entries before any code is written.
- Copilot builds the change, preferring the one that removes code, tests,
  or prose to the one that adds.
- Each outcome is proven by its kind of proof: a test for what code does,
  a kept run for behaviour that is a judgement, a read for prose.
- Write-back corrects names and anchors to match the code. It never
  makes code right: code that contradicts the premise is recorded as a
  defect.
- A ticket is optional, for teams that coordinate and review through
  one.
- Later maintenance starts from the same premise and wiki, not from
  guesswork.

This is for software intent what IaC was for infrastructure: a durable,
reviewable, executable layer that compounds as the tooling gets better.

## Why IDD Exists

Hand-writing source code is the slow path. Asking a fresh chat to
regenerate it every session is the brittle path. IDD is the path where
the application lives as maintained intent and the model keeps the code
in sync.

| Hand-written code | Cold AI chat | With IDD |
|---|---|---|
| Intent only lives in the author's head | Intent only lives in the transient prompt | Intent lives in versioned Markdown the team owns |
| Maintenance means re-reading source | Maintenance restarts from zero context | Maintenance starts from the premise and the wiki |
| Refactors break unwritten assumptions | Refactors break what the chat forgot | Refactors update intent first; code follows |
| Productivity capped by typing speed | Productivity capped by re-explaining context | Productivity capped by how fast you can think clearly |

## How IDD Works

```mermaid
flowchart LR
    install["Install IDD"] --> contract[".github/copilot-instructions.md"]
    install --> context["Architecture / Conventions / Learned"]
    owner["Your own words"] --> premise["Premise"]
    premise --> wiki["Wiki entries (concept layer)"]
    chat["Copilot Chat"] --> wiki
    context --> wiki
    ticket["Ticket (optional)"] -.-> code
    wiki --> code["Build: implement / maintain source code"]
    contract --> code
    code --> proof["Proof: test / run / read"]
    proof --> writeback["Write-back: facts follow source"]
    writeback --> wiki
```

The premise is the fixed point, and the wiki is where new intent enters
the system. You and Copilot work a concept into one or more wiki entries
first; Copilot then builds and proves the change, with or without a
ticket. The three anchor forms IDD uses to link these layers are:

- `code::<path>::<symbol>` for stable code or Markdown anchors
- `feature::<feature-id>::ac-N` for numbered acceptance criteria in an open repo ticket
- `wiki::<topic>::<section>` for sections inside wiki entries

Discovery and large sweeps are dispatched to read-only sub-agents; the main
agent is the only writer. After every code-changing task, a write-back pass
repairs anchors and prose so docs match the code, and records code that
contradicts the premise as a defect.

Four user-initiated slash commands drive the workflow:

- `/idd-discover` — brownfield: ask for the premise, then seed architecture, conventions, and wiki entries from existing code, and learn the team's ticket conventions.
- `/idd-init` — greenfield: interview the user, premise first, and write the first artifacts.
- `/idd-feature` — open a ticket, where the team works with tickets.
- `/idd-lint` — repo-wide sweep for drift, duplicates, orphans, and broken anchors; it also reports on the premise, open and closeable tickets, learned rules that could retire, budgets, and where fixes pile up in the history.

The repository contract stays stable while the models improve. That is the
durable part of the design: the better the model gets, the more value it can
extract from the same artifact set, and the faster teams can iterate on
applications without rebuilding context from scratch.

## Why It Scales

1. The operating rules live in the repo, not in a shell wrapper.
2. The premise is stated once and the wiki captures concepts once; every change is judged against them.
3. Each task can refresh repository memory instead of letting it decay.
4. New model generations can read the same files with better judgment,
   synthesis, and consistency review.
5. The repository becomes compounding engineering infrastructure rather than disposable chat state.

## Why This Matters

This is not just a better prompting workflow. It is a change in what a
software engineer's day-to-day artifact is.

- The unit of work moves up the stack: from lines of code to a premise
  and wiki entries written in plain English.
- IaC made infrastructure declarative, reviewable, and automatable. IDD does the same for application logic.
- Teams ship product faster because the agent starts from maintained
  intent instead of cold-start rediscovery, and humans review meaning
  instead of syntax.
- Each new LLM generation extracts more value from the same repository
  memory — the natural-language artifacts don't need to change for the
  output to improve.
- Initial implementation and later maintenance run through the same
  premise and wiki, so velocity does not collapse after the
  greenfield burst.
- The repository becomes a durable substrate for human and agent
  collaboration. That is why this is a paradigm shift, not a tooling
  layer.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/dan1hc/idd/main/install.sh | bash
```

The installer:

- creates `.github/idd/`
- downloads the contract, the ticket and wiki templates, and the four slash-command prompts
- scaffolds the top-level IDD artifacts, `premise.md` among them, if they do not exist yet
- injects the operating contract into `.cursorrules` and `CLAUDE.md` between `<!-- idd:begin -->`/`<!-- idd:end -->` markers, preserving anything else you keep in those files (a pre-marker full copy is upgraded to a fenced block in place)

| Tool | Reads from |
|------|-----------|
| Cursor | `.cursorrules` |
| Claude Code | `CLAUDE.md` |
| GitHub Copilot | `.github/copilot-instructions.md` |

## Artifact Model

IDD uses Markdown-first context files the team owns and edits.

| File | Purpose |
|---|---|
| `.github/copilot-instructions.md` | Canonical operating contract for Copilot Chat |
| `.github/idd/premise.md` | What the product is and what must stay true, in the owner's own words; second only to explicit instructions, and never written from the code |
| `.github/idd/architecture.md` | System shape, runtime topology, integrations, and open questions |
| `.github/idd/conventions.md` | Code style, boundaries, library patterns, component placement, where tickets live, and the owner's budgets |
| `.github/idd/wiki/*.md` | Durable concept map: bounded entries that hold the anchors into code |
| `.github/idd/learned.md` | Explicit user-approved rules that override discovered conventions |
| `.github/idd/features/*.md` | Open tickets, where the team keeps its tickets in the repo; closed ones move to `features/closed/` |
| `.github/prompts/idd-discover.prompt.md` | On-demand `/idd-discover` command for brownfield discovery |
| `.github/prompts/idd-init.prompt.md` | On-demand `/idd-init` command for greenfield bootstrap |
| `.github/prompts/idd-feature.prompt.md` | On-demand `/idd-feature` command to open a ticket |
| `.github/prompts/idd-lint.prompt.md` | On-demand `/idd-lint` command for repo-wide sweeps: drift, duplicates, orphans, broken anchors, tickets, rules, and budgets |

## Tickets

A ticket is one bounded piece of work, agreed before it is built: what
done means, and what is out of scope. It is the kind of ticket a team
keeps in an issue tracker, for teams that coordinate and review through
one. It is not where the system is described (that is the wiki) and not
how work is proven.

Tickets are optional. `conventions.md` records where they live:

- **None** — the default, for one person working with an agent. Work is
  agreed in conversation and recorded by its commit.
- **In the repo** — a ticket is a feature spec under `.github/idd/features/`.
- **In an external tracker** — the ticket in the tracker is the spec,
  reached through the team's own tool. IDD names no tracker and ships no
  adapter; `/idd-discover` learns the team's conventions by reading a
  sample of tickets.

A ticket is small, is not maintained, and closes. When its work is done,
what lasts is folded into the wiki, and a repo ticket moves to
`.github/idd/features/closed/`.

## Installed Footprint

```text
.github/
├── copilot-instructions.md
├── prompts/
│   ├── idd-discover.prompt.md
│   ├── idd-init.prompt.md
│   ├── idd-feature.prompt.md
│   └── idd-lint.prompt.md
└── idd/
    ├── premise.md
    ├── architecture.md
    ├── conventions.md
    ├── learned.md
    ├── wiki/
    │   ├── _template.md
    │   └── *.md
    └── features/
        ├── _template.md
        └── *.md
```

## License

[LGPL](LICENSE)

