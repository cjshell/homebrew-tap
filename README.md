# Homebrew tap for cjsh

![Version](https://img.shields.io/github/v/release/cjshell/cjsh?label=version&color=blue)
[cjsh](https://github.com/cjshell/cjsh)

Install CJ's Shell on macOS or Linux.

```sh
brew install cjshell/tap/cjsh
```

For a development build, use `brew install --HEAD cjshell/tap/cjsh-dev` instead.
Both formulas install the same `cjsh` command.

**Already use `CadenFinley/tap`?** [Update or migrate your installation](MIGRATION.md).

## Issues

Report [installation issues](https://github.com/cjshell/homebrew-tap/issues) here.
Report [shell issues](https://github.com/cjshell/cjsh/issues) in the main repository.

## Releases

The [update workflow](.github/workflows/update.yml) requests a check for a new cjsh release every ten minutes. GitHub can delay or skip these checks.
It checks the signature of the release checksums, installs and tests the new formula, and then merges the change.

To start the update immediately, run `gh workflow run update.yml -R cjshell/homebrew-tap`.
If a check fails, the workflow keeps the change on an `update/` branch. The schedule does not try that version again.
Correct the cause, and then start the workflow manually.

GitHub stops the schedule after 60 days without a commit. Start the workflow manually then.
