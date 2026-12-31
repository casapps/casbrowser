# CasBrowser implementation backlog

## Dependency order

The browser engine and security model must precede user-facing browser
features. Web parsing, execution, layout, and media primitives unblock the GUI,
TUI, site compatibility, and download surfaces. Platform and licensing reviews
must precede shipping codec, DRM, and VPN integrations.

## Product foundation

- [ ] Define and implement usable out-of-box defaults for every feature, with
  optional guided setup and complete advanced configuration for power users.
- [ ] Generate the third-party license inventory from `package.lock`, runtime
  container/base-image packages, and the shipped-asset inventory; preserve
  upstream notices for included dependency files and native UI sources, add
  user-visible license screens, and gate the inventory against dependency and
  asset changes.
- [ ] Implement Blood localization for English, Spanish, French, German,
  Italian, and Arabic with synchronized JSON catalogs, named-placeholder and
  CLDR plural validation, localized date/time formatting, and translated GUI,
  TUI, CLI, help, accessibility, and notification text.
- [ ] Complete runtime behavior from AI.md PARTS 3, 4, and 7: desktop GUI
  auto-detection and backend fallback, universal CLI flags, output and color
  rules, full theme tokens, and rotating application/error logs. Embedded
  completion scripts and initialization commands now exist for Bash, Zsh,
  Fish, PowerShell, and pwsh, with shared option/value definitions. Built
  binary completion checks pass in Bash for both option orders; generated
  script behavior still needs equivalent checks in Zsh, Fish, PowerShell, and
  pwsh. `--color` parsing and precedence are implemented and tested, including
  `NO_COLOR`, `TERM=dumb`, config, and TTY behavior; full output styling
  integration remains. `--debug` now writes surface and page-request progress
  to stderr, but rotating application/error logs and a page-request smoke test
  remain. UI mode precedence, Linux per-user path resolution, and
  position-independent `--help`/`--version` recognition are implemented. AI.md
  currently names both `terminal.color` and `output.color` for the stored color
  preference; resolve the spec conflict before changing the config key. Startup
  now records AI.md's `template_version`; missing, invalid, or pre-cutoff
  configuration resets config, search, and site settings to defaults without
  migration, writing the version marker last so interrupted resets retry.
  Existing source contained no migration code to remove; browser-profile import
  remains a separate capability decision.
- [ ] Implement the command grammar and external agent-control surface in
  IDEA.md: bare `casbrowser` opens the automatically selected UI, an optional
  URL/query opens a destination, and `--private` creates an ephemeral session.
  `--ai` must provide full browser control to an external client through MCP
  over stdio, without a model token or network listener; preserve browser
  permissions, site/network policy, private-session cleanup, and separate
  stdout protocol from stderr diagnostics. Add localized help, shell
  completions, command tests, and a containerized protocol/runtime smoke test.
- [ ] Implement native Blood protocol browsing for FTP, FTPS, rsync daemon
  listings, and Gopher. Turn directory/module/menu entries into safe navigable
  browser links and route file transfers through the built-in download
  manager. Support GUI, TUI, CLI, and agent control with the same protocol
  behavior; enforce resource bounds, credential warnings, explicit approval
  for writes/deletes, and the selected Tor/I2P/proxy route on every connection.
  Automatically route `.onion` destinations through Tor and `.i2p` destinations
  through I2P independently of protocol selection. Detect likely scheme typos
  and offer explicit corrections without silently rewriting schemes or
  downgrading TLS. Do not invoke system FTP, rsync, SSH, or other external
  protocol tools.
- [ ] Add built-in accessible error views across GUI, TUI, CLI, and agent
  control. Preserve HTTP status codes per RFC 9110, FTP replies per RFC 959,
  FTPS/TLS failures as distinct causes, Gopher type-3 error items per RFC 1436,
  and documented rsync diagnostics without inventing cross-protocol codes.
  Keep HTTP response bodies available, render only local error chrome, redact
  secrets, and test representative server and transport failure cases.
