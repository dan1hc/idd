---
description: Set IDD up in a repository, new or existing — the premise in the owner's words, and the decisions already made.
---

# /idd-init

1. **The premise.** Ask the owner, in their own words: what this is, who
   it is for, and what must stay true however much is built. Write
   `.github/idd/premise.md` from what they say, quoted and dated. In an
   existing repository, offer what the README and docs already say in
   their words as a draft. Do not improve their words, fill a gap with a
   guess, or write a premise from the code.
2. **The decisions already made.** Look for them where they are now: the
   commit history, READMEs, plans, issues, notes outside the repository,
   and any memory your tool keeps. Write each into a wiki entry with its
   reason and date, and mark it as the owner's word or a proposal. Say
   which you could not date or attribute.
3. **What was asked for more than once.** List the faults the history
   shows being fixed again and again, with the check that would hold
   each. Build them on the owner's go.
4. **What to leave out.** Structure, file lists, naming and anything else
   a search of the code shows. No entry for its own sake: two good ones
   are a complete wiki.

Where the code contradicts the premise the owner gave, tell them. Do not
write it up as the design.
