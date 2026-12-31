# CasBrowser

[![CI](https://github.com/casapps/casbrowser/actions/workflows/ci.yml/badge.svg)](https://github.com/casapps/casbrowser/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/license-MIT%20source%20%7C%20GPL--3.0%20binaries-blue.svg)](LICENSE.md)
[![Docs](https://img.shields.io/badge/docs-repository-blue.svg)](docs/)

## About

CasBrowser is an early-stage browser project written in Blood. It is building
its own web engine and shared GUI, TUI, and CLI surfaces. It does not embed a
third-party browser engine. It is not yet a standards-compliant browser and
does not yet run page JavaScript.

## Features

The current implementation fetches HTTP or HTTPS through Blood's HTTP/TLS
packages and uses a partial Blood HTML tokenizer and tree builder to extract
page titles, visible text, numbered ordered-list items, bulleted unordered-list
items, and visible anchor destinations. Hidden ordered-list items do not consume
a displayed number.
CSS support covers inline declarations and embedded style rules with element,
class, ID, attribute, `:root`, and simple-selector `:not()` matching. Attribute
selectors support the `i` and `s` case flags. `:is()` and `:where()` support
simple selector lists. General CSS layout is not implemented. The TUI displays
the title, text, URL, and visible link destinations in a scrollable terminal
screen. `n` selects the next link, `o` opens it, `b` and `f` move backward and
forward through visited pages, `l` shows the license document, and `q` closes
the TUI. Link navigation resolves relative URLs and only opens HTTP or HTTPS.
URLs with embedded username/password userinfo are rejected at the network
boundary and before navigation, bookmark storage, or search-provider use.
Page fetches follow at most 10 HTTP redirects, refuse HTTPS-to-HTTP downgrade,
and cap each response at 64 MiB while the renderer buffers document text.
Startup validates the packaged English, Spanish, French, German, Italian, and
Arabic locale catalogs.

The native GUI adapter is written against Blood's `ui` and `ui.app` packages
and displays the same fetched title, text, URL, and links. Its Settings screens
include site policy controls and search-provider selection. The current Linux
build does not yet ship the required Vulkan, `wgpu-native`, Wayland, and X11
runtime dependencies, so `--ui gui` is not usable in this build. Full browser
navigation and browser controls are still being implemented.

Scourli at `https://scour.li` is the default search provider, so first
navigation does not ask for setup. Custom endpoints use one `{query}` marker
in a full HTTP(S) URL. Search terms can be passed as the positional argument
in CLI or TUI mode. Provider settings are saved in the per-user `search.json`
file. In the GUI, use Settings > Search; in the TUI, press `s` for Settings >
Site and `p` for Search. The TUI uses Ctrl+1 through Ctrl+5 to select Scourli,
DuckDuckGo, Google, SearXNG, or a custom template, then Ctrl+W to save. Search
templates are validated before saving.

Standards-complete HTML parsing, CSS cascade and layout, JavaScript, interactive
GUI controls, browser storage, site isolation, and the other browser features
are still being implemented.

The pinned Blood TLS and cryptography implementation is early pre-alpha and
unaudited. CasBrowser is not ready for production or sensitive browsing, and
does not claim an independent security audit.

## Installation

Release packages are not available yet. Development requires Docker and the
`casjaysdev/blood:latest` image. Build the local runtime image with:

```sh
make docker
```

## Usage

Scourli is configured as the default provider. Fetch a page and print its
extracted text:

```sh
docker run --rm casbrowser:local https://example.org/
```

Open the same fetched text in the interactive TUI:

```sh
docker run --rm -it casbrowser:local --tui https://example.org/
```

Use `n` to select the next visible link and `o` to open it. Use `b` and `f` to
move backward or forward through pages visited in this TUI session. Press `l`
to show or hide the license document and `q` to close the TUI. An interactive
terminal selects the TUI automatically. Piped output, CI, `TERM=dumb`, or a
non-empty `NO_COLOR` selects the CLI. Use `--ui tui` or `--ui cli` to choose
explicitly.

In the TUI, press `m` to save the current page and `g` to open or close the
bookmark list. In the list, `n` selects a bookmark, `o` opens it, and `g`
returns to the page.

Open Settings > Site with `s`. Enter a registrable domain to create or edit a
rule; the rule applies to that domain and its subdomains. Use Ctrl+W to save,
`r` to select a saved rule, and `d` to delete the entered rule. JavaScript and
first-party/third-party cookie controls update the selected domain.

Open the current document's DOM, CSS, and script outline with the TUI `d` key
or the GUI Developer tools button. It lists element nesting, text-node sizes,
embedded selectors, inline declarations, selected resolved CSS values, and
script type/loading metadata. Inline classic and module scripts also show
bounded lexical token and invalid-token counts. This does not parse or execute
JavaScript, fetch external scripts, or provide full computed styles and layout
metrics.

Manage local bookmarks from the CLI:

```sh
docker run --rm casbrowser:local --bookmark https://example.org/
docker run --rm casbrowser:local --bookmarks
docker run --rm casbrowser:local --remove-bookmark https://example.org/
```

Change the search provider without an interactive prompt. Built-in providers
include `scourli`, `duckduckgo`, and `google`; custom, SearXNG, and alternate
Scourli providers require an HTTP(S) template containing exactly one
`{query}` placeholder:

```sh
docker run --rm casbrowser:local --set-search-provider duckduckgo
docker run --rm casbrowser:local --set-search-provider scourli
docker run --rm casbrowser:local --set-search-template searxng 'https://search.example/search?q={query}'
docker run --rm casbrowser:local --set-search-template custom 'https://search.example/?q={query}'
```

Templates are validated before saving. Search settings use the config directory
listed below.

Show the version, commit marker, and build date generated by the Makefile from
release metadata:

```sh
docker run --rm casbrowser:local --version
```

Print the complete license and attribution document from the packaged runtime
asset:

```sh
docker run --rm casbrowser:local --licenses
```

`--credits` is an alias. An interactive terminal opens the scrollable TUI
license view automatically; use `--ui cli` to force plain output.

Install built-in completions into the current shell, or print a script for a
specific shell:

```sh
eval "$(casbrowser --shell init)"
casbrowser --shell completions bash
```

Bash, Zsh, Fish, PowerShell, and pwsh scripts query CasBrowser for current
option candidates. POSIX `sh`, `dash`, and `ksh` receive a safe no-op from
`--shell init`; completion scripts are unavailable for those shells.

`--color auto|on|off` resolves terminal color policy. `auto` follows stdout
TTY detection and the `terminal.color` config value; non-empty `NO_COLOR` always
disables color, and `TERM=dumb` disables it unless `--color on` is explicit.
Current CLI page text is plain. When color is disabled or stdout is not a
TTY, CasBrowser uses CLI text instead of the TUI. `--debug` writes the
selected surface and page-request progress to stderr.

## GUI and terminal modes

The native GUI adapter shows the page title, URL, extracted text, and
clickable HTTP(S) links. Opening a link fetches it through the same guarded
network path used by TUI navigation. Back and forward controls use session
history, and navigation displays a localized loading status while requests
run. Persistent history and the remaining browser controls are not implemented
yet. The current Linux build lacks the renderer and window-system runtime
dependencies needed to open it. Those dependencies and the X11 and Wayland
paths remain under implementation and validation. The TUI works in a local
terminal or a remote SSH, mosh, or other session that
provides an interactive TTY. Non-interactive use selects CLI text output.
Startup applies this priority: `--ui` (or `--tui`), the `ui` key in
`config.json`, `CASBROWSER_UI`, then automatic TUI or CLI detection. Automatic
GUI selection is not enabled in this build.

## Configuration

The selected search provider is stored in
`$XDG_CONFIG_HOME/casapps/casbrowser/search.json`, or
`$HOME/.config/casapps/casbrowser/search.json` when `XDG_CONFIG_HOME` is unset.
Bookmarks are stored locally in
`$XDG_DATA_HOME/casapps/casbrowser/bookmarks.txt`, or
`$HOME/.local/share/casapps/casbrowser/bookmarks.txt` when `XDG_DATA_HOME` is
unset. Linkwarden synchronization is not implemented yet.
`config.json` stores browser interface preferences; its `ui` key accepts
`gui`, `tui`, or `cli`. `CASBROWSER_UI` is used when the config has no valid
`ui` value, and explicit command-line selection takes priority over both.
The TUI supports the 12 named dark and 12 named light palettes from IDEA.md.
Set the `palette` key in `config.json` or use `CASBROWSER_PALETTE`; palettes
change browser chrome only and do not alter page colors. GUI palette controls
are not implemented yet.
Locale selection follows `LC_ALL` and `LANG`; the default locale is English.
CasBrowser does not migrate configuration schemas. A missing or invalid
`template_version`, or one older than reset cutoff `202612301451`, causes
startup to recreate `config.json`, `search.json`, and `sites.csv` with
defaults and print one warning naming the recorded and current versions.
Users must reconfigure their settings after this reset.
The browser settings surface is named **Settings**. GUI Settings > Site
supports global JavaScript and cookie controls plus add, edit, and delete
site-domain rules. The TUI supports global controls, current-site overrides,
and selection, modification, and deletion of saved site rules. These settings
are saved in `sites.csv`; policy enforcement in navigation, JavaScript, and
cookies is still in progress. The
packaged top-250 seed loads in GUI and TUI Settings > Site. Development builds
look for it under `/usr/share/casbrowser/data`; set `CASBROWSER_DATA_DIR` to
the artifact `data` directory to use the locally packaged copy. The seed and
its ranking provenance are documented in
[`docs/site-policy-seed.md`](docs/site-policy-seed.md).

The bundled site list is derived from the Majestic Million published by
Majestic-12 Ltd. under CC BY 3.0. CasBrowser selects its first 250 global ranks,
lowercases the domain names, and adds its own policy defaults. See
[`LICENSE.md`](LICENSE.md) for attribution and the license link.
Custom site rules are also checked against Mozilla's Public Suffix List; its
version, MPL 2.0 license, and source are documented in
[`docs/public-suffix-list.md`](docs/public-suffix-list.md).

## Development

All Blood commands run in Docker. The Makefile provides the project workflow:

```sh
make build
make release
make docker
make test
```

Build products, package caches, and test artifacts are stored in the
project-scoped temporary directory outside the checkout.

## Testing

Run the Blood check, lint, and test suite through the Makefile:

```sh
make test
```

This command runs the pinned Blood toolchain in Docker; do not invoke Blood
directly on the host.

## License

Source files are MIT licensed. Built binaries are GPL-3.0-or-later. See
[`LICENSE.md`](LICENSE.md) for the terms and third-party attribution details.
