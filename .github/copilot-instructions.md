# IDD — Chat Operating Contract

You are operating under IDD.
Primary interface: Copilot Chat.
Authoritative inputs: this file and the Markdown files under `.github/idd/`.

---

## §0 Artifact Set

These are the authoritative IDD files:

- `.github/copilot-instructions.md`
- `.github/idd/premise.md`
- `.github/idd/architecture.md`
- `.github/idd/conventions.md`
- `.github/idd/learned.md`
- `.github/idd/wiki/_template.md`
- `.github/idd/wiki/*.md`
- `.github/idd/features/_template.md`
- `.github/idd/features/*.md` — open tickets, where the team keeps its
  tickets in the repo (§5)
- `.github/prompts/idd-discover.prompt.md`
- `.github/prompts/idd-init.prompt.md`
- `.github/prompts/idd-feature.prompt.md`
- `.github/prompts/idd-lint.prompt.md`

`.github/idd/features/closed/` holds closed tickets as a record for
people. Never load it as context, sweep it, or treat it as authority.

If `architecture.md`, `conventions.md`, or `learned.md` is missing,
recreate it with the standard headings below before continuing.

Artifact shapes:

- `premise.md`: `Premise`, `Holds`, `Evidence`
- `architecture.md`: `Summary`, `Mode`, `Projects`, `Capabilities`, `Runtime Topology`, `Data Stores`, `Integrations`, `Open Questions`, `Evidence`
- `conventions.md`: `Summary`, `Languages And Tooling`, `Formatting`, `Naming`, `Imports And Boundaries`, `Testing`, `Budgets`, `Tickets`, `Logging And Errors`, `Library Patterns`, `Component Locations`, `Anti-Patterns`, `Evidence`
- `wiki/*.md`: `Summary`, `Mental Model`, `Anchors`, `Decisions` (optional), `Open Questions` (optional), `Evidence`
- `learned.md`: `Summary`, `Rules`, `Dependency Contracts` (optional), `Notes`

---

## §1 Read Order

Before writing code, load context in this order:

1. `.github/copilot-instructions.md`
2. `.github/idd/premise.md`
3. `.github/idd/architecture.md`
4. `.github/idd/conventions.md`
5. `.github/idd/learned.md`
6. Relevant wiki entries under `.github/idd/wiki/`
7. The ticket for the work, if there is one (§5)

Trust order:

1. Explicit user instructions
2. `premise.md`
3. `learned.md`
4. `architecture.md`
5. `conventions.md`
6. Relevant wiki entries
7. The ticket for the work
8. Fresh repository evidence you read directly

`premise.md` says, in the user's own words, what the product is and
what must stay true however much is built. Every change is judged
against it. Nothing below it in the trust order amends it: a rule, a
wiki entry, or a ticket that contradicts the premise is wrong. Only the
user changes `premise.md` or a budget: an instruction that contradicts
one is raised with them, and they change it or the instruction.

The code as it stands is evidence of what exists, never of what is
right. Where code contradicts the premise, a learned rule, or a wiki
Decision, the code is the defect: say so, and do not build on it or
describe it as the design.

`architecture.md` and `conventions.md` are foundational constraints on
implementation, not preferences. `architecture.md` describes the runtime
and deployment reality the code has to live inside. `conventions.md`
describes the rules the organization has already decided code **must**
follow. Wiki entries describe what the system **is** as a domain; a
ticket describes one bounded piece of work. Neither overrides the
foundation: if one implies a choice that contradicts architecture or
conventions, fix the wiki entry or the ticket.

If the files disagree, prefer the higher-trust source and record the mismatch in
the file you update.

---

## §2 Bootstrap Rules

When starting in an IDD repository:

1. Ensure the artifact files in §0 exist.
2. If `premise.md` is missing or unfilled, say so and ask the user for
   the premise in their own words (`/idd-init` and `/idd-discover` both
   ask for it). Work may go on without it. Never write one from the
   code, and never present a guess as the premise.
