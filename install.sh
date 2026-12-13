#!/bin/bash
# IDD Installer — Intent-Driven Development
# Usage: curl -fsSL https://raw.githubusercontent.com/dan1hc/idd/main/install.sh | bash

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
BOLD='\033[1m'
NC='\033[0m'

# IDD_BASE_URL lets a change to the installer be proven against a
# working tree (file:///path/to/idd) before it is published.
BASE_URL="${IDD_BASE_URL:-https://raw.githubusercontent.com/dan1hc/idd/main}"

# Download beside the target and move into place, so a failed download
# never empties a file the repository already has.
download() {
	local remote_path="$1"
	local local_path="$2"
	if ! curl -fsSL "$BASE_URL/$remote_path" > "$local_path.tmp"; then
		rm -f "$local_path.tmp"
		echo "Could not download $remote_path; $local_path was left as it was." >&2
		return 1
	fi
	mv "$local_path.tmp" "$local_path"
}

# Additive injection: IDD never solely owns a shared file. Content is
# fenced between idd:begin / idd:end markers; everything outside the
# fence is preserved byte-for-byte, and re-running replaces only the
# fenced block.
inject_idd_block() {
	local dest="$1"
	local body="$2"
	local begin="<!-- idd:begin -->"
	local end="<!-- idd:end -->"
	local content pre post
	if [[ -f "$dest" ]] && grep -qF "$begin" "$dest"; then
		content="$(cat "$dest")"
		pre="${content%%"$begin"*}"
		post="${content##*"$end"}"
		printf '%s%s\n%s\n%s%s\n' "$pre" "$begin" "$body" "$end" "$post" > "$dest"
	elif [[ -f "$dest" ]]; then
		printf '\n%s\n%s\n%s\n' "$begin" "$body" "$end" >> "$dest"
	else
		printf '%s\n%s\n%s\n' "$begin" "$body" "$end" > "$dest"
	fi
}

write_if_missing() {
	local dest="$1"
	local template_name="$2"
	if [[ -f "$dest" ]]; then
		echo -e "  ${BLUE}→${NC} Preserving $dest"
		return
	fi

	case "$template_name" in
		premise)
			cat > "$dest" <<'EOF'
# Premise

## Premise

[In the user's own words: what this is, who it is for, and why it
exists. A few sentences, quoted and dated. Never written from the code.]

## Holds

What must stay true however much is built. Every change is judged
against these.

- [what must stay true]

## Evidence

- [who said it, when, and where it is recorded]
EOF
			;;
		architecture)
			cat > "$dest" <<'EOF'
# Architecture

## Summary

[2-5 sentence summary]

## Mode

- Mode: greenfield | brownfield
- Source: interview | discovery | mixed
- Last Updated: YYYY-MM-DD

## Projects

| Name | Path | Role | Notes |
|------|------|------|-------|
|      |      |      |       |

## Capabilities

- [capability]

## Runtime Topology

[coarse runtime description]

| Component | Type | Runtime Or Host | Notes |
|-----------|------|-----------------|-------|
|           |      |                 |       |

## Data Stores

| Name | Type | Used By | Notes |
|------|------|---------|-------|
|      |      |         |       |

## Integrations

| System | Direction | Purpose | Notes |
|--------|-----------|---------|-------|
|        |           |         |       |

## Open Questions

- [open question]

## Evidence

- [file, workflow, or doc]
EOF
			;;
		conventions)
			cat > "$dest" <<'EOF'
# Conventions

## Summary

[dominant implementation style]

## Languages And Tooling

| Area | Choice | Notes |
|------|--------|-------|
| Languages |        |       |
| Package Managers |        |       |
| Frameworks |        |       |
| Linters And Formatters |        |       |
| Test Tooling |        |       |

## Formatting

- Indentation:
- Quotes:
- Line Length:
- File Organization:

## Naming

- Files:
- Functions:
- Classes:
- Tests:

## Imports And Boundaries

- [import style and boundary rules]

## Testing

- [test locations and expectations]
- [where the record of a run is kept: transcripts, screenshots, logs]

## Budgets

Limits the user sets. Over a budget, delete or merge.

