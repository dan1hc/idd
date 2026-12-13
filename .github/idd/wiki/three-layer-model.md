# Three-Layer Artifact Model

## Summary

IDD organizes what an agent needs into three layers: the **premise**,
which says in the owner's words what the product is and what must stay
true; the **wiki**, which describes the system's durable concepts and
decisions; and **source code**, which is what exists. Intent flows down
from the premise through the wiki to code. Facts about what exists flow
back up from code to the wiki. Neither direction makes code right.

## Mental Model

| Layer | Artifact | Role | Changed by |
|---|---|---|---|
| Intent | `.github/idd/premise.md` | What the product is and what must hold | The user only |
| Domain knowledge | `.github/idd/wiki/*.md` | Concepts, mental models, decisions | Edited first when a concept changes; facts reconciled against code |
| What exists | source code | What is built | Changes that hold to the layers above |

Code is the fixed point for **facts**: names, anchors, and descriptions
of what exists are corrected to match it. It is never the standard of
what is **right**. Where code contradicts the premise, a learned rule,
or a wiki Decision, the code is the defect, and it is recorded as one
rather than written up as the design.

A ticket is not a layer. It is one bounded piece of work, optional, and
it closes; what lasts from it is folded into the wiki. `architecture.md`,
`conventions.md`, and `learned.md` sit beside the layers as constraints
on implementation: runtime reality, the organization's rules, and the
user's approved rules.

## Anchors

- `code::.github/copilot-instructions.md::§0` — Artifact Set
- `code::.github/copilot-instructions.md::§1` — trust order, and code as evidence
- `wiki::premise::summary` — the intent layer
- `wiki::tickets::summary` — why a ticket is not a layer
- `wiki::anchor-grammar::summary` — how the layers link
- `wiki::write-back-protocol::summary` — how facts flow back from code

## Decisions

- **2026-12** — The layers are premise, wiki, and source code, and code
  is evidence of what exists, not of what is right. Until v6 the layers
  were wiki, feature specs, and source code, with source code "the only
  layer that cannot be wrong by definition". Treating
  code as unable to be wrong let write-back rewrite a downstream
  product's wiki to describe defective code as the design. Feature specs
  became tickets, which close and so are not a layer.

## Evidence

- `.github/copilot-instructions.md` §0, §1, §5
- closed ticket `.github/idd/features/closed/02-wiki-layer-bootstrap.md`, last commit `0e3b316`
- Downstream product under IDD v6, 2026-10-30 to 2026-12-02: its wiki
  history.
