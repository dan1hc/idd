# Anchor Grammar

## Summary

Anchors are how IDD artifacts point at code and at each other. There is
one grammar of three forms, and every cross-artifact reference uses it.
Inbound edges are never stored; they are derived on demand by
`/idd-lint` or a sub-agent scan.

## Mental Model

Three anchor forms:

- `code::<path>::<symbol>` — points at a stable source symbol (function,
  class, method, exported name). For Markdown contract files, the
  "symbol" is a section, written `§6` or `§Proof`.
- `feature::<feature-id>::ac-N` — points at acceptance criterion N of an
  open repo ticket, and only while it is open.
- `wiki::<topic>::<section>` — points at a section of a wiki entry.

Rules:

1. **Code carries no anchors.** It is the fixed point for where a thing
   is, not for whether it is right.
2. **Outbound only.** Artifacts do not maintain `Backlinks` tables.
   Persisting the inverse map would duplicate information and create a
   second drift surface.
3. **Name things, do not point at lines.** Line-range anchors
   (`path#L120-L142`) are disallowed by default. They are permitted only
   with an explicit `TODO: anchor` note and are surfaced by `/idd-lint`.
4. **Anchors must resolve.** If an anchor cannot be repaired during
   write-back, it becomes a note in `learned.md` and is reconciled later
   by `/idd-lint` — never silently deleted.
5. **The wiki keeps the anchors that last.** When a ticket closes, what
   the wiki cited from it is folded into the wiki and the ticket is named
   in plain text in Evidence. A ticket in an external tracker is cited by
   its key, never as an anchor. Closed tickets are never anchored.

The wiki's anchors are how later work finds the code a concept lives in;
the commit that changed the code says why.

## Decisions

- **2026-05** — Backlinks tables dropped. Inbound edges are a derived
  view; storing them was pure write-amplification with no information
  gain.
- **2026-05** — Line-range anchors discouraged to force naming and to
  keep anchors stable across refactors.
- **2026-12** — The feature glossary is gone. Anchors that last belong to
  the wiki, because tickets close; a feature anchor is a short-lived
  pointer into open work.

## Anchors

- `code::.github/copilot-instructions.md::§8` — Anchors
- `wiki::three-layer-model::summary` — the layers anchors connect
- `wiki::tickets::mental-model` — why ticket anchors are short-lived
- `wiki::write-back-protocol::summary` — where anchor repair happens
- `wiki::lint-and-consolidation::summary` — where inbound edges are materialized

## Evidence

- `.github/copilot-instructions.md` §8
- `.github/prompts/idd-lint.prompt.md`
- closed ticket `.github/idd/features/closed/03-anchor-grammar.md`, last commit `0e3b316`
