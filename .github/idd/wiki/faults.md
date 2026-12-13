# Faults

## Summary

When something built fails, the line where it showed is rarely where the
fault comes from. IDD asks three questions in order to find the source,
prefers the fix that removes code to the one that adds it, and stops when
the same mechanism keeps needing fixes.

## Mental Model

The order:

1. **Was the intent wrong or silent?** Then the wiki entry is fixed or
   the ticket replaced first, or the user is asked what the premise
   means here. The code follows the corrected intent.
2. **Is the mechanism the fault?** It contradicts the premise, or it
   keeps needing fixes. It is removed or replaced, not repaired.
3. **Is it a slip in sound code?** Only then is it fixed where it showed,
   with its test filed by mechanism.

A patch is any fix downstream of the cause: a special case, a retry, a
flag, a list of names, a guard. Each makes the faulty mechanism longer
and the next fault more likely. A patch may still be the right stopgap,
but it is named as one when proposed.

The stop rule: a second fix to the same mechanism, a third round of
review on one change, or a fix that makes the faulty code longer means
the mechanism is the fault. The agent says so in its first reply, with
the change that removes it, before building anything.

`/idd-lint` check 13 (Pressure) shows where this is happening across the
history: where fix commits pile up, the ratio of fixes to features by
area, and any mechanism fixed three or more times.

## Anchors

- `code::.github/copilot-instructions.md::§6` — Implementation Workflow, its Faults subsection
- `code::.github/prompts/idd-lint.prompt.md` — check 13, Pressure
- `wiki::premise::mental-model` — what a mechanism is measured against
- `wiki::proof::mental-model` — where a fix's test is filed

## Decisions

- **2026-12** — Faults are traced to their source in a fixed order, with a
  stop rule. In a downstream product under v6, fix commits against
  feature commits went from 12:64 in the first week to 116:46 in the last
  three. Faults had been fixed where they showed, and the mechanisms that
  produced them grew; the owner then judged about 40,000 lines of those
  mechanisms to be the defect itself.

## Evidence

- `.github/copilot-instructions.md` §6 Faults
- Downstream product under IDD v6, 2026-10-30 to 2026-12-02: commit
  history by type.
