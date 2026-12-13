# Feature: [name]

> **Status**: `open` | `closed`

A ticket: one bounded piece of work, agreed before it is built. Keep it
to a screen or two. It is not maintained: if the work changes shape,
close it and open another, or change the wiki. See
`code::.github/copilot-instructions.md::§5`.

## What

[one or two sentences: the outcome, as the person asking would recognise it]

## Concept

`wiki::<topic>::<section>` — the wiki entry this work changes. If no
entry covers it, write the entry first.

## Premise

[one sentence: how this holds to `premise.md`. If it would change what
the premise says, stop: that is the user's to change.]

## Acceptance Criteria

Each criterion names its kind of proof
(`code::.github/copilot-instructions.md::§Proof`): `test` for what code
does, `run` for behaviour that is a judgement, `read` for prose.
Criteria are numbered in order (`ac-1` is the first). Mark `[x]` only
once it is proven.

- [ ] [outcome]
      Proof: `test` — [the mechanism's test file, and the test's name]
- [ ] [outcome]
      Proof: `run` — [what is run, and where its record is kept]

## Removes

[what this change deletes or replaces: code, tests, prose. If nothing,
say why.]

## Out Of Scope

- [item]

## Depends On

- [another ticket or an outside dependency; delete the section if none]

## Anchors

What this work touches, in the anchor grammar
(`code::.github/copilot-instructions.md::§8`). Folded into the wiki
entry when the ticket closes.

| Location | Type | Description |
|----------|------|-------------|
| `code::<path>::<symbol>` | source | example anchor row |
