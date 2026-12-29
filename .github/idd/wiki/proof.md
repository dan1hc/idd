# Proof, and faults that come back

A test proves what code does. How something looks, plays or reads, or
what a model does, is proven by running it and looking.

## Decisions

- **2026-12, never move a judgement into code so that a test can check
  it.** Under v6 every criterion needed a command that failed and then
  passed. Of 1,127 such commands in one product, 788 ran a unit test and
  4 ran the real thing, and judgement that belonged to a model had been
  written as code so that a test could pass.
- **2026-12, the stop rule.** A second fix to one mechanism means the
  mechanism is the fault. In that product fixes went from 12 for every 64
  features to 116 for every 46, each made where the fault showed.
- **2026-12-29, a correction made twice becomes a check.** An owner raised
  cut-off and crooked text on build after build, and asked for "a robust
  solution". A written rule had not stopped it. A check of every page,
  which the release waits for, was built and then widened to the whole
  kind when the owner said cut-off text "was one specific example of a
  broader category". Hence "any fault of that kind, not only this one".
- **These checks are the product's own,** in its tests, linter or release.
  IDD ships none.
