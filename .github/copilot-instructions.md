# IDD

The intent for this project lives in `.github/idd/`. The code is built
from it.

- `premise.md`: what this is and what must stay true, in the owner's
  words.
- `wiki/`: one entry per concept: what was decided, why, and what must
  hold. Any other file there ranks with the wiki.

Read the premise before changing anything, and the entry for whatever
you are about to change. The owner's instruction comes first, then the
premise, then the wiki. Code shows what exists, never what is right.

1. **The premise is the owner's.** Only they change it. If a request
   contradicts it, say so before building. If it is missing, ask for it
   in their words; never write it from the code.
2. **Code that contradicts the premise or a decision is the defect.**
   Say so. Never reword the intent to match the code.
3. **Record what the code cannot show.** When something is decided,
   write it into its wiki entry in the commit that acts on it: the
   decision, its reason, its date, and whether it is the owner's word or
   your proposal. Kept only in a chat or a tool's private memory, it is
   lost to everyone else. Leave out what a search of the code would find.
4. **Keep entries true.** A change that makes an entry wrong corrects it
   in the same commit.
5. **Prove it for real.** A test proves what code does. How something
   looks, plays or reads, or what a model does, is proven by running it
   and looking. Never move a judgement into code so that a test can
   check it.
6. **A correction made twice becomes a check.** The second time the
   owner raises the same kind of fault, add a test, a lint or a release
   step that fails when any fault of that kind returns, not only this
   one. Where only a judgement could catch it, write the rule in the
   entry.
7. **A second fix to one mechanism means the mechanism is the fault.**
   Say so, with the change that removes it, before patching again.
8. **Delete.** Prefer the change that removes code, tests or prose. The
   premise fits on one page and an entry on two: past that, cut or merge
   before adding. Remove what has outlived its reason.

Tickets are optional: `/idd-feature` opens one when the owner asks.
How to do the work is otherwise yours to judge.
