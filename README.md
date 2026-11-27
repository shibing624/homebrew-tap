# shibing624/homebrew-tap

Homebrew tap maintained by [@shibing624](https://github.com/shibing624).

## Available Casks

### `agentica`

Desktop app for [Agentica](https://github.com/shibing624/agentica) — local AI agent
workbench (Desktop, Web, CLI and IM over one `~/.agentica`) with a bundled Python
runtime. Supports Apple Silicon (`arm64`) and Intel (`x64`) Macs (macOS 11+).

Project: <https://github.com/shibing624/agentica> · Download page: <https://shibing624.github.io/agentica/desktop/>

```bash
# Install (automatically clears com.apple.quarantine — no manual xattr needed)
brew install --cask shibing624/tap/agentica

# Upgrade
brew upgrade --cask shibing624/tap/agentica

# Uninstall
brew uninstall --cask shibing624/tap/agentica
```

`Casks/agentica.rb` is synced automatically from the latest GitHub Release by
`.github/workflows/sync-agentica.yml`.

## Available Formulae

### `treesearch`

Structure-aware document search CLI built with Rust. Indexes files into a local
SQLite FTS5 database and searches by document structure instead of chunked text.

Project: <https://github.com/shibing624/TreeSearch>

```bash
brew tap shibing624/tap
brew install treesearch
ts --help
```

The `treesearch` formula in this tap is generated and pushed automatically by
[`cargo-dist`](https://github.com/axodotdev/cargo-dist) on every TreeSearch
release tag.