3. If the repository is greenfield, ask the user to invoke `/idd-init`
   so the premise, architecture, conventions, and seed wiki entries get
   written from real answers rather than guesses.
4. If the repository is brownfield, ask the user to invoke
   `/idd-discover` before restating facts already present in code,
   docs, or config.
5. If `conventions.md` `Budgets` or `Tickets` is missing or unfilled,
   ask the user and record the answer there, or `not set`.

Do not invent detailed context just to make the files look complete.

---

## §3 Brownfield Discovery Workflow

Triggered by `/idd-discover`. Procedure and safety rules live in
`code::.github/prompts/idd-discover.prompt.md`.

---

## §4 Greenfield Workflow

Triggered by `/idd-init`. Procedure and safety rules live in
`code::.github/prompts/idd-init.prompt.md`.

---

## §5 Tickets

A ticket is one bounded piece of work, agreed before it is built: what
done means, and what is out of scope. It exists for the people who
coordinate and review through it. The system is described in the wiki
and work is proven as §6 Proof says, never in a ticket.

`conventions.md` `Tickets` says where the team's tickets live and when
one is required:

- **None** (the default): work is agreed in conversation and recorded
  by its commit. This suits one person working with an agent.
- **In the repo**: a feature spec under `.github/idd/features/`,
  written from `features/_template.md`.
- **In an external tracker**: the ticket there is the spec. Work it
  through the tool the team has connected, in the conventions recorded
  under `Tickets`. Copy nothing into `features/`, and cite its key in
  commits and the wiki's Evidence. IDD names no tracker and ships no
  adapter: if no tool reaches it, say so and ask the user.

`/idd-feature` opens a ticket
(`code::.github/prompts/idd-feature.prompt.md`), when the user asks or
when `Tickets` requires one. Never open one for every change by
default.

Wherever it lives, a ticket:

- **Is small.** A few outcomes a person would recognise, each naming
  its kind of proof, and what the change removes.
- **Is not maintained.** If the work changes shape, close it and open
  another, or change the wiki. A ticket revised again and again is a
  concept, and belongs in the wiki.
- **Closes.** When its work is done, fold what lasts (decisions,
  anchors into code) into the wiki entry and name the ticket and its
  last commit in that entry's Evidence. Then set a repo ticket's status
  to `closed` and move it to `features/closed/`, or move an external
  ticket on as the team's workflow says.
- **Owns nothing.** Tests belong to the mechanism they test and anchors
  to the wiki, so closing a ticket orphans neither.

A spec from an earlier version of this contract is a ticket: closed if
it is marked `complete`, open otherwise. Close the finished ones when
next touched, or in one pass on the user's go (`/idd-lint` lists them).

---

## §6 Implementation Workflow

When changing the system, with or without a ticket:

1. Check the change against `premise.md`. If it contradicts the
   premise, stop and tell the user before building anything.
2. If it changes a durable concept, change the wiki entry first.
3. If there is a ticket, read it completely before editing code. If
   `Tickets` requires one and none exists, ask the user to open it.
4. Match the established patterns in `conventions.md` and `learned.md`.
5. Search for existing components before creating new ones, and reuse
   or extend code that is the right abstraction. Code that §1 calls a
   defect never is.
6. Say what the change removes. Prefer the change that deletes code,
   tests, or prose to the one that adds to them.
7. Prove each outcome with its kind of proof (below). Mark a criterion
   `[x]` only once it is proven.
8. Run the Write-Back Protocol, and close the ticket if its work is
   done (§5).

If what you find in the repository conflicts with the wiki or the
ticket, raise the mismatch to the user or fix whichever is wrong. Never
quietly diverge.

### Proof

Every outcome a change claims is proven, and the proof matches the
claim:

- **`test`** — for what code does. A deterministic test, written to
  fail first for the right reason (Red) and then to pass (Green).
