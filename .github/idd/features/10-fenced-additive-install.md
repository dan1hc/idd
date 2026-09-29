# Feature: fenced-additive-install

> **Status**: `complete`

This file is the primary execution and maintenance contract for making
the installer additive on shared instruction files.

## What

`install.sh` injects the operating contract into `.cursorrules` and
`CLAUDE.md` between `<!-- idd:begin -->` / `<!-- idd:end -->` markers
instead of overwriting the files. Content outside the fence is
preserved byte-for-byte, re-running replaces only the fenced block, and
a pre-marker full copy of the contract is upgraded to a fenced block in
place.

## Acceptance Criteria

Each criterion must reference a verification command that fails before
the change (Red) and passes after (Green). Run from the repo root.

- [x] AC-1: The installer no longer copies the contract over
      `.cursorrules` / `CLAUDE.md`; it injects a fenced block.
      Verify: `grep -Fq 'inject_idd_block' install.sh && ! grep -Eq '^cp "\.github/copilot-instructions\.md" "(\.cursorrules|CLAUDE\.md)"' install.sh`
- [x] AC-2: A sandbox install preserves pre-existing `CLAUDE.md`
      content, is idempotent on re-run (one fence), and swaps a
      pre-marker full copy for a fenced block.
      Verify: `d=$(mktemp -d); sed "s|^BASE_URL=.*|BASE_URL=\"file://$PWD\"|" install.sh > "$d/i.sh"; cd "$d" && git init -q && printf 'keep me\n' > CLAUDE.md && bash i.sh >/dev/null 2>&1 && cp .github/copilot-instructions.md .cursorrules && bash i.sh >/dev/null 2>&1 && grep -Fq 'keep me' CLAUDE.md && [ "$(grep -c 'idd:begin' CLAUDE.md)" = 1 ] && [ "$(grep -c 'idd:begin' .cursorrules)" = 1 ]`
- [x] AC-3: The README describes fenced injection.
      Verify: `grep -Fq 'idd:begin' README.md`

## TDD

Execute each acceptance criterion as a Red → Green → Anchor loop, per
`wiki::red-green-tdd::mental-model`. All ACs fail at spec-authoring
time (Red): the installer uses `cp`.

## Details

### Constraints

- `.github/copilot-instructions.md` stays a plain file IDD owns; only
  the shared tool files are fenced.
- Re-running must never duplicate the fence or disturb bytes outside it.

### Out of Scope

- Any hook, check, or gate wiring.

---

## Dependencies

### Feature Dependencies

- None.

### External Dependencies

- `bash`, `grep`, `cmp`.

---

## Glossary

| Location | Type | Description |
|----------|------|-------------|
| `code::install.sh::inject_idd_block` | source | Marker-fenced additive injection. |
| `code::README.md::Install` | section | Documents fenced injection. |