| What | Budget | Notes |
|------|--------|-------|
| Whole test suite, one machine |        |       |
| One test |        |       |
| The contract, `premise.md`, and `learned.md` |        |       |
| One wiki entry |        |       |
| One ticket |        |       |

## Tickets

- Where: none | in the repo | [tracker], reached through [the team's own tool]
- Required: [never unless asked | the team's rule]
- Conventions: [issue types, required fields, how criteria are worded, workflow states, how branches and commits cite a ticket]

## Logging And Errors

- [logging and error expectations]

## Library Patterns

| Library Or Tool | Approved Usage Pattern | Avoid |
|-----------------|------------------------|-------|
|                 |                        |       |

## Component Locations

| Component Type | Preferred Location | Notes |
|----------------|--------------------|-------|
|                |                    |       |

## Anti-Patterns

- [anti-pattern]

## Evidence

- [supporting file]
EOF
			;;
		inventory)
			echo "Scaffold template 'inventory' is retired; wiki entries replace it." >&2
			exit 1
			;;
		learned)
			cat > "$dest" <<'EOF'
# Learned Rules

## Summary

[purpose of current rule set]

## Rules

| Rule Type | Scope | Constraint | Rationale | Status |
|-----------|-------|------------|-----------|--------|
|           |       |            |           | active |

## Dependency Contracts

| Dependency | Pinned | Constraint | Upstream Reference | Retire When | Status |
|------------|--------|------------|--------------------|-------------|--------|

## Notes

- Add or change rules only with explicit user approval unless the user directly asks to save the rule.
EOF
			;;
		*)
			echo "Unknown scaffold template: $template_name" >&2
			exit 1
			;;
	esac

	echo -e "  ${BLUE}→${NC} Created $dest"
}

echo ""
echo -e "${BOLD}Installing IDD${NC}"
echo ""

mkdir -p .github/idd/features .github/idd/wiki .github/prompts

echo -e "  ${BLUE}→${NC} Downloading instructions..."
download ".github/copilot-instructions.md" ".github/copilot-instructions.md"

echo -e "  ${BLUE}→${NC} Downloading ticket template..."
download ".github/idd/features/_template.md" ".github/idd/features/_template.md"

echo -e "  ${BLUE}→${NC} Downloading wiki template..."
download ".github/idd/wiki/_template.md" ".github/idd/wiki/_template.md"

echo -e "  ${BLUE}→${NC} Downloading slash-command prompts..."
download ".github/prompts/idd-discover.prompt.md" ".github/prompts/idd-discover.prompt.md"
download ".github/prompts/idd-init.prompt.md" ".github/prompts/idd-init.prompt.md"
download ".github/prompts/idd-feature.prompt.md" ".github/prompts/idd-feature.prompt.md"
download ".github/prompts/idd-lint.prompt.md" ".github/prompts/idd-lint.prompt.md"

echo -e "  ${BLUE}→${NC} Scaffolding artifact files..."
write_if_missing ".github/idd/premise.md" "premise"
write_if_missing ".github/idd/architecture.md" "architecture"
write_if_missing ".github/idd/conventions.md" "conventions"
write_if_missing ".github/idd/learned.md" "learned"

echo -e "  ${BLUE}→${NC} Injecting contract into AI tool locations..."
contract_body="$(cat ".github/copilot-instructions.md")"
for tool_file in ".cursorrules" "CLAUDE.md"; do
	# A pre-marker IDD install left a full copy of the contract; swap
	# it for a fenced block. Any other existing content is kept.
	if [[ -f "$tool_file" ]] && cmp -s "$tool_file" ".github/copilot-instructions.md"; then
		rm "$tool_file"
	fi
	inject_idd_block "$tool_file" "$contract_body"
done

echo ""
echo -e "${GREEN}✓${NC} IDD installed successfully!"
echo ""
echo 'Open Copilot Chat and invoke one of the IDD slash commands:'
echo '  - /idd-init       Bootstrap a new repository, starting from its premise.'
echo '  - /idd-discover   Seed artifacts from an existing repository.'
echo '  - /idd-feature    Open a ticket for a bounded piece of work.'
echo '  - /idd-lint       Sweep for drift, tickets to close, rules to retire, and crossed budgets.'
echo ""
echo -e "Docs: ${BLUE}https://dan1hc.github.io/idd${NC}"
echo ""