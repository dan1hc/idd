# Greenfield Bootstrap

## Summary

Greenfield bootstrap is the IDD workflow for starting a new or mostly
empty repository. `/idd-init` interviews the user and writes the
premise, architecture, conventions, and wiki entries those answers
justify, and nothing more. It sets up the concepts work will be judged
against, not a plan of work.

## Mental Model

A greenfield repository has little or no source evidence, so the user's
answers are the evidence. The agent asks for:

- **The premise,** in the user's own words: what the product is and what
  must stay true however much is built. It is written down as said, not
  improved, and never guessed.
- The system name, major surfaces, runtime and deployment constraints,
  integrations, and the first concept the user wants to build.
- **Budgets:** how long the test suite may take, what one test may cost,
  and how long the always-loaded files, a wiki entry, and a ticket may
  be.
- **Where tickets live:** none, in the repo, or in an external tracker.

What gets written:

- `premise.md` from the user's words.
- `architecture.md` with known runtime, deployment, integration, and
  data-store constraints.
- `conventions.md` with only rules the user chooses, plus `Budgets` and
  `Tickets`.
- Wiki entries only for durable concepts the user names.
- Unknowns as open questions, not framework boilerplate.

Once the first concept exists, work proceeds wiki-first. A ticket is
opened with `/idd-feature` when the user asks or `Tickets` requires
one.

## Anchors

- `code::.github/prompts/idd-init.prompt.md` - `/idd-init` command procedure
- `code::.github/copilot-instructions.md::§4` - Greenfield Workflow pointer
- `code::.github/copilot-instructions.md::§2` - Bootstrap Rules
- `wiki::premise::summary` - what is asked first
- `wiki::budgets::summary` - the limits recorded at bootstrap
- `wiki::tickets::mental-model` - the three places tickets can live
- `wiki::sub-agent-discovery::mental-model` - optional delegation model for non-trivial drafting

## Decisions

- **2026-05** - Greenfield bootstrap asks the user for missing intent and
  writes only evidence-backed artifacts. It must not pre-populate the wiki
  or conventions with generic framework boilerplate.
- **2026-12** - Bootstrap asks for the premise, the budgets, and where
  tickets live, and no longer hands off to a sequence of feature files.

## Evidence

- `.github/prompts/idd-init.prompt.md`
- `.github/copilot-instructions.md` §2, §4
- closed ticket `.github/idd/features/closed/08-idd-init-prompt.md`, last commit `0e3b316`
- `.github/idd/wiki/sub-agent-discovery.md`