- [ ] Add safe formatted content views for JSON, YAML, TOML, Markdown, XML,
  CSV, and plain text. Support JSON source/tree views, syntax-highlighted YAML
  and TOML, safe Markdown rendering, MIME-aware selection, malformed-input
  fallback, and binary downloads. Preserve RFC 9457 problem details while
  treating the actual HTTP status as authoritative; add parser, accessibility,
  untrusted-content, and cross-surface tests.
- [ ] Run and resolve the GitHub CI and release workflows on native x64 and
  arm64 runners; verify the published artifact checksums and release flow.
- [ ] Complete automated Renovate updates for Blood package-lock entries. The
  current custom manager tracks `package.blood`'s toolchain version, while
  `package.lock` still needs a verified Blood-aware update path.
- [ ] Complete package, asset, and container distribution setup, including
  verified runtime dependencies, Docker workflows, X11/Wayland smoke support,
  and only the targets that the pinned Blood compiler can build and test. The
  Blood 0.0.25 `ui` backend also needs Vulkan, `wgpu-native` v29, and Linux
  development headers that are absent from the current build/runtime images.
- [ ] Implement the everyday browsing behavior defined in IDEA.md: tabs and
  windows, tab groups, history, session restore, address-bar suggestions,
  find-in-page, site zoom, and print preview. Chrome/Firefox profile migration
  is intentionally unsupported; implement CasBrowser bookmark exchange and
  profile backup/restore under the separate portability task below.
- [ ] Map the compatibility target to explicit modern platform capabilities,
  including service workers and offline apps, WebAssembly, workers, Canvas,
  WebGL/WebGPU, WebRTC, notifications, geolocation, clipboard, and media APIs;
  mark each as stable, experimental, unsupported, or platform-dependent.
- [ ] Define standards conformance gates using Web Platform Tests, Test262,
  media tests, accessibility checks, and representative site testing.
- [ ] Set release acceptance thresholds for standards suites, representative
  site workflows, security regressions, accessibility, startup and page
  performance, memory use, and supported platform coverage.