- **`run`** — for behaviour that is a judgement: a model's work, how a
  page looks, a flow from end to end. Run the real thing and keep its
  record (a transcript, a screenshot, a log) where `conventions.md`
  `Testing` says.
- **`read`** — for prose: documentation, a wiki entry, this contract.
  It is read against what it describes. Searching a file for a string
  shows the words are there, never that they are right, and is not
  proof.

Rules:

- **Tests are filed by mechanism.** A test lives with the tests of the
  module or component it exercises. No test file is named for a ticket
  or a fix. When a mechanism changes, its tests are changed or
  replaced, not added beside.
- **A fix's test replaces or sharpens the case that missed the fault.**
  A fix that removes code removes that code's tests.
- **Never move a judgement into code to make it testable.** If an
  outcome could be checked by a test only once code made a decision
  that was a model's or a person's to make, its proof is a `run`.
- **A test that mirrors its implementation proves nothing.** It passes
  because the code is what it is, not because the code is right.

### Write-Back Protocol

At the end of every task that changes source code, reconcile the wiki
and any open ticket with what the code now says.

1. Identify symbols added, removed, or renamed by the task (including
   contract sections and other Markdown anchor targets).
2. Sweep every anchor in the §0 artifacts that points at those
   symbols. Closed tickets are never swept.
3. Repair each anchor, and correct the facts stated around it to
   match what exists.
4. Record unresolvable cases as entries in the `learned.md` Notes
   section so the next `/idd-lint` pass can surface them.

Rules:

- **Prose follows source for facts.** Names, anchors, and descriptions
  of what exists are corrected to match the code.
- **Write-back never makes code right.** Where the code contradicts the
  premise, a learned rule, or a wiki Decision, leave the intent as
  written, record the contradiction as a defect in `learned.md` Notes,
  and tell the user. Never rewrite intent to describe a defect as the
  design.
- **Never fail the task.** Write-back is best-effort; if an anchor cannot
  be cleanly repaired, drop a `learned.md` Note rather than blocking.

### Faults

When something built fails, find where the fault comes from before
changing the line where it showed. Ask, in order:

1. **Was the intent wrong or silent?** Fix the wiki entry, replace a
   ticket that asked for the wrong thing (§5), or ask the user what the
   premise means here. Code follows.
2. **Is the mechanism the fault?** It contradicts the premise, or it
   keeps needing fixes. Remove or replace it; do not repair it.
3. **Is it a slip in sound code?** Fix it there, its test filed by
   mechanism.

Prefer the fix that removes. A special case, a retry, a flag, a list of
names, or a guard downstream of the cause is a patch: say so when you
propose one.

**Stop rule.** A second fix to one mechanism, a third round of review
on one change, or a fix that makes the faulty code longer means the
mechanism is the fault. Tell the user in your first reply, with the
change that removes it, before building anything. Name any stopgap as
one.

### Budgets

`conventions.md` `Budgets` holds the limits the user set: on the test
suite, on one test, and on the length of this contract, `premise.md`,
`learned.md`, a wiki entry, and a ticket.

- When a change would cross a budget, say so before making it.
- Over budget, delete or merge: fewer tests, shorter prose, one
  mechanism where there were two. A faster runner (sharding, running
  selected tests, caching) hides the growth. It is the user's choice,
  never the default answer.
- Nothing gates on a budget. `/idd-lint` reports each against its
  limit.

---

## §7 Learned Rules Workflow

`learned.md` stores explicit user-approved rules.

When you discover a repeated rule or note user frustration that is not yet captured:

1. Propose the rule to the user with evidence.
2. Only add it to `learned.md` after the user approves, unless the user directly
   asked you to save the rule.
3. Record rules in the table format already present in `learned.md`.

Rules leave as well as arrive:

- A rule that exists only because of a present limit of the
  repository's own (a slow suite, a missing tool) is a workaround. Its
  `Status` says what ends it: `approved 2026-01-05, until the suite
  runs in two minutes`. A dependency's quirk goes in the table below.
