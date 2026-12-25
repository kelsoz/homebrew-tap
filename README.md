# Homebrew Tap for Folio Flow

Official Homebrew tap for [Folio Flow](https://github.com/kelsoz/Folio-Flow) on macOS (Apple Silicon + Intel Universal).

## Install

```bash
brew tap kelsoz/tap
brew install --cask folio-flow
```

Or in a single command:

```bash
brew install --cask kelsoz/tap/folio-flow
```

## Update

```bash
brew upgrade --cask folio-flow
```

## Gatekeeper Note

Folio Flow is ad-hoc signed (not notarized with an Apple Developer ID). This cask runs `xattr -cr` automatically in `postflight_steps` after installation. If macOS Gatekeeper still prompts on first launch, run:

```bash
xattr -cr "/Applications/Folio Flow.app"
```
