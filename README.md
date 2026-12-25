# homebrew-tap

Personal [Homebrew](https://brew.sh) tap for `zhnd`'s macOS apps.

## Apps

### [Alder](https://github.com/zhnd/alder)

Desktop app for git worktrees and changes made by coding agents.

```sh
brew install --cask zhnd/tap/alder
```

### [Rubric](https://github.com/zhnd/rubric)

Native macOS PDF reader for academic papers and ebooks with A2A AI agent and system translation.

```sh
brew install --cask zhnd/tap/rubric
```

## Upgrading

```sh
brew upgrade --cask zhnd/tap/alder
brew upgrade --cask zhnd/tap/rubric
```

## Gatekeeper Note

These apps are not notarized by Apple. Because Homebrew 5+ removed `--no-quarantine`, if macOS blocks opening an app after installation, remove the quarantine attribute manually:

```sh
xattr -dr com.apple.quarantine /Applications/Alder.app
xattr -dr com.apple.quarantine /Applications/Rubric.app
```
