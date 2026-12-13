# Proof

## Summary

Every outcome a change claims is proven, and the proof matches the claim.
There are three kinds: a `test` for what code does, a `run` for behaviour
that is a judgement, and a `read` for prose. The kind is chosen by what
the outcome is, never by what is easiest to automate.

## Mental Model

- **`test`.** A deterministic test of a mechanism. Red then Green: it is
  written to fail first, for the reason the outcome names and not from a
  syntax error or a missing import, and then the smallest change makes
  it pass.
- **`run`.** The real thing, run, with its record kept (a transcript, a
  screenshot, a log) where `conventions.md` `Testing` says. A model's
  work, how a page looks, and a flow from end to end are judged this
  way, because no assertion written in advance can say whether they are
  right.
- **`read`.** Prose read against what it describes. A grep shows that
  words are present, never that they are true, so it is no proof of
  anything.

Where tests live: with the tests of the module or component they
exercise. A test belongs to a mechanism, not to the ticket or the fix
that prompted it. When the mechanism changes, its tests change or are
replaced; when a fix removes code, that code's tests go with it; a fix's
test sharpens the case that missed the fault rather than standing beside
it. So the suite grows with the system, not with the history of work on
it.

Two ways proof goes wrong:

- **Moving a judgement into code to make it testable.** If an outcome
  can be checked by a test only once code decides something that was a
  model's or a person's to decide, the test proves the wrong thing and
  the code is the defect. Its proof is a `run`.
- **A test that mirrors its implementation.** It passes because the code
  is what it is, and would pass as well if the code were wrong.

## Anchors

- `code::.github/copilot-instructions.md::§6` — Implementation Workflow, its Proof subsection
- `code::.github/copilot-instructions.md::§9` — review checks each outcome's proof and where tests were filed
- `code::.github/idd/features/_template.md::§Acceptance Criteria` — where a repo ticket names each outcome's proof
- `wiki::tickets::mental-model` — a ticket names proof but owns no tests
- `wiki::faults::mental-model` — a fix's test is filed by mechanism

## Decisions

- **2026-12** — Until v6 every acceptance criterion needed a referenced
  verification that went Red then Green, run as a `Verify:` command. Red
  then Green survives inside `test`; the requirement that every criterion
  carry one is gone. A downstream product built under v6 checked 1,099 criteria;
  of 1,127 `Verify:` commands, 788 ran a unit-test runner and 4 named a
  run of the real thing. Behaviour that was a model's judgement was
  turned into code so that a unit test could pass, and the owner later
  judged about 40,000 lines of it to be the defect. Its API tests grew
  from 1,803 to 6,533 in a month, test code outweighed source (9.96 MB
  against 8.05 MB), and median CI time on main went from 6 to 27
  minutes, because tests were added per criterion and never retired with
  the mechanism.

## Evidence

- `.github/copilot-instructions.md` §6 Proof, §9
- closed ticket `.github/idd/features/closed/01-red-green-tdd.md`, last commit `0e3b316`
- Downstream product under IDD v6, 2026-10-30 to 2026-12-02: counts above
  from its feature specs, test tree, and CI history.