- [ ] Validate the browser-engine and GUI/TUI feasibility baseline against the
  pinned pre-alpha Blood compiler and documented targets before committing to
  subsystem architecture. Track missing language/runtime, networking, graphics,
  audio/video, and accessibility capabilities as explicit dependencies or
  project-owned work. `package.blood` pins Blood 0.0.25 and the locked direct
  packages are `http`, `tui`, `ui`, `ui.app`, and `html`; that graph has no
  JavaScript runtime or standards DOM/CSS engine. The upstream 0.0.25 release
  identifies itself as a targeted patch release with no new breaking changes
  ([release notes](https://github.com/anomalyco/blood/releases/tag/v0.0.25));
  the upstream standard-library inventory likewise documents web formats but
  no JavaScript engine ([standard library guide](https://github.com/anomalyco/blood/blob/dev/std/README.md)).
- [ ] Design the Blood-owned browser engine architecture, including parser,
  DOM, JavaScript runtime, CSS cascade/layout, painting, networking, storage,
  media, process isolation, and full resource limits. Buffered page fetches now
  reject URL userinfo, follow at most 10 redirects without HTTPS downgrade, and
  cap each response at 64 MiB. HTML tree construction now caps nesting at 256
  levels, with a 4,096-level regression test, and handles common implicit
  heading, anchor, list, definition-list, option, and table structure closures.
  Nested button starts are ignored; broader tree-builder and configurable
  limits remain. CSS descendant
  and child selectors now match through the Blood-owned HTML tree and affect the
  text/link projection; attribute selector operators, explicit ASCII case
  flags, `:root`, simple-selector `:not()`, and
  simple selector lists in `:is()`/`:where()` are also applied. Remaining
  standards selectors and full cascade, layout, and painting pipeline work
  remain.
  Script extraction now records inline/external sources, classic/module type,
  async/defer, nomodule, integrity, and crossorigin metadata; DevTools lists
  script type and loading metadata. A bounded Blood-owned JavaScript lexer now
  reports token and invalid token counts for inline classic/module scripts in
  DevTools. It is not a parser or runtime; escaped line continuations are
  recognized. External scripts are not fetched or executed, and template
  strings, regular-expression literals,
  Unicode identifiers, and full ECMAScript syntax are not implemented.
- [ ] Define GUI and TUI rendering behavior over the shared engine, including
  terminal input, scrolling, forms, canvas, graphics, and accessibility.
- [ ] Specify accessible interaction requirements for the full browser UI and
  page content across GUI and TUI, including keyboard-only use, screen-reader
  exposure, focus navigation, text scaling, and terminal capability limits.
- [ ] Define threat model, site isolation, sandbox boundaries, permission
  prompts, update trust, and secure profile storage.
- [ ] Define profile and session data ownership, isolation, retention, backup,
  export, and recovery behavior, including credentials, passkeys, bookmarks,
  downloads, and private-window state.
- [ ] Define the update and release-channel user experience, including how
  security fixes are delivered, how releases are authenticated, and how users
  inspect supported platform and capability status.

## Browser engine

- [ ] Implement standards-based URL, HTML, CSS, JavaScript, DOM, networking,
  storage, security-origin, and browser API behavior in Blood.
- [ ] Define and test the script sandbox boundary: page JavaScript, workers,
  WebAssembly, and compatibility runtimes have no direct host filesystem,
  process, environment, or socket access. Route all host interaction through
  origin-checked, permission-gated browser APIs with resource limits. Add
  adversarial escape tests for local files, process creation, environment
  reads, network bypass, cross-origin data, and private-session persistence.
- [ ] Implement best-effort, explicitly non-guaranteed legacy web compatibility
  for named HTML 4.01, XHTML 1.0, CSS 2.1, ECMAScript 3/5-era, legacy DOM/forms,
  and quirks-mode test profiles. Add a selectable per-site IE6 compatibility
  profile that emulates selected IE behavior without IE/Trident or direct host
  integration. Add best-effort ActiveX/COM compatibility through a separate
  OS-sandboxed process with per-site capability brokering, virtualized
  filesystem/registry state, network routing through browser policy, publisher
  identity, and user approval or explicit enterprise allowlisting. Bundle and
  integrate the open-source Ruffle Flash emulator as a built-in, click-to-run,
  resource-limited compatibility subsystem; audit its license, update path,
  and WebAssembly integration, and publish a tested ActionScript and API
  compatibility matrix. Add a bundled, click-to-run, sandboxed Java applet
  runtime with brokered capabilities and per-site or enterprise permissions.
  Do not use the system JVM or remote emulator scripts, and do not create a
  general plugin-loading interface. Legacy profiles and controls must not
  weaken the script sandbox or browser security policies.
- [ ] Track stable standards and experimental CSS/web features separately;
  expose experimental status and controls to users.
- [ ] Implement the built-in media player, MP3 and M3U/M3U8 playlist handling,
  HLS where supported, common codecs/containers, subtitles, queues, track
  selection, media extraction, and hardware acceleration. Provide mpv-like
  playback capabilities without invoking the external mpv or yt-dlp tools.
  Verify format interoperability, sandboxing, platform support, and every
  codec/DRM licensing requirement before advertising support.
- [ ] Establish repeatable conformance and interoperability reports tied to
  every supported release baseline.

## Product surfaces and built-in capabilities

- [ ] Implement a GUI with first-class X11 and Wayland support. GUI page links
  now use accessible buttons and navigate through the shared guarded fetch and
  HTML projection path. Session back/forward controls and a localized loading
  status are implemented; persistent history, background network execution,
  the rest of browser controls, and renderer/runtime dependencies remain.
- [ ] Implement a full interactive TUI using the same engine, security policy,
  and browser capabilities as the GUI in local, SSH, and mosh sessions.
- [ ] Implement CLI automation for opening, downloading, and managing browser
  profiles and sessions.
- [ ] Implement the accessible interaction requirements in IDEA.md across
  GUI, TUI, dialogs, menus, and DevTools, including platform accessibility APIs,
  keyboard-only workflows, page semantics, screen-reader announcements, and
  text-scale/contrast/motion preferences.
- [ ] Implement PWA installation and management, service workers, Cache Storage,
  offline navigation, app permissions, and uninstall-time site-data choices
  under the same origin, site-policy, and private-session boundaries.
- [ ] Implement the built-in PDF viewer and document tools in IDEA.md, including
  forms, local annotations, print/export, visible signatures, certificate-based
  signatures where supported, and signature verification without exposing
  private keys.
- [ ] Implement bookmark import/export and encrypted CasBrowser profile
  backup/restore in IDEA.md. Validate archives before atomic restore, exclude
  private and active-session data, and keep Chrome/Firefox profile migration
  unsupported.
- [ ] Implement the enterprise policy and managed-deployment behavior in
  IDEA.md. Authenticate policy updates, explain locked settings to users, retain
  the last valid policy after an invalid update, and preserve core sandboxing.
- [ ] Implement compatibility-first privacy and blocking defaults, core browser
  security protections, per-site controls, adjustable protection strength, and
  safe filter-list management without extension loading. The intended defaults
  are JavaScript enabled, first-party cookies allowed, and third-party cookies
  denied. `src/data/site-policy-seed.csv` records the top 250 Majestic Million domains with
  those values and exact-domain-plus-subdomain scope. `src/site_policy.blood`
  now implements those defaults, label-boundary matching, and most-specific
  matching rules, with tests. It also has a tested line-based settings codec
  and file load/save helpers. GUI Settings > Site exposes global controls and
  add/edit/delete domain rules; the TUI exposes global controls, current-site
  overrides, and saved-rule selection/edit/delete. Both surfaces persist to
  the same per-user `sites.csv` file. The
  packaged seed is loaded in both settings surfaces and saved user rules
  override seed rows; stored policies are not enforced by current navigation,
  JavaScript, or cookie paths.
- [ ] Define and verify default cookie, permission, certificate, and
  site-compatibility behavior so ordinary sites work out of the box while
  advanced users can configure each protection. URL userinfo is rejected at
  fetch and redirect boundaries, direct navigation, page links, bookmarks, and
  search templates; redirect downgrade and loop limits are enforced. Cookie,
  permission, certificate, and broader site-compatibility behavior remains.
  Validate rules against the packaged Mozilla Public Suffix List and enforce
  effective policy in navigation, script, and cookie paths. PSL validation
  now rejects exact and wildcard public suffixes, honors exceptions, and
  permits localhost; the GUI
  editor accepts arbitrary domains. The TUI shows saved rules and can select,
  modify, and delete them; new TUI rules are created for the currently open
  site. The TUI also accepts direct registrable-domain entry, validates it
  against the packaged PSL, and can save a site rule with Ctrl+W.
- [ ] Build developer tools for DOM/CSS inspection, JavaScript debugging,
  network and storage inspection, responsive viewports, and performance and
  accessibility diagnostics across GUI and TUI. GUI and TUI now expose
  bounded DOM element outlines, embedded/inline CSS rules, and selected
  computed CSS properties; script debugging, full computed style/layout data,
  network/storage panels, and other diagnostics remain.
- [ ] Implement GUI appearance controls and platform-aware Auto mode, then
  validate GUI themes for WCAG 2.2 AA contrast, text scaling, keyboard focus,
  non-color state cues, and reduced motion. The TUI already supports the 12
  named dark and 12 named light palettes, and its semantic foreground roles
  pass the 4.5:1 contrast check against all palette surfaces. A preserving JSON
  setting writer now uses the pinned Blood atomic file API and has tests, but
  runtime controls do not call it yet. GUI startup now passes the configured
  dark/light mode to the pinned window API. The TUI runtime exposes
  `set_theme`, but its event loop does not expose the runtime to the app
  callback. Wire both surfaces through supported runtime controls before
  marking theme settings complete.
- [ ] Implement built-in equivalents for the most-used extension capabilities,
  using open-source and self-hostable integrations where available. Store
  listings do not expose one normalized cross-browser top-25 ranking, so this
  research uses each store's current listing metrics and popular/recommended
  pages instead of claiming a shared rank order. The current sample includes
  Chrome listings for Adobe Acrobat, Grammarly, AdGuard, GoFullPage, Bitwarden,
  Dark Reader, React Developer Tools, SponsorBlock, OneTab, and Web Developer;
  Firefox popular/recommended listings include uBlock Origin, Privacy Badger,
  SponsorBlock, LeechBlock NG, FoxyTab, Multi-Account Containers, Cookie
  AutoDelete, ClearURLs, Tab Session Manager, and Tree Style Tab. See the
  [Chrome listings](https://chromewebstore.google.com/category/extensions?hl=en-US),
  and [Firefox popular extensions](https://addons.mozilla.org/en-US/firefox/extensions/?sort=popular).
  Build the browser's own PDF/document tools; ad, tracker, malware and tracking-
  URL protection; password/passkey support; screenshots; page darkening; writing
  and accessibility assistance; tab/session/container management; developer
  tools; downloads/media extraction; proxy/VPN and SSO controls; and video
  enhancements. Use LanguageTool or self-hosted equivalents for writing, and
  the user-owned Bitwarden/KeePass stores for credentials. Do not add coupon or
  translation-service dependencies. Keep AI
  disabled and out of the interface until configured with a user-supplied token
  and endpoint. Support Anthropic and OpenAI-compatible services, including
  self-hosted endpoints; disclose content before sending and protect tokens.
- [ ] Add built-in SSO interoperability for authentik, Keycloak, FreeIPA, and
  on-premises Active Directory/domain environments using supported standard
  authentication protocols.
- [x] Add GUI/TUI Settings for changing the selected search provider and
  validating custom search templates after first run. GUI Settings > Search
  and the TUI Search screen support Scourli, DuckDuckGo, Google, SearXNG, and
  custom templates. Scourli remains the default; settings share the per-user
  `search.json` file with CLI provider configuration.
- [ ] Add Cloudflare DNS over HTTPS as the default and selectable Quad9,
  Google, custom, and CasjaysDev Pi-hole resolver profiles. Add the RedXT
  profile only after its DNS endpoint is deployed and verified.
- [ ] Ensure private windows discard all browser-generated state when the last
  private window closes, including history, cookies, cache, site storage,
  permissions, credential updates, autofill updates, and download records.
- [ ] Implement proxy profiles and per-site routing, plus Tor and I2P support
  with no silent direct-connection fallback for required routes.
- [ ] Integrate WireGuard and OpenVPN where supported without unexpected
  privilege escalation or changes to system-wide network state.
- [ ] Implement resumable/concurrent downloads, torrent and magnet handling,
  and in-process media extraction comparable to yt-dlp for supported services;
  do not invoke or require the external yt-dlp executable.
- [ ] Implement Bitwarden API-compatible password/passkey management and
  interoperability with KeePass apps and user-owned vaults, plus reader and
  dark modes, full-page and region screenshot capture, bookmarks, site
  permissions, and clear security state.
- [ ] Design and verify optional remote bookmark synchronization for self-hosted
  services such as Linkwarden.
- [ ] Verify each named external integration's protocol, authentication,
  credential storage, data exposure, failure behavior, and licensing before
  claiming compatibility, including Linkwarden, Bitwarden-compatible servers,
  KeePass apps, identity providers, search/DNS services, and AI endpoints.

## AI.md defects to resolve without editing the source of truth

- [ ] Reconcile AI.md's references to PART 5 sections named "Docker Rule",
  "Project Layout", and "Pure-Blood Library Stack", and PART 10's "Suggested
  CI Steps"; those section headings are absent from the current AI.md.
- [ ] Resolve the Runtime Assets rule, which permits explicitly packaged
  runtime files when Blood embedding is undocumented, against the checklist
  requirement that all assets be embedded and the binary run alone offline.

## Release readiness

- [ ] Review all third-party package licenses, codec patent/distribution terms,
  DRM vendor terms, and required notices before distribution.
- [ ] Verify the supported platform matrix, security behavior, accessibility,
  browser compatibility, and documented limitations for each release.
