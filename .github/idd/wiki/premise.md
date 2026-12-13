# Premise

## Summary

`.github/idd/premise.md` says, in the owner's words, what the product is
and what must stay true however much is built. It is second in the trust
order, below only the user's explicit instructions, and every change is
judged against it. It is never written from the code.

## Mental Model

The premise has three sections: `Premise` (what the product is, in the
owner's words), `Holds` (what must stay true), and `Evidence` (where and
when the owner said it).

Why it stands above everything else the agent reads:

- **Code is evidence of what exists, never of what is right.** Without a
  statement of intent the code is not measured against, the code becomes
  its own standard, and whatever was built is taken for the design.
- **A rule among many is not a premise.** Stated once among learned
  rules, the product's central idea carries the weight of any other row,
  and work that contradicts it passes every check.

How it is used:

- A change that contradicts the premise is stopped and raised with the
  user before anything is built.
- Nothing below it amends it. A learned rule, wiki entry, or ticket that
  contradicts it is wrong; code that contradicts it is the defect, and
  write-back records it rather than describing it.
- Where it is missing or unfilled, the agent says so once and asks for
  it in the user's own words. Work may go on without it. A guess is
  never presented as the premise.

## Anchors

- `code::.github/copilot-instructions.md::§1` — Read Order and trust order
- `code::.github/copilot-instructions.md::§2` — asking for a missing premise
- `code::.github/copilot-instructions.md::§6` — step 1, checking a change against it
- `code::.github/prompts/idd-init.prompt.md` — asks for it on a new repository
- `code::.github/prompts/idd-discover.prompt.md` — asks for it on an existing one
- `wiki::three-layer-model::mental-model` — the premise as the intent layer
- `wiki::write-back-protocol::mental-model` — why write-back never rewrites it

## Decisions

- **2026-12** — The premise is its own artifact, second in the trust
  order. A downstream product built under v6 had its premise on record
  from the first day as one learned rule among 33. In a month it wrote
  141 specs, and the owner then judged about 40,000 lines built to their
  criteria to be the defect, because they made decisions the premise gave
  to a model. Nothing in the workflow had measured the work against that
  rule, and write-back had rewritten the wiki to describe the defective
  code as the design.

## Evidence

- `.github/copilot-instructions.md` §0, §1, §2, §6
- Downstream product under IDD v6, 2026-10-30 to 2026-12-02: its
  `learned.md`, wiki history, and the owner's judgement of 2026-12-02.
