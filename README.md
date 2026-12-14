# Homebrew tap

This tap tracks stable [git-ez](https://github.com/nico97118/git-ez) releases for
macOS and Linux on Intel/AMD x86-64 and ARM64. It installs the official binary,
manual and license documents without compiling Go.

## Availability

Installation requires the first stable formula PR to land on `main`.
Until then, use the [release archives](https://github.com/nico97118/git-ez/releases).
Alpha, beta and release candidate tags are excluded even if marked as latest.

Once `Formula/git-ez.rb` is available, run the following commands.

```sh
brew install nico97118/tap/git-ez
git ez --version
brew test nico97118/tap/git-ez
```

Use `brew update && brew upgrade git-ez` to upgrade and `brew uninstall git-ez`
to remove the package.

## Maintainers

The [upstream Homebrew workflow](https://github.com/nico97118/git-ez/actions/workflows/homebrew.yml)
verifies the published assets and proposes a formula on a `git-ez-vX.Y.Z` branch.
Install the [GitHub App](https://github.com/nico97118/git-ez/blob/main/docs/maintainers/homebrew-tap.md)
on this repository only. Its key belongs in the upstream `release` environment.
No App key or personal token is needed in this tap.

Review the version and the changes before merging. Require **Verify stable formula**
and the four **Formula** checks on `main`. CI compares the proposed file byte for
byte with the pinned upstream renderer and official checksums, then audits,
installs, tests and uninstalls it on each platform. Update the renderer commit
in `.github/workflows/formula.yml` when upstream changes the formula format.
Before the first release, only policy tests run. Removing a published formula
fails verification.

### Manual recovery

If the App is unavailable, use a clean branch and a trusted checkout of git-ez
at `../git-ez` (or set `GIT_EZ_SOURCE`). Use GitHub CLI, Python 3.12+, `ar`
and `bsdtar`. Replace the example tag with the published stable version.

```sh
git switch -c git-ez-vX.Y.Z origin/main
scripts/prepare-formula.sh vX.Y.Z
python3 scripts/verify_formula.py ../git-ez
git add Formula/git-ez.rb
git diff --cached
```

Commit and submit the result for the same PR checks. The preparation script
only writes the local formula. It downloads the full release for upstream
verification and removes temporary files on exit.

## License

[GPL-3.0-only](LICENSE)
