# Weirdware Homebrew tap

The tap is being prepared for the [first Weirdo release](https://github.com/weirdparts/weirdo/releases).
Until the packages are available, follow the [source installation guide](https://docs.weirdware.net/start/install/).

## Updating the tap

After publishing the CLI, desktop downloads and `SHA256SUMS`, run
`python3 scripts/update.py 0.1.0` with the published version. The script
downloads all six packages anonymously and verifies each checksum before
writing the formula and cask. Review both files and test the packages before
committing.
