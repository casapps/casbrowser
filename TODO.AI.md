# CasBrowser implementation backlog

## Dependency order

The browser engine and security model must precede user-facing browser
features. Web parsing, execution, layout, and media primitives unblock the GUI,
TUI, site compatibility, and download surfaces. Platform and licensing reviews
must precede shipping codec, DRM, and VPN integrations.

## Product foundation

- [ ] Define and implement usable out-of-box defaults for every feature, with
  optional guided setup and complete advanced configuration for power users.
- [ ] Resolve the first-run search-provider flow against the no-setup default:
  keep a usable provider available while determining whether choosing or
  configuring another provider is required or optional during onboarding.
- [ ] Generate the third-party license inventory from `package.lock`, runtime
  container/base-image packages, and the shipped-asset inventory; preserve
  upstream notices, add user-visible license screens, and gate the inventory
  against dependency and asset changes.
- [ ] Implement Blood localization for English, Spanish, French, German,
  Italian, and Arabic with synchronized JSON catalogs, named-placeholder and
  CLDR plural validation, localized date/time formatting, and translated GUI,
  TUI, CLI, help, accessibility, and notification text.
- [ ] Implement and test runtime mode selection, per-user paths, layered config,
  universal CLI flags, shell completion and initialization, output and color
  rules, theme tokens, and rotating application/error logs from AI.md PARTS 3,
  4, and 7.
- [ ] Run and resolve the GitHub CI and release workflows on native x64 and
  arm64 runners; verify the published artifact checksums and release flow.
- [ ] Complete automated Renovate updates for Blood package-lock entries. The
  current custom manager tracks `package.blood`'s toolchain version, while
  `package.lock` still needs a verified Blood-aware update path.
- [ ] Complete package, asset, and container distribution setup, including
  verified runtime dependencies, Docker workflows, X11/Wayland smoke support,
  and only the targets that the pinned Blood compiler can build and test.
- [ ] Define the everyday browser capability inventory behind the Chrome and
  Firefox parity target, including tabs and windows, session restore, history,
  address-bar behavior, find and zoom, printing, profile management, and
  import/export. Record whether browser-profile migration from Chrome/Firefox
  is supported and which user data it can safely carry.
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
  project-owned work.
- [ ] Design the Blood-owned browser engine architecture, including parser,
  DOM, JavaScript runtime, CSS cascade/layout, painting, networking, storage,
  media, process isolation, and resource limits.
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
- [ ] Track stable standards and experimental CSS/web features separately;
  expose experimental status and controls to users.
- [ ] Implement media playback, codecs, encrypted-media support, and
  acceleration with verified platform and license availability.
- [ ] Establish repeatable conformance and interoperability reports tied to
  every supported release baseline.

## Product surfaces and built-in capabilities

- [ ] Implement a GUI with first-class X11 and Wayland support.
- [ ] Implement a full interactive TUI using the same engine, security policy,
  and browser capabilities as the GUI in local, SSH, and mosh sessions.
- [ ] Implement CLI automation for opening, downloading, and managing browser
  profiles and sessions.
- [ ] Implement compatibility-first privacy and blocking defaults, core browser
  security protections, per-site controls, adjustable protection strength, and
  safe filter-list management without extension loading.
- [ ] Define and verify the default privacy, cookie, permission, certificate,
  and site-compatibility behavior so ordinary sites work out of the box while
  advanced users can configure each available protection.
- [ ] Build developer tools for DOM/CSS inspection, JavaScript debugging,
  network and storage inspection, responsive viewports, and performance and
  accessibility diagnostics across GUI and TUI.
- [ ] Implement Auto, Dark, and Light appearance modes plus 12 dark palettes
  (Onyx, Graphite, Midnight Navy, Twilight Purple, Deep Space, Ocean, Forest,
  Ember, Burgundy, Teal, Solarized Dark, High Contrast Dark) and 12 light
  palettes (Snow, Paper, Warm Ivory, Cloud, Silver Slate, Sky, Lavender, Rose,
  Seafoam, Sage, Solarized Light, High Contrast Light). Keep page rendering
  independent from browser chrome themes and validate palettes against WCAG 2.2
  AA contrast, text scaling, keyboard focus, non-color state cues, and reduced
  motion.
- [ ] Implement the built-in feature equivalents identified from current
  Chrome and Firefox extension rankings, using open-source and self-hostable
  integrations where available: PDF/document tools; malware and URL
  protection; remote desktop; writing and accessibility assistance; enterprise
  SSO; site/tab automation; screenshots; dark display; and built-in video
  enhancements. Do not add coupon or translation-service dependencies. Keep AI
  disabled and out of the interface until configured with a user-supplied token
  and endpoint. Support Anthropic and OpenAI-compatible services, including
  self-hosted endpoints; disclose content before sending and protect tokens.
- [ ] Add built-in SSO interoperability for authentik, Keycloak, FreeIPA, and
  on-premises Active Directory/domain environments using supported standard
  authentication protocols.
- [ ] Ask the user to select DuckDuckGo, a SearXNG or Scourli instance, a
  custom self-hosted provider, or another custom search endpoint on first run;
  keep Google Search as an explicit user-configured choice.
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
  and built-in media extraction comparable to yt-dlp for supported services.
- [ ] Implement Bitwarden API-compatible password/passkey management and
  interoperability with KeePass apps and user-owned vaults, plus reader and
  dark modes, full-page and region screenshot capture, bookmarks, site
  permissions, and clear security state.
- [ ] Keep bookmarks usable locally by default and design optional remote sync
  integrations for self-hosted services such as Linkwarden.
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
