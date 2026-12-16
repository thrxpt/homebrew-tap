# homebrew-tap

Homebrew tap for [Klip](https://github.com/thrxpt/Klip).

## Install

Install Klip on macOS 14.0 or later with Homebrew.

```bash
brew install --cask thrxpt/tap/klip
```

Klip builds are ad-hoc signed without an Apple Developer ID certificate. Clear the quarantine attribute before opening Klip for the first time.

```bash
xattr -dr com.apple.quarantine /Applications/Klip.app
```

## Upgrade

Upgrade Klip to the latest release with Homebrew.

```bash
brew upgrade --cask thrxpt/tap/klip
```

When upgrading between ad-hoc signed builds, remove and re-add **Klip** in **System Settings -> Privacy & Security -> Accessibility**.
