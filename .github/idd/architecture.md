# Architecture

## Summary

IDD is a repository-scoped context system for Copilot Chat. This repository
ships the installer, the chat operating contract, slash-command prompts,
artifact templates, and the wiki that describes IDD itself.

## Mode

- Mode: brownfield
- Source: mixed
- Last Updated: 2026-12-13

## Projects

| Name | Path | Role | Notes |
|------|------|------|-------|
| idd | . | product repo | Installer, Copilot contract, artifacts, docs, and IDD's own wiki |
| docs-site | docs | static docs | Published quickstart and index pages |

## Capabilities

- Bootstrap a repository with IDD Markdown artifacts.
- Provide a chat operating contract for Copilot.
- Provide slash-command prompts for discovery, bootstrap, opening a
	ticket, and lint/consolidation.
- Hold a product's premise, concepts, rules, and budgets as Markdown,
	with tickets where a team wants them.

## Runtime Topology

This repository is primarily static content plus a bootstrap installer.

| Component | Type | Runtime Or Host | Notes |
|-----------|------|-----------------|-------|
| install.sh | shell script | local shell via curl and bash | Bootstrap entrypoint for users |
| docs | static site | GitHub Pages or equivalent static hosting | Quickstart and landing content |
| .github/copilot-instructions.md | markdown contract | consumed by Copilot Chat | Primary operating contract |
| .github/prompts/*.prompt.md | Copilot prompt files | consumed by Copilot Chat | User-invoked IDD slash commands |
| .github/idd | repository content | consumed in the repo | Premise, wiki, rules, and tickets |

## Data Stores

| Name | Type | Used By | Notes |
|------|------|---------|-------|

## Integrations

| System | Direction | Purpose | Notes |
|--------|-----------|---------|-------|
| GitHub raw content | outbound | installer downloads repo-managed files | Used by install.sh |
| Copilot Chat | inbound | reads the operating contract and artifacts during work | Primary operating surface |

## Open Questions

- How explicit confidence notes should be in the Markdown artifacts as models improve.
- Whether optional helper scripts should ever exist if they are not authoritative.

## Evidence

- `install.sh`
- `.github/copilot-instructions.md`
- `.github/prompts/idd-discover.prompt.md`
- `.github/prompts/idd-init.prompt.md`
- `.github/prompts/idd-feature.prompt.md`
- `.github/prompts/idd-lint.prompt.md`
- `docs/quickstart.html`
- `README.md`