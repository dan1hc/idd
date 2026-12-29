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
BEGIN="<!-- idd:begin -->"
END="<!-- idd:end -->"
COPILOT=".github/copilot-instructions.md"

say() { echo -e "  ${BLUE}→${NC} $1"; }

# Download beside the target and move into place, so a failed download
# never empties a file the repository already has.
download() {
	local remote_path="$1"
	local local_path="$2"
	if ! curl -fsSL "$BASE_URL/$remote_path" > "$local_path.tmp"; then
		rm -f "$local_path.tmp"
		echo "Could not download $remote_path. The file it would have replaced is unchanged." >&2
		return 1
	fi
	mv "$local_path.tmp" "$local_path"
}

# IDD never solely owns a shared file. What it adds sits between the
# markers; everything outside them is kept byte for byte, and running
# again replaces only what is between them.
inject_idd_block() {
	local dest="$1"
	local body="$2"
	local content pre post
	if [[ -f "$dest" ]] && grep -qF "$BEGIN" "$dest"; then
		content="$(cat "$dest")"
		pre="${content%%"$BEGIN"*}"
		post="${content##*"$END"}"
		printf '%s%s\n%s\n%s%s\n' "$pre" "$BEGIN" "$body" "$END" "$post" > "$dest"
	elif [[ -f "$dest" ]]; then
		printf '\n%s\n%s\n%s\n' "$BEGIN" "$body" "$END" >> "$dest"
	else
		printf '%s\n%s\n%s\n' "$BEGIN" "$body" "$END" > "$dest"
	fi
}

# A contract from before the markers: IDD's heading, and no fence.
is_unfenced_contract() {
	[[ -f "$1" ]] && ! grep -qF "$BEGIN" "$1" && head -1 "$1" | grep -q '^# IDD'
}

echo ""
echo -e "${BOLD}Installing IDD${NC}"
echo ""

mkdir -p .github/idd/wiki .github/prompts

contract="$(mktemp)"
trap 'rm -f "$contract"' EXIT
download ".github/copilot-instructions.md" "$contract"
download ".github/idd/wiki/_template.md" ".github/idd/wiki/_template.md"
download ".github/prompts/idd-init.prompt.md" ".github/prompts/idd-init.prompt.md"
download ".github/prompts/idd-feature.prompt.md" ".github/prompts/idd-feature.prompt.md"

if [[ -f ".github/idd/premise.md" ]]; then
	say "Kept .github/idd/premise.md"
else
	cat > ".github/idd/premise.md" <<'PREMISE'
# Premise

[In the owner's words, quoted and dated: what this is, who it is for,
and why it exists. Never written from the code.]

## Holds

- [what must stay true however much is built]
PREMISE
	say "Created .github/idd/premise.md for your own words"
fi

for file in "CLAUDE.md" ".cursorrules" "$COPILOT"; do
	if is_unfenced_contract "$file"; then
		# Before version 8 the installer owned the Copilot file whole. In
		# the others only an exact copy of it is known to be IDD's alone.
		if cmp -s "$file" "$COPILOT"; then
			rm "$file"
		else
			say "$file also holds an older IDD contract outside the markers: delete it, and keep what is yours"
		fi
	fi
	inject_idd_block "$file" "$(cat "$contract")"
	say "Put the contract in $file"
done

for file in ".github/prompts/idd-discover.prompt.md" ".github/prompts/idd-lint.prompt.md" ".github/idd/features/_template.md"; do
	if [[ -f "$file" ]]; then
		say "No longer used, safe to delete: $file"
	fi
done

echo ""
echo -e "${GREEN}✓${NC} IDD installed."
echo ""
echo '  /idd-init      give the premise, and gather the decisions already made'
echo '  /idd-feature   open a ticket, for teams that use them'
echo ""
echo -e "Docs: ${BLUE}https://dan1hc.github.io/idd${NC}"
echo ""
