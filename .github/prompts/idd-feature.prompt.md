---
description: Open a ticket — one bounded piece of work, with what done means — in the repo or in the team's tracker.
---

# /idd-feature

A ticket is for the people who agree and review work through it: what
one change will do, and how it will be shown done. The wiki holds the
concept.

1. Read the premise and the wiki entries the work touches. If the work
   contradicts the premise, stop and say so.
2. Split the work into as few tickets as it needs, each one change that
   can be finished alone. Give their order if it matters.
3. In each, state the outcome as the person asking would recognise it,
   what shows it is done, what the change removes, and what is out of
   scope. What code does is shown by a test; how something looks, reads
   or behaves, and what a model does, by running it.
4. Put it where the team keeps tickets:
   - **In the repo:** `.github/idd/features/NN-slug.md`, with four short
     parts: Outcome, Done when, Removes, Out of scope.
   - **In a tracker:** draft it in the team's own conventions, learned
     from a few recent tickets, and show the draft. Create it through
     the tool the team has connected only once the owner confirms. If no
     tool reaches the tracker, hand over the draft.

A ticket is not maintained. If the work changes shape, close it and open
another. When it is done, what was decided goes into the wiki entry, and
a ticket in the repo moves to `features/closed/`, which is a record for
people and is not read as context.
