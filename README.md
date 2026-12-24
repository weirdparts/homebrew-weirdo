# Weirdware Homebrew tap

Install the Weirdo CLI on macOS or Linux to build and upload projects from your terminal.

```sh
brew install weirdparts/weirdo/weirdo
weirdo --version
```

On macOS 13 or later, you can also install Weirdware Desktop. It includes its
own copy of the CLI, so you can start with just the app.

```sh
brew install --cask weirdparts/weirdo/weirdo-desktop
```

Stay online for the first build. [Choose your board](https://docs.weirdware.net/)
to try a starter project.

## Updating the tap

After publishing the CLI, desktop downloads and `SHA256SUMS`, run
`python3 scripts/update.py 0.1.0` with the published version. The script
downloads all six packages anonymously and verifies each checksum before
writing the formula and cask. Review both files and test the packages before
committing.