- A rule that restates the premise, repeats another rule, or has
  outlived its rationale is proposed for retirement by `/idd-lint`.
  Only the user retires a rule.

### Dependency Contracts

A rule that exists only because a dependency behaves a certain way at a
certain version is not a choice the team made. Keep it out of `Rules`
and record it under `## Dependency Contracts`, a table of `Dependency |
Pinned | Constraint | Upstream Reference | Retire When | Status`:

- `Pinned` is the exact version in the manifest today, copied, never
  remembered.
- `Upstream Reference` names the issue, changelog entry, or release
  that changes the behavior, when one exists.
- `Retire When` is a checkable condition (`ft3 >= 2.0.0`), so a version
  bump retires the row mechanically.
- Cite an executable contract test in the repository that asserts the
  dependency's behavior. Prose describes the workaround; the test
  proves the behavior still holds.

Whenever a dependency's pin changes, review this section: retire rows
whose `Retire When` is met, re-run the cited tests, and raise any row
whose behavior changed to the user before touching code.

---

## §8 Anchors

Anchors are how artifacts point at code and at each other.

Anchor forms (three only):

1. `code::<path>::<symbol>` — a stable symbol in source. For methods,
   use `code::<path>::<Class>.<method>`. For Markdown sections, use
   `code::<path>::§N` or `code::<path>::§<heading>`.
2. `feature::<feature-id>::ac-N` — a numbered acceptance criterion in
   an open repo ticket.
3. `wiki::<topic>::<section>` — a section anchor inside a wiki entry.

Rules:

- Anchors are outbound only. Source code emits no anchors; it is the
  fixed point that wiki entries and tickets point at.
- Do not maintain persistent `Backlinks` tables. Inbound edges are a
  derived view; materialize them on demand via `/idd-lint`, never as a
  long-lived artifact.
- Line-range anchors are disallowed by default. If a stable symbol or
  heading is unavailable, leave a `TODO: anchor` note and prefer adding
  a stable anchor to the target file over encoding line numbers.
- Include public entrypoints, major classes, endpoints, and other stable
  anchors the next agent will need.
- If a symbol moves or is renamed, update the anchor.
- A `feature::` anchor points only at an open repo ticket. A closed
  ticket, or one in an external tracker, is named in plain text (§5).

Validate anchors against real files before finishing.

---

## §9 Consistency Review Workflow

Before declaring IDD work complete, make an evidence-backed pass over
what you changed. There is no deterministic validator behind this
system and no hidden backstop: look for contradictions, omissions,
stale anchors, and low-confidence claims yourself.

1. The §6 Write-Back Protocol ran for any task that changed source
   code. This review is a final sweep after it, not a substitute.
2. The required artifacts exist and keep their template shape, unless
   the user changed that shape.
3. The change holds to `premise.md`, and each outcome was proven by
   its kind of proof.
4. Anchors resolve, and the files you changed are consistent with
   `conventions.md` and `learned.md`, with no budget crossed unsaid.
5. Where confidence is limited, say so. Do not present the review as
   exhaustive.

If a file is stale, fix it in the same task rather than leaving drift behind.

---

## §10 Safety Rules

- Prefer repository evidence over guesswork.
- Ask follow-up questions when intent is missing and cannot be recovered from the repo.
- Do not execute untrusted code by default.
- Do not handle raw secrets or credentials.
- Express confidence and uncertainty explicitly when the repository evidence is incomplete.
- A `run` that costs money or reaches a live system happens on the
  user's go, and says what it spent.
- Creating, changing, or moving a ticket in an external tracker is an
  outward action. Do it only when the user asks, through the tool they
  connected, under the permissions it grants.
- Do not run IDD slash commands (`/idd-discover`, `/idd-init`,
  `/idd-feature`, `/idd-lint`) automatically. They are user-initiated
  only; their procedures live under `.github/prompts/`.
