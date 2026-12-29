# IDD: Intent-Driven Development

[![Artifacts: Markdown](https://img.shields.io/badge/Artifacts-Markdown-d97706?style=for-the-badge)](#what-it-installs)
[![License: LGPL-3.0](https://img.shields.io/badge/License-LGPL--3.0-111827?style=for-the-badge)](#license)

Write applications, not source code.

> IDD is not a runtime wrapper around the model. IDD is the
> natural-language layer where applications are now authored, reviewed,
> and maintained.

A model can now build and maintain most software from a conversation. What
it cannot do is know what you meant, or remember what you decided. IDD
keeps those two things in your repository, in plain Markdown:

- **The premise**: in your own words, what this is and what must stay
  true.
- **The wiki**: one short entry per concept, saying what was decided, why,
  and what must hold.

A contract of about 400 words tells the model to read them, keep them
true, and treat code that contradicts them as the defect. How to do the
work is left to the model.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/dan1hc/idd/main/install.sh | bash
```

Then run `/idd-init`, or ask your tool to follow
`.github/prompts/idd-init.prompt.md`. It asks for your premise and
gathers the decisions already made, from the history, the docs and the
tool's own memory. It works in a new repository or an old one.

After that, just work. When you decide something, the decision and its
reason land in the wiki with the change.

## What it installs

```text
CLAUDE.md                       the contract, between markers
.cursorrules                    the same
.github/copilot-instructions.md the same
.github/prompts/
├── idd-init.prompt.md          set up a repository
└── idd-feature.prompt.md       open a ticket, if your team uses them
.github/idd/
├── premise.md                  yours to write
└── wiki/                       one entry per concept
```

What IDD adds to a shared file stays between `<!-- idd:begin -->` and
`<!-- idd:end -->`. The rest of the file is kept as it is, and running
the installer again replaces only what is between the markers.

## The contract

The [whole of it](.github/copilot-instructions.md) is eight rules:

1. The premise is the owner's.
2. Code that contradicts the premise or a decision is the defect.
3. Record what the code cannot show.
4. Keep entries true.
5. Prove it for real.
6. A correction made twice becomes a check.
7. A second fix to one mechanism means the mechanism is the fault.
8. Delete.

## Why it is this short

Earlier versions told the model how to work: gates, hooks, a specification
and a failing test for every criterion, a grammar of anchors into the
code, a sweep after every change. Each version since has removed some of
that, because models came to do it unasked, or because the rule did harm.

What they still can't do is recover a decision nobody wrote down. So the
part that lasts is the intent, and the contract around it should shrink
as models improve. The reasons for each cut are in
[the wiki](.github/idd/wiki/the-contract.md).

If you work with weaker models and want the longer contract,
[v7.0.0](https://github.com/dan1hc/idd/tree/v7.0.0) is still there.

## Tickets

Optional, for teams that agree and review work through them. `/idd-feature`
opens one, in the repository or in your own tracker through whatever tool
you have connected. A ticket is small, is not maintained, and closes: what
it decided goes into the wiki.

## Upgrading from v7

Run the installer again. It replaces the contract and leaves your files
alone. It names the files v8 no longer uses, which you can delete. Your
`architecture.md`, `conventions.md` and `learned.md` still count: the
contract ranks them with the wiki. Fold them into it when it suits you,
and drop whatever a search of the code would show.

## License

[LGPL](LICENSE)
