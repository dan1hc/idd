# Conventions

## Summary

This repository is mostly Markdown, a shell installer, and static HTML docs.
Changes should stay small, explicit, and easy for Copilot Chat to follow.

## Languages And Tooling

| Area | Choice | Notes |
|------|--------|-------|
| Languages | Markdown, Bash, HTML | Most repo behavior is documentation and bootstrap logic |
| Package Managers | none | No runtime package manager is required for the active product surface |
| Frameworks | none | Static docs and plain repository files |
| Linters And Formatters | repository style | Match existing formatting and keep edits minimal |
| Test Tooling | none | The installer is proven by running it, prose by reading it (see Testing) |

## Formatting

- Indentation: two spaces in HTML, two spaces in shell continuations when needed
- Quotes: follow the existing file style
- Line Length: prefer readable wrapped prose over forced single-line text
- File Organization: keep product-facing instructions in Markdown near `.github/idd/`

## Naming

- Files: descriptive kebab-case for wiki entries and tickets, and clear nouns for templates
- Functions: shell helpers should have descriptive snake_case-style names when present
- Classes: avoid introducing classes unless the repository clearly benefits from them
- Tests: no dedicated test suite; see Testing

## Imports And Boundaries

- Keep the installed product surface small.
- Prefer direct file-based contracts over wrapper abstractions.
- Avoid reintroducing JSON or prompt-wrapper layers for chat workflows.

## Testing

- Operative discipline: `wiki::proof::summary`. Each outcome is proven
  by its kind of proof.
- The installer is proven by a `run`: execute `install.sh` in an empty
  directory and in one that holds an earlier install, with
  `IDD_BASE_URL` set to a `file://` path of the working tree, and keep
  what it printed and wrote in the commit body or the pull request.
- Prose (the contract, prompts, templates, wiki, README, docs) is
  proven by a `read` against what it describes. Searching a file for a
  string is not proof.
- Favor evidence-backed consistency review over broad automation unless the repo later proves a strong need for it.

## Budgets

Proposed on 2026-12-13 with the change that introduced budgets; the
owner has not yet confirmed the numbers.

| What | Budget | Notes |
|------|--------|-------|
| Whole test suite, one machine | none | There is no suite |
| One test | none | There is no suite |
| The contract (`.github/copilot-instructions.md`) | 420 lines | Loaded by every session in every repository that installs IDD. It was 278 lines before budgets existed |
| `premise.md` | 60 lines | |
| `learned.md` | 80 lines | 19 today; no rules yet |
| One wiki entry | 80 lines | |
| One ticket | 60 lines | |

## Tickets

- Where: in the repo, under `.github/idd/features/`.
- Required: never, unless the owner asks for one.
- Conventions: `NN-slug.md`, numbered in the order opened. A closed
  ticket moves to `.github/idd/features/closed/`.

## Logging And Errors

- Installer output should be concise and human-readable.
- Prefer clear failure messages over hidden fallback behavior.

## Library Patterns

| Library Or Tool | Approved Usage Pattern | Avoid |
|-----------------|------------------------|-------|
| Copilot Chat | primary interaction surface after install | wrapping it in a runtime shell orchestrator |
| Bash | bootstrap only | growing a product runtime into shell scripts |

## Component Locations

| Component Type | Preferred Location | Notes |
|----------------|--------------------|-------|
| Operating contract | `.github/copilot-instructions.md` | Primary workflow rules for Copilot Chat |
| Slash-command prompts | `.github/prompts/*.prompt.md` | User-invoked IDD workflows; keep them concise and operative |
| Premise | `.github/idd/premise.md` | The owner's words; never written from the code |
| Tickets | `.github/idd/features/`, closed ones in `features/closed/` | Opened when the owner asks; closed when the work is done |
| User-facing docs | `README.md` and `docs/` | Must reflect the active architecture |

## Anti-Patterns

- Reintroducing runtime prompt wrappers.
- Keeping dead compatibility layers for hypothetical users.
- Using JSON for the primary chat-facing artifact model.
- Bolting gates, hooks, or adapters onto the intent layer.
- Proving prose by searching it for a string.

## Evidence

- `README.md`
- `install.sh`
- `.github/prompts/idd-discover.prompt.md`
- `.github/prompts/idd-init.prompt.md`
- `.github/prompts/idd-feature.prompt.md`
- `.github/prompts/idd-lint.prompt.md`
- `.github/idd/premise.md`
- Closed tickets `.github/idd/features/closed/07-idd-discover-prompt.md`,
  `08-idd-init-prompt.md`, and `09-idd-feature-prompt.md`