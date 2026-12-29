# Installing

`install.sh` puts the contract into the files that tools read, and an
empty premise where there is none. It runs again to upgrade.

## Decisions

- **2026-09, between markers.** What IDD adds to a shared file sits
  between `idd:begin` and `idd:end`, and the rest is kept byte for byte.
- **2026-12-29, the Copilot file too.** Until v7 the installer replaced
  `.github/copilot-instructions.md` whole, and with it anything a team had
  written there, against the premise. Now it is fenced like the others.
- **2026-12-29, it deletes nothing.** Files that v8 no longer uses are
  named, for the owner to delete. A contract from before the markers is
  removed only where it is an exact copy; otherwise the owner is told.

## Proving a change to it

Run it, with `IDD_BASE_URL` set to a `file://` path of the working tree:
in an empty directory, twice; over an earlier release; where a team has
its own text in each file; and with a download that fails.

## Releasing

A push to `main` releases, by commit message (`feat!:` with a
`BREAKING CHANGE:` paragraph for a major version), and the installer
serves `main`.
