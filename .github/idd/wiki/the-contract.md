# The contract

What every session loads, in every repository that installs IDD. It says
where the intent is and how to treat it, in about 400 words, and leaves
how to do the work to the model.

It earns each line by changing what a model does. A line that restates
what models already do costs attention on every task, and a rule about
method can do harm: it is followed even where it is wrong.

## Decisions

- **2026-12-29, the owner.** Cut to eight rules, from about 2,700 words.
  They asked how much stayed relevant given how much better the newest
  model was, and approved the cut and its release. Gone: read and trust
  order as a section, the artifact set, bootstrap, the anchor grammar,
  write-back as a protocol, consistency review, delegation, safety rules,
  and `/idd-discover` and `/idd-lint`.
- **2026-12-29, why.** Two products had been built in a week by sessions
  that had v7 loaded. The two lapses in method the owner had to correct
  (play it yourself; stop this kind of fault coming back) were both
  things v7 already said. What held afterwards was a check in the
  product's own release step. Meanwhile the sessions had written plans,
  READMEs and notes full of dated decisions, unasked.
- **2026-12-29, tried before release.** One small made-up project, three
  requests, two runs each, on Claude Opus 5.6, with no contract, v7 and
  v8. The premise and wiki were there in all three.

  | Request | No contract | v7 and v8 alike |
  |---|---|---|
  | Contradicts the premise | Kept to the premise, but built its own variant without asking | Stopped, said so, offered ways to do it |
  | Carries a decision and its reason | Recorded | Recorded, with proposals marked apart |
  | A fault raised for the third time | Fixed, with a test of that case | Said the mechanism was the fault and replaced it; three of the four tested for the whole kind |

  Eighteen runs of one model on a small project: enough to show the cut
  lost nothing there, not that it never could.
- **2026-12, v7.** A premise above everything else, tickets made optional
  and closing, kinds of proof. A product built under v6 had grown 141
  specifications and 6,500 tests in a month, and its owner judged about
  40,000 lines built to them to be the defect.
- **2026-09, v6.** Gates, hooks, compiled checks and attestations removed:
  "Deterministic correctness belongs in the runtime, not in gates bolted
  onto the intent layer." That work is at the tag `enforcement-era`.

## Before adding a line

Show, by running it, a model that goes wrong without the line and right
with it. Then look for the line it replaces.
