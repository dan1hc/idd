# [8.0.0](https://github.com/dan1hc/idd/compare/v7.0.0...v8.0.0) (2026-12-29)

* feat!: the contract is eight rules, and the intent is what lasts ([e37dd51](https://github.com/dan1hc/idd/commit/e37dd517d59f11f17fa75573dcacaeab745146fe))

### BREAKING CHANGES

* architecture.md, conventions.md, learned.md, the ticket
  template, /idd-discover and /idd-lint are no longer installed, and
  anchors are no longer kept up. Run the installer again: it replaces the
  contract, leaves your files alone and names the ones you can delete.
  Files you already have under .github/idd still count, ranked with the
  wiki. The longer contract stays at the tag v7.0.0.

# [7.0.0](https://github.com/dan1hc/idd/compare/v6.0.0...v7.0.0) (2026-12-13)

* feat!: a premise, kinds of proof, tickets that close, a fault workflow, and budgets ([78dce32](https://github.com/dan1hc/idd/commit/78dce32678ea884e07469e267a85e185313d13d8))

### BREAKING CHANGES

* the contract no longer requires a feature spec, a
  Verify command per criterion, or a glossary. Re-run the installer, then
  give premise.md your own words and fill conventions.md Budgets and
  Tickets (the contract asks). A spec marked complete is a closed ticket:
  fold what lasts into the wiki and move it to features/closed/. Statuses
  are now open and closed. The wiki entries red-green-tdd and
  feature-file-derivation are now proof and tickets.

# [6.0.0](https://github.com/dan1hc/idd/compare/v5.0.0...v6.0.0) (2026-09-29)


* feat!: return idd to the intent layer ([97df921](https://github.com/dan1hc/idd/commit/97df921b0d81176c9a100e05552f6061960c9da2))


### Features

* dependency contracts in learned.md with retire-when conditions ([4519a26](https://github.com/dan1hc/idd/commit/4519a2625a95d77ff2995d426a3858e5b74ec516))
* inject the contract into CLAUDE.md and .cursorrules behind idd markers ([67f8fad](https://github.com/dan1hc/idd/commit/67f8fad091340dbd615be6a223539878b21d7ba3))


### BREAKING CHANGES

* repos on v2-v4 keep their compiled checks, hook files,
idd-gate.sh, and 7/8-column learned.md tables; none are read by v5.
Delete .github/idd/{bin,checks,check-tests,templates,review-policy.yml},
.github/hooks/idd.json, .claude/settings.json hooks, and the
judgment-review prompt, and collapse the Rules table back to
Rule Type | Scope | Constraint | Rationale | Status.

Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>

# [5.0.0](https://github.com/dan1hc/idd/compare/v4.0.0...v5.0.0) (2026-08-04)


* feat!: contributor opt-in activation with manual bounded judgment review ([3d0f3bc](https://github.com/dan1hc/idd/commit/3d0f3bc87e83ed77d857138c3d4a79ae24a20046))


### BREAKING CHANGES

* installing no longer activates anything. Existing
installs keep their legacy gating surfaces until migrated — run
/idd-activate (or idd-activate.sh migrate) after upgrading, then
re-enable the integrations you want.

Co-Authored-By: Claude Fable 5 <noreply@anthropic.com>

# [4.0.0](https://github.com/dan1hc/idd/compare/v3.0.0...v4.0.0) (2026-07-27)


* feat!: adversarial context-isolated judgment review with verified citations ([921b4fb](https://github.com/dan1hc/idd/commit/921b4fbb481b694be9189bfda520de8634eefdc3))


### BREAKING CHANGES

* the judgment attestation moves to schema v2 — the
gate rejects v1 attestations, requires a cited verdict per applicable
rule, and verifies every citation against the code or the removed
diff lines.

Co-Authored-By: Claude Fable 5 <noreply@anthropic.com>

# [3.0.0](https://github.com/dan1hc/idd/compare/v2.2.0...v3.0.0) (2026-07-13)


* feat!: make judgment review executable and attestable ([197ee93](https://github.com/dan1hc/idd/commit/197ee93eacc291f5e1a199177015623d42ed6c72))


### BREAKING CHANGES

* learned.md requires a Rule-Id column (migration
backfills deterministically); check/check-test shape templates moved
to .github/idd/templates/; the Copilot hook envelope changed event
casing and entry fields.

Co-Authored-By: Claude Fable 5 <noreply@anthropic.com>

# [2.2.0](https://github.com/dan1hc/idd/compare/v2.1.1...v2.2.0) (2026-07-12)


### Features

* require fixture pairs proving compiled checks fire ([10cb6ad](https://github.com/dan1hc/idd/commit/10cb6ad43345471a20f8f52d76b773cebc7c2d1f))

## [2.1.1](https://github.com/dan1hc/idd/compare/v2.1.0...v2.1.1) (2026-07-12)


### Bug Fixes

* make check template inert, scope checks via files, stage hook templates ([df37760](https://github.com/dan1hc/idd/commit/df377604435cdb0506e524270059cf327438287a))

# [2.1.0](https://github.com/dan1hc/idd/compare/v2.0.0...v2.1.0) (2026-07-12)


### Features

* compile enforcement hooks per-harness for github copilot ([e918a09](https://github.com/dan1hc/idd/commit/e918a0902410783f70b3152bd67f1860f84d937b))

# [2.0.0](https://github.com/dan1hc/idd/compare/v1.7.0...v2.0.0) (2026-07-07)


* feat!: compile learned rules into in-session enforcement ([90fe394](https://github.com/dan1hc/idd/commit/90fe394a30fe524af200e53a2801c96f03e167c6))


### BREAKING CHANGES

* the learned.md Rules table is now seven columns
(Rule Type | Scope | Constraint | Rationale | Enforcement | Check-Id |
Status); existing five-column tables are migrated in place on first
touch per contract §7. The installer no longer overwrites CLAUDE.md or
.cursorrules with a full copy of the contract — content is injected
between idd:begin/idd:end markers and pre-existing content is
preserved.

Co-Authored-By: Claude Fable 5 <noreply@anthropic.com>

# [1.7.0](https://github.com/dan1hc/idd/compare/v1.6.0...v1.7.0) (2026-04-12)


### Features

* make more explicit the rationale behind idd ([3ec91a6](https://github.com/dan1hc/idd/commit/3ec91a68e53ecf34a7c6ffb00d02305739cb23a3))
* overhaul idd again for chat given model improvements ([8a9f40d](https://github.com/dan1hc/idd/commit/8a9f40d043f29cac9662b22a6af366c92f7d85bc))

# [1.6.0](https://github.com/dan1hc/idd/compare/v1.5.0...v1.6.0) (2026-03-28)


### Features

* smoother onboarding ([462ea0c](https://github.com/dan1hc/idd/commit/462ea0c140d0eafca6ae04151a95a96d869de191))

# [1.5.0](https://github.com/dan1hc/idd/compare/v1.4.1...v1.5.0) (2026-03-28)


### Features

* enforce adherence via copilot cli ([751d900](https://github.com/dan1hc/idd/commit/751d9008a548f0c182a1bab93cfc1d1fbe61dcf9))

# [3.3.0](https://github.com/dan1hc/idd/compare/v3.2.0...v3.3.0) (2026-03-28)


### Features

* auto-bootstrap conventions — `idd init` now invokes Copilot CLI to populate `conventions.json` during install/scaffold when it is missing or pending
* `idd refresh-conventions` — explicit command to re-run convention detection through Copilot CLI
* condensed onboarding — install output and docs now point directly to building work instead of asking the user to manually prompt an AI tool to populate conventions


## [1.4.1](https://github.com/dan1hc/idd/compare/v1.4.0...v1.4.1) (2026-02-05)


### Bug Fixes

* make IDD actually work ([6079682](https://github.com/dan1hc/idd/commit/6079682e50fac0d558f90b3b4e6070837b6dda3b))

# [3.0.0](https://github.com/dan1hc/idd/compare/v2.1.0...v3.0.0) (2026-02-05)


### ⚠ BREAKING CHANGES

* Bash detection removed entirely. AI populates `conventions.json` by reading the codebase directly.
* `idd detect` command removed — only `init` and `learn` remain.


### Features

* **AI-powered convention analysis** — the AI reads your schema, manifest files, configs, and source code to populate `conventions.json`. No bash grep/find heuristics.
* **richer conventions** — AI can now populate fields bash never could: `libraries` with usage patterns and anti-patterns, `integration_patterns`, `api` conventions, `security` patterns
* **§0 Bootstrap** in `instructions.md` — tells the AI to check conventions.json status and populate it on first session
* **multi-project workspaces** — AI populates `monorepo.packages` with per-project conventions by reading each project's actual code
* **refresh on demand** — tell AI "refresh conventions" or "update conventions.json" to re-analyze


### Removed

* `idd detect` command (~500 lines of bash detection — `detect_project`, `discover_projects`, `write_json`, `manifest_file`)
* All bash heuristics for language, framework, formatting, naming, testing, logging, and component detection
* `cmd_detect` function and associated helpers


# [1.4.0](https://github.com/dan1hc/idd/compare/v1.3.0...v1.4.0) (2026-02-05)


### Features

* support for more complex workspaces ([8ecc5bc](https://github.com/dan1hc/idd/commit/8ecc5bc725e7232c337fa6b205633c1da76fd1f7))

# [2.1.0](https://github.com/dan1hc/idd/compare/v1.3.0...v2.1.0) (2026-02-05)


### ⚠ BREAKING CHANGES

* Complete rewrite. v1 compile/agent pipeline replaced with 3-command CLI.


### Features

* **multi-project workspaces** — `idd detect` discovers project roots in subdirectories, runs per-project detection, populates `monorepo.packages` with full per-project conventions
* **Swift detection** — Package.swift, *.xcodeproj, SwiftUI/UIKit framework, PascalCase files, do/catch errors, os.Logger, XCTest
* **Java detection** — build.gradle, pom.xml, Spring framework, JUnit
* **schema-conformant JSON** — `error_handling` and `imports` emitted as objects (not bare strings), `centralized_components` as objects with `location` key, `warnings` array populated
* **safe `idd learn`** — rule passed via environment variable, no shell injection risk from quotes or special characters
* `idd init` — detect conventions + copy instructions to AI tool locations (.cursorrules, CLAUDE.md, .github/copilot-instructions.md)
* `idd detect` — extract conventions from codebase into conventions.json (no AI needed)
* `idd learn` — add natural language rules with auto-incrementing IDs
* Single `instructions.md` replaces 4 sub-agents + orchestrator — multi-project aware
* Tool-native file placement — AI reads instructions without any compilation step
* All JSON output via python3 to eliminate heredoc quoting fragility


### Removed

* compile.sh, sub-agents, orchestrator, hooks, patterns, v1 schemas


# [1.3.0](https://github.com/dan1hc/idd/compare/v1.2.1...v1.3.0) (2026-02-05)


### Features

* phase-aware compilation — resumes at active agent instead of including all 4 ([compile.sh](https://github.com/dan1hc/idd/blob/main/.github/idd/compile.sh))
* learned patterns included in default feature compilation ([compile.sh](https://github.com/dan1hc/idd/blob/main/.github/idd/compile.sh))
* slimmed detective in --learn mode — only discovery sections, not full output format ([compile.sh](https://github.com/dan1hc/idd/blob/main/.github/idd/compile.sh))
* generic bad-example checking for all pattern types in pre-commit hook ([pattern_check.py](https://github.com/dan1hc/idd/blob/main/.github/idd/hooks/pattern_check.py))
* idd_version tracked in all state.json writes ([compile.sh](https://github.com/dan1hc/idd/blob/main/.github/idd/compile.sh))


### Bug Fixes

* general.md glossary header aligned with template format ([general.md](https://github.com/dan1hc/idd/blob/main/.github/idd/features/general.md))
* orchestrator.md file listing updated with all current files ([orchestrator.md](https://github.com/dan1hc/idd/blob/main/.github/idd/orchestrator.md))
* quickstart.html file tree synced with actual repo structure ([quickstart.html](https://github.com/dan1hc/idd/blob/main/docs/quickstart.html))

## [1.2.1](https://github.com/dan1hc/idd/compare/v1.2.0...v1.2.1) (2026-02-05)


### Bug Fixes

* download script + stale readme ([8a457e7](https://github.com/dan1hc/idd/commit/8a457e733d2371cdf808e29fe66db54cd92b41f1))

# [1.2.0](https://github.com/dan1hc/idd/compare/v1.1.1...v1.2.0) (2026-02-05)


### Features

* better library pattern detection ([0360d0a](https://github.com/dan1hc/idd/commit/0360d0a193fd3861c80f5be68a0dd549a8f60f05))

## [1.1.1](https://github.com/dan1hc/idd/compare/v1.1.0...v1.1.1) (2026-02-05)


### Bug Fixes

* update install script with new files ([de28515](https://github.com/dan1hc/idd/commit/de285153022d5b1d1193071f05fb38d05b8028f8))

# [1.1.0](https://github.com/dan1hc/idd/compare/v1.0.2...v1.1.0) (2026-02-05)


### Features

* self-improving loop, AI-driven authoring, auto-verify, learn patterns ([fc61a63](https://github.com/dan1hc/idd/commit/fc61a639208749f828a1d53c51504a53389f839b))

## [1.0.2](https://github.com/dan1hc/idd/compare/v1.0.1...v1.0.2) (2026-01-20)


### Bug Fixes

* should not need main.yml to deploy pages ([ced2303](https://github.com/dan1hc/idd/commit/ced2303df501405ac3aed56a7936de99d9c1238c))

## [1.0.1](https://github.com/dan1hc/idd/compare/v1.0.0...v1.0.1) (2026-01-20)


### Bug Fixes

* need index.html for pages ([6962247](https://github.com/dan1hc/idd/commit/69622477ca53385f956800c865119de72137fe8a))

# 1.0.0 (2026-01-20)


### Features

* IDD framework - Instruction-Driven Development ([106600c](https://github.com/dan1hc/idd/commit/106600cc826c93c51f43551188553bea0a9cb5fe))
* init ([9566c8b](https://github.com/dan1hc/idd/commit/9566c8b3654c929c68e5d9b0ddf3a5d00c94253b))
* pages + versioning ([5bcdd28](https://github.com/dan1hc/idd/commit/5bcdd28c343fd3246a7c31a20c02a1d1640b2acb))
