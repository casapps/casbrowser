## Project description

CasBrowser is a standards-focused web browser written in Blood. It provides a
full browser experience as both a native GUI and an interactive terminal UI,
with a command-line surface for automation. Its web platform implementation is
developed as part of this project; it does not embed or delegate page rendering
to Chromium, Gecko, WebKit, or another third-party browser engine.

The project aims for feature parity with current Chrome and Firefox while
adding privacy, networking, and download tools as built-in browser features.
Compatibility claims are tied to named browser releases and published
conformance results. “Latest” means the current stable web platform at each
CasBrowser release; experimental CSS and web features are identified as
experimental and do not count as stable standards conformance.

## Project variables

project_name: casbrowser
project_org: casapps
internal_name: casbrowser
internal_org: casapps
app_name: CasBrowser
package_name: casbrowser

## Business logic

**Target users:**
- People who need a standards-capable browser in a graphical desktop or terminal
- People who want privacy and network routing controls built into their browser
- Developers who need a browser with observable, repeatable standards tests

**Surfaces:**
- GUI: yes; Linux X11 and Wayland
- TUI: yes; interactive terminal browser with the same browser capabilities and
  behavior as the GUI, presented within terminal display constraints
- CLI: yes; automation, opening URLs, downloads, and browser management. Running
  `casbrowser` opens the browser using automatic UI detection; an optional
  positional URL or search query opens that destination.
- Agent control: yes; `casbrowser --ai` starts a foreground Model Context
  Protocol (MCP) server over stdio for an external agent client. It controls a
  CasBrowser session through structured tools and does not invoke the optional
  provider-backed in-browser AI.
- Session support: the same browser features and behavior are available in
  local, SSH, and mosh sessions. GUI and TUI are presentation surfaces over the
  same capabilities. Automatic mode selection follows AI.md; a GUI can also be
  explicitly selected when a usable display transport is available.

**Features:**
- **Web platform**: HTML, CSS, JavaScript, DOM, networking, storage,
  accessibility, media, and browser APIs targeted at current Chrome and Firefox
  feature parity. Standards support is measured against versioned conformance
  suites and real-site compatibility, not asserted as an unqualified 100% claim.
- **Everyday browsing**: manage multiple tabs and windows, including opening,
  closing, duplicating, pinning, reordering, and moving tabs between windows.
  Provide tab groups with names and colors, a searchable open-tab list, and
  controls to mute, reload, and close tabs. Keep a local history with search,
  per-entry and per-site deletion, date-range clearing, and clear-all controls.
  Restore the previous session on request and let users choose whether startup
  opens a blank page, the home page, or the prior session. The address bar
  combines URL entry with search and offers suggestions from history, bookmarks,
  and open tabs; users can disable each suggestion source. Provide find-in-page
  with next/previous match, match count, case and whole-word options; per-site
  zoom with reset; and print preview with page range, orientation, margins,
  scale, headers/footers, and background graphics controls. Save-to-PDF is
  available from print preview.
- **Accessible interaction**: expose browser controls and page content through
  platform accessibility APIs, including names, roles, values, states, focus,
  and supported actions. Support keyboard-only operation and predictable focus
  order throughout GUI, TUI, dialogs, menus, and DevTools. Expose page headings,
  landmarks, links, form labels, validation errors, and live-region updates to
  assistive technology. The TUI provides a linear, screen-reader-friendly
  navigation mode with announced focus and status changes. Users can adjust
  text scale, contrast, motion, and announcement verbosity; content remains
  usable without color or pointer input. If a platform lacks a native
  accessibility adapter, retain equivalent CLI commands for browser controls
  and report the platform limitation clearly.
- **Progressive web apps and offline use**: recognize valid web app manifests
  and offer an explicit install action that opens the site in an app-style
  window with a user-visible origin and security indicator. Let users manage,
  launch, and uninstall installed web apps from Settings and the application
  launcher. Implement service workers, Cache Storage, and offline navigation
  according to the supported standards baseline and origin-isolation rules.
  Site storage remains governed by site settings and private-session lifetime.
  Ask before granting notifications, background sync, or other background
  capabilities; show and allow revocation of each grant in Settings > Site.
  Offline state is clearly indicated, and failed offline navigation offers
  retry or return to the site's available offline page when one exists. On
  uninstall, let users choose whether to remove that app's site data as well.
- **Legacy web compatibility**: provide best-effort support for common
  late-1990s and 2000s content alongside current standards; legacy compatibility
  is not guaranteed. Track HTML 4.01, XHTML 1.0, CSS 2.1, ECMAScript 3/5-era
  behavior, legacy DOM and forms, and quirks mode against named tests and
  representative archived sites. Include a selectable, per-site IE6
  compatibility profile for enterprise systems; emulate selected IE6 behavior
  in CasBrowser's own engine and provide best-effort ActiveX/COM compatibility
  through the isolated host described below. Do not load IE/Trident or expose
  native controls directly inside the browser process.
- **ActiveX/COM compatibility**: support legacy controls through a separate,
  per-site compatibility host with OS-level process isolation and a
  deny-by-default capability broker. Controls never run in the browser process
  and cannot directly access the host filesystem, registry, credentials,
  processes, devices, or network. Required legacy APIs are virtualized or
  mediated through explicit browser permissions and user or enterprise policy.
  Treat control packages as untrusted code; show publisher identity, require
  per-site user approval or an explicit enterprise allowlist, and keep controls
  isolated from the normal browser profile. Compatibility remains best-effort
  and is not guaranteed for every control or platform.
- **Java applet compatibility**: include a built-in Java applet runtime behind
  a separate, resource-limited sandbox and browser capability broker. Never use
  the system JVM or expose applet file, process, environment, device, or network
  access directly. Applets are click-to-run by default, can be allowed per site
  or by explicit enterprise policy, and receive only brokered APIs. Legacy
  Java compatibility is best-effort and does not promise every applet works.
- **Flash compatibility**: bundle an open-source Ruffle-based Flash/SWF runtime
  as a built-in compatibility subsystem, never as an extension, separate
  executable, or remotely loaded script. Run it in a resource-limited sandbox
  with no direct OS access and route its network and storage through
  browser-controlled, origin-bound APIs. Flash content is click-to-run by
  default and can be allowed per site in Settings. Flash compatibility is
  best-effort and not guaranteed. Publish a tested support matrix; Ruffle's
  ActionScript and API coverage varies, so do not claim that every Flash movie
  works. Review and ship its required license notices.
- **Experimental web features**: current experimental CSS and web-platform
  features are discoverable, clearly marked, and controllable by the user.
- **Themes**: retain Auto, Dark, and Light modes, and add 12 named dark themes
  and 12 named light themes for the browser interface. Dark themes: Onyx,
  Graphite, Midnight Navy, Twilight Purple, Deep Space, Ocean, Forest, Ember,
  Burgundy, Teal, Solarized Dark, and High Contrast Dark. Light themes: Snow,
  Paper, Warm Ivory, Cloud, Silver Slate, Sky, Lavender, Rose, Seafoam, Sage,
  Solarized Light, and High Contrast Light. These are original color palettes
  based on recurring popular styles in Chrome and Firefox theme listings; do not
  bundle third-party theme artwork. Keep browser chrome theming separate from
  webpage rendering; page darkening remains a distinct user-controlled feature.
  Every palette must meet WCAG 2.2 AA contrast for normal and large text and
  meaningful controls. Also support user text scaling, keyboard-visible focus,
  non-color-only state cues, and reduced motion. Auto follows the platform
  appearance preference.
- **Privacy and blocking**: compatibility-first defaults that preserve normal
  site behavior, with built-in ad and tracker blocking at a conservative level,
  malicious-domain protection, per-site controls, and user-managed filter
  sources. Users can raise or lower privacy and blocking strength, adjust
  individual protections, and configure advanced behavior. Core isolation,
  origin enforcement, and safe handling of untrusted content remain in force.
- **Site settings**: JavaScript is enabled by default and can be disabled
  globally or for an individual site. First-party cookies are accepted and
  third-party cookies are denied by default; both can be changed globally or
  per site. A site rule entered for a registrable domain applies to that domain
  and its subdomains with a label-boundary match, so `facebook.com` matches
  `facebook.com` and `*.facebook.com`, but not `notfacebook.com`. Users manage
  rules in **Settings > Site**, where they can add, edit, and delete rules.
  Advanced site permissions remain configurable from the same area.
- **Site compatibility seed**: ship the 250 highest-ranked domains from the
  Majestic Million snapshot recorded in `docs/site-policy-seed.md`. Each seed
  starts with JavaScript enabled, first-party cookies allowed, and third-party
  cookies denied. Seeds express the defaults explicitly; they are not an
  exception list that overrides user choices.
- **Search providers**: DuckDuckGo, self-hosted SearXNG, Scourli, and custom
  user-managed search providers, including self-hosted endpoints. Scourli at
  `https://scour.li` is the default, with no first-run prompt; users can choose
  another provider in Settings. Google Search may be selected by the user, but
  no Google account or proprietary search API is a browser dependency.
- **DNS**: Cloudflare DNS over HTTPS is the default resolver. Users can switch
  to Quad9, Google Public DNS, or a custom resolver. Include selectable
  profiles for the CasjaysDev Pi-hole at `casjay.nl` (`23.238.70.236`,
  `2607:9d00:2000:0145::27d8:f296`) and, after deployment and endpoint
  verification, RedXT at `redxt.us` (`82.29.128.146`,
  `2402:d0c0:0012:e0dd::1`).
- **Network routing**: built-in proxy profiles and per-site routing rules;
  support for Tor and I2P; and integration with WireGuard and OpenVPN where the
  operating system and available user permissions allow it. Each navigation
  selects its protocol handler from the URL scheme and its route from the
  destination host and user routing rules. `.onion` hosts automatically use
  Tor and `.i2p` hosts automatically use I2P, regardless of whether the URL
  uses HTTP(S), FTP(S), rsync, or Gopher.
- **Protocol browsing**: native Blood implementations for `ftp://`, `ftps://`,
  `rsync://` daemon access, and `gopher://`. Directory and module listings become
  browser-owned navigable links in GUI, TUI, CLI, and external-agent sessions.
  Selecting a file uses the built-in transfer and download controls. Gopher
  menus and documents are rendered as safe protocol content, never executed as
  HTML or JavaScript. All protocol traffic uses the selected browser network
  route, including Tor, I2P, and configured proxies; no system FTP, rsync, SSH,
  or other external program is required. The address-bar handler may suggest a
  correction for a clearly mistyped or incompatible scheme, but never changes
  the requested scheme without the user's action.
- **Error views**: built-in, accessible, theme-aware error views explain
  navigation failures consistently in GUI, TUI, CLI, and external-agent
  sessions. They preserve the originating protocol's actual status, reply, or
  diagnostic instead of converting it to an HTTP-like code. HTTP status handling
  follows [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110.html); FTP replies
  follow [RFC 959](https://www.rfc-editor.org/rfc/rfc959.html), with TLS errors
  kept distinct under [RFC 4217](https://www.rfc-editor.org/rfc/rfc4217.html);
  Gopher error items follow [RFC 1436](https://www.rfc-editor.org/rfc/rfc1436.html).
  Rsync views use documented native protocol diagnostics, never a fabricated
  HTTP-style status registry.
- **Structured content views**: show JSON, YAML, TOML, Markdown, XML, CSV, and
  plain text in readable built-in views across the browser surfaces. JSON
  supports formatted source and a collapsible data view; YAML and TOML support
  formatted source with syntax highlighting; Markdown renders with unsafe raw
  HTML disabled. Use registered media types when available, including
  `application/json` (RFC 8259), `application/yaml` and `+yaml` (RFC 9512), and
  RFC 9457 `application/problem+json`. For problem details, the actual HTTP
  status remains authoritative; the JSON `status` field is advisory. Malformed
  structured content remains available as escaped source with a parse error;
  unrecognized binary content uses the download flow. No format viewer executes
  received content as script or loads remote presentation assets.
- **PDF and document tools**: open PDF files in a built-in viewer in GUI and
  TUI. Support page navigation, thumbnails, document outline, text selection
  and copy, find, zoom, rotate, fit-to-page/width, links, and accessible text
  where the document provides it. Fill and save AcroForm fields, preserve
  embedded form values, and print selected pages. Provide local annotations
  (highlight, underline, strike-through, free text, and ink) with edit, delete,
  and flatten-on-export controls. Allow a visible drawn or typed signature and
  cryptographic signing with a user-selected certificate when the platform
  provides a supported key; explain the distinction and never export or expose
  a non-exportable private key. Verify embedded signatures and show signer,
  integrity, and trust status separately. Keep annotations and form edits local
  until the user saves or exports a copy; never upload a document to a service.
  PDF JavaScript, launch actions, and embedded files never run or open
  automatically. External links use normal browser navigation and route policy.
  Malformed or unsupported PDFs open in a safe error view or download flow.
- **Downloads**: resumable and concurrent downloads, queues, integrity checks,
  configurable destinations, torrent and magnet handling, and in-process media
  extraction for supported sites and formats without invoking yt-dlp.
- **Media**: one built-in audio/video player for web streams and user-selected
  local media, with common playback controls, queues, subtitles, and audio/video
  track selection. The initial compatibility target includes MP3, AAC, FLAC,
  Opus, Vorbis, and PCM audio; MP4/M4V, WebM, and Matroska containers; and
  H.264, VP8, VP9, AV1, and Theora video where the required decoder is legally
  distributable on the target platform. Support WebVTT subtitles and external
  SRT subtitles; ASS/SSA is an optional target and must be listed as supported
  only after rendering and security tests pass. Support M3U/M3U8 playlists and
  HLS, including live and on-demand streams, with MPEG-DASH as a separately
  tested target. Show unavailable codecs or tracks clearly and never silently
  substitute an external player. Playback controls include seek, speed, loop,
  audio delay, subtitle delay, track selection, playlist ordering, and resume
  position for normal sessions. Private-session playback state is discarded
  when the session ends. Provide common mpv-style playback capabilities without
  invoking or requiring the external mpv executable. Publish a per-platform
  container/codec/feature matrix; hardware acceleration and encrypted-media/DRM
  are available only where platform support and required vendor licenses permit
  distribution and use.
- **Built-in utilities**: password and passkey management, reader and dark
  display modes, full-page and region screenshot capture, native bookmarks, and
  download integration. Credential management is fully compatible with the
  Bitwarden API and interoperates with KeePass apps and user-owned vaults, so
  users can use their existing stores. Bookmark sync can be configured for
  self-hosted services such as Linkwarden.
- **Bookmarks and profile portability**: organize bookmarks into folders and
  support add, edit, move, search, duplicate detection, and delete. Import and
  export bookmarks using Netscape Bookmark HTML and a documented CasBrowser
  JSON format, with preview, duplicate handling, and explicit confirmation
  before applying an import. Provide an explicit, read-only import wizard for
  user-selected local Chrome, Chromium, Edge, and Firefox profiles. Let the user
  choose supported data categories: bookmarks, browsing history, open tabs,
  autofill addresses, home/startup settings, search-provider settings, and
  saved passwords when the source and platform permit authenticated access.
  Ask the user to close the source browser when a consistent local profile
  snapshot is needed. Preview mappings and conflicts before writing; preserve
  the source profile unchanged and report unsupported or skipped data. Never
  import cookies, active sessions, cache, extensions, extension data,
  browser-specific engine preferences, site permission exceptions, sync tokens,
  or private-session state. Passkeys are imported only through a compatible
  user-controlled credential provider; do not claim that browser profile files
  contain portable passkeys. Password CSV import requires an explicit warning that the
  source file is plaintext, confirmation, and immediate transfer into the
  CasBrowser's protected credential store or a user-configured Bitwarden/KeePass
  store. Never retain plaintext staging data beyond the import operation.

  Back up and restore a CasBrowser profile using a versioned archive encrypted
  with a user-chosen passphrase. Include browser settings, bookmarks, history,
  and site rules; include saved passwords only through a separate explicitly
  selected encrypted export, and never claim non-exportable passkeys can be
  backed up. Exclude cache, active sessions, cookies, downloaded files, and
  private-session data by default. Validate an archive before restore, show its
  contents and version, and restore atomically without overwriting the current
  profile until validation succeeds. Linkwarden synchronization remains
  separate from backup/restore.
- **Developer tools**: built-in page inspector for DOM and CSS, JavaScript
  console and debugger, network inspection, storage and cookie inspection,
  responsive viewport controls, and performance and accessibility diagnostics.
  Tools must operate against the same engine in GUI and TUI, adapting the
  presentation to each surface.
- **Identity and SSO**: built-in web authentication support for self-hosted
  open-source identity providers such as authentik and Keycloak, FreeIPA
  environments, and on-premises Windows Active Directory/domain controllers.
  Use standard browser authentication protocols and integrated authentication
  where the provider and platform support them.
- **Enterprise management**: integrate with existing operating-system policy
  and device-management channels; do not build a CasBrowser MDM server,
  enrollment service, or management console. On Linux, accept a documented
  system-managed CasBrowser policy configuration that existing MDM or
  configuration-management tools can deploy; this is policy input, not a new
  management service. When CasBrowser supports Windows or macOS, provide native
  Group Policy/ADMX and MDM configuration-profile integration. Map supported,
  semantically equivalent settings from existing
  Internet Explorer, Chrome, Edge, and Firefox enterprise policies through
  explicit compatibility mappings. Show a preview of mapped settings and list
  unsupported or conflicting entries; never claim full drop-in compatibility
  with another browser's complete policy catalog. Do not reuse Chrome's policy
  namespace wholesale or require a vendor cloud management service. Policies
  use existing management transports; CasBrowser-specific values cover only
  settings with no equivalent in those policy catalogs. They can set or lock
  permitted UI surfaces, startup/session behavior, search and DNS
  providers, proxy/VPN routes, trusted certificates, privacy and site permissions,
  downloads, updates, legacy compatibility allowlists, and optional AI
  availability. Apply policy consistently to GUI, TUI, CLI, and external-agent
  sessions. Show users which settings are managed, their effective values, and
  the policy source; do not present locked values as user-editable. Accept only
  authenticated policy updates, retain the last valid policy if an update is
  invalid, and never let policy disable core process isolation or sandbox
  boundaries.
- **Optional AI**: AI features stay disabled and out of the normal browser
  interface until configured by the user. Users supply their own API token and
  provider endpoint. Support Anthropic APIs and OpenAI-compatible endpoints,
  including self-hosted services. Never bundle provider credentials; sending
  page content requires explicit user action and clear disclosure.
- **External agent control**: `casbrowser --ai` starts an MCP-over-stdio
  session that exposes the full browser tool set to an external agent client.
  Agents can inspect and operate browser-owned tabs, windows, navigation,
  accessible page content, screenshots, developer tools, bookmarks, downloads,
  and browser settings. An optional positional URL or search query is the
  initial destination; without one, the agent receives a new blank browser
  session. The process stays in the foreground, writes protocol messages only
  to stdout, and writes diagnostics only to stderr. It opens no network control
  listener and requires no model provider, token, plugin, or browser extension.
- **Built-in feature suite**: first-party equivalents of leading Chrome and
  Firefox extension capabilities, including PDF viewing, forms, annotation and
  signing; advanced downloads and media extraction; ad, tracker, and malware
  protection; remote desktop access; grammar, spelling, and accessibility
  assistance; enterprise identity and SSO; VPN and proxy controls; site and tab
  automation; full-page and region screenshots; 12 dark and 12 light palettes
  plus Auto, Dark, and Light modes; and video controls
  such as sponsor skipping and community-provided dislike data. These
  capabilities are built into CasBrowser; extension packages and third-party
  extension code are not loaded. Optional AI follows the configuration and
  disclosure rules above.
- **Security and privacy**: site isolation, origin boundaries, permission
  controls, sandboxing, secure updates, and clear per-site security state.
  Browser content is untrusted and must not gain ambient access to local data,
  network routes, downloads, or devices.

**User flows:**
- Open a URL or search query → load and interact with the page → inspect
  permissions and site security → use the page in GUI or TUI mode.
- Open tabs and windows → group, search, pin, move, or restore them → search
  browsing history or clear selected entries → find text, change site zoom, or
  print a selected page range.
- Open an accessible page → navigate by keyboard, headings, landmarks, links,
  and form controls → hear focus, validation, and live updates through the
  platform screen reader or the TUI's linear accessible mode.
- Visit an installable web app → review its origin and requested capabilities
  → install it as an app-style window → manage offline data and granted
  background permissions in Settings.
- Open a PDF → navigate pages and outline, search or select text, fill forms,
  annotate, sign when supported, and print or export a saved copy.
- Open a late-1990s or 2000s site → use tracked legacy HTML/CSS/JavaScript and
  quirks compatibility → activate an embedded Flash item by user action → run
  it within the isolated compatibility runtime.
- Open an enterprise site that requires IE6 behavior → select the per-site IE6
  compatibility profile → review best-effort coverage → explicitly approve a
  required ActiveX/COM control → run it in the isolated compatibility host.
- Open a legacy Java applet → review the publisher and requested capabilities
  → activate it by user action → run it in the isolated applet runtime.
- Open an MP3, M3U/M3U8 playlist, web media stream, or user-selected media file
  → play it in CasBrowser's built-in media player → manage tracks, subtitles,
  seeking, and the playback queue from the same browser session.
- Run `casbrowser` → open the browser using automatic UI detection. Run
  `casbrowser URL-or-query` → open that destination. Add `--private` to either
  invocation to use an isolated private session.
- Launch `casbrowser --ai [--private] [URL-or-query]` from an external agent
  client → connect over MCP stdio → inspect and operate the browser with the
  same core capabilities and site policies as GUI and TUI sessions.
- Open developer tools → inspect and debug page structure, styles, scripts,
  network activity, storage, performance, and accessibility.
- Open appearance settings → select Auto, Dark, Light, or one of the 24 named
  palettes → adjust text scale and accessibility preferences.
- Save and organize bookmarks locally → optionally configure sync with a
  compatible self-hosted service such as Linkwarden.
- Import or export bookmarks with a preview → resolve duplicates → save the
  resulting collection in the local profile. Create an encrypted profile backup
  → inspect included data → restore only after archive validation succeeds.
- Select a local Chrome, Chromium, Edge, or Firefox profile → choose data
  categories → preview mappings and conflicts → import selected data while the
  source remains unchanged → review skipped categories.
- Play media → inspect the platform's supported format matrix → choose tracks,
  subtitles, playback speed, and playlist order → see a clear explanation when
  a codec or protected stream is unavailable.
- First run → use Scourli for address-bar searches → optionally change the
  provider in Settings to DuckDuckGo, a SearXNG instance, another self-hosted
  endpoint, Google Search, or a custom provider.
- Open Settings > Site → review a seeded domain rule or add, edit, and delete a
  site rule → apply JavaScript and cookie behavior to that domain and its
  subdomains.
- Start a download or open a magnet link → review destination and requested
  actions → monitor, pause, resume, or cancel the transfer.
- Configure a network profile or a site-specific rule → see the active route
  before browsing → receive a clear error if the route cannot be enforced.
- On a managed device → inspect which browser settings are organization
  controlled and why → use the effective policy consistently in GUI, TUI, CLI,
  and agent sessions.
- An administrator uses an existing deployment tool to apply CasBrowser policy
  or maps supported settings from an existing browser policy → review mapping
  results and unsupported entries → deploy without a CasBrowser MDM server.
- Open an FTP/FTPS, rsync, or Gopher address → browse its directory, module, or
  menu listing as links → view supported text or transfer a selected file with
  the built-in browser controls.
- Encounter a failed request → view the protocol, actual code or diagnostic,
  and a plain-language explanation → retry, go back, or inspect safe details.
- Open a JSON, YAML, TOML, Markdown, XML, CSV, or text response → use its
  built-in readable view → inspect source or structured data without running
  the response as code.
- Review browser compatibility → select the reported browser baseline and
  conformance suite → inspect supported, failing, and experimental features.

**Business rules:**
- Every feature must work with a sane, usable out-of-box default and must not
  require expert setup for ordinary browsing. Settings expose the feature's
  meaningful controls, with advanced options available to power users. Setup
  flows may offer provider choices while keeping a usable default path.
- The browser engine and its standards behavior are CasBrowser-owned Blood
  implementation. No third-party browser engine may render pages or execute
  their JavaScript on CasBrowser's behalf.
- Page JavaScript, workers, WebAssembly, and legacy-content runtimes execute
  without direct host filesystem, process, environment, or socket access.
  Their only host interaction is through explicitly implemented browser APIs
  that enforce origin boundaries, user permissions, route selection, and
  resource limits. File and device access requires the applicable browser
  permission and user action. A script or compatibility runtime cannot spawn
  processes or escape its browser sandbox.
- Legacy compatibility profiles, including the IE6 profile, never relax the
  script sandbox, site isolation, origin checks, TLS verification, or user
  permission requirements. IE6 browser behavior is emulated by CasBrowser;
  ActiveX/COM controls run only in the separately isolated compatibility host
  with brokered, per-site capabilities.
- ActiveX/COM compatibility runs only in a separate OS-sandboxed host, never in
  the browser process. Each site/control receives a scoped capability set;
  filesystem and registry access are virtualized per site, and network access
  goes through CasBrowser's origin and route policy. User approvals cannot
  grant unrestricted host access. Enterprise allowlists are explicit, visible,
  and subject to the same process isolation and resource limits.
- Java applets run only in the bundled, isolated applet runtime, never through
  a system JVM or browser-process plugin. Applet file, registry, process,
  device, and network requests pass through the same scoped capability broker,
  user permission, and route policies. A site or enterprise allowlist cannot
  grant direct host access.
- GUI and TUI use the same browser engine, security policy, and browser
  capabilities. Local, SSH, and mosh sessions expose the same product features;
  only presentation adapts to the available display and input surface. The TUI
  must not silently replace browser behavior with a text-only parser or remote
  rendering service. Automatic UI selection still follows AI.md, and an
  explicitly requested GUI requires a usable display transport.
- No general browser extension or unmediated plugin loading. User-facing
  privacy, routing, password, download, and media features are built into the
  product. Ruffle, the Java applet runtime, and the ActiveX/COM compatibility
  host are bundled browser subsystems with narrow security contracts; they do
  not expose a general extension-loading interface.
- Private windows retain no browsing history, cookies, cache, site storage,
  permissions, autofill updates, saved credentials, or download records after
  the last private window closes. Browser-generated private session data is
  discarded. Files the user explicitly saves to a download destination remain
  there as user files.
- `--private` creates a private browser session and may be combined with a URL
  or query, UI selection, or `--ai`. It never changes the normal profile and
  discards all private browser-generated data when its last private window or
  agent-control session closes. Explicitly saved user files remain. Private
  mode does not bypass site permissions, network policy, or download controls.
- `--ai` uses MCP over stdio and exposes the full agent-control tool set without
  a scope wildcard. MCP protocol output uses stdout exclusively; diagnostics
  use stderr. The agent receives only the browser session owned by that process
  and cannot access the host shell, arbitrary local files, credentials, or
  unrelated browser profiles. Page interaction follows normal origin, site,
  permission, download, and network-route policy. Sensitive actions that
  normally require user approval still require approval through an available
  user-facing confirmation path; agent mode cannot silently approve them.
- `--ai` is an external-agent interface and is independent of optional
  provider-backed in-browser AI. Starting agent mode requires no provider token
  and does not enable or expose the in-browser AI feature.
- No coupon or machine-translation feature is included. Browser-owned features
  do not depend on proprietary cloud services. Users choose external providers
  explicitly; the Cloudflare DNS default is a stated project choice.
- First-run privacy and blocking defaults prioritize compatibility and normal
  site operation while retaining core browser security protections. Users can
  tune protection strength and individual controls in settings; advanced users
  can configure all available privacy, blocking, and site-compatibility rules.
- The browser settings surface is named **Settings** in the GUI, TUI, help, and
  documentation. JavaScript starts enabled; first-party cookies start allowed;
  third-party cookies start denied. Global and per-site controls use these
  same defaults, and a domain rule matches only the exact host or a
  dot-delimited subdomain. The Majestic Million seed does not change these defaults.
- Bookmark storage works locally without setup. Remote bookmark synchronization
  is optional and user-configured, with self-hosted services such as Linkwarden
  as an intended integration target.
- Browser-data import reads a source profile only after the user selects it in
  the import flow. It is read-only toward the source and writes only selected,
  previewed data into CasBrowser. Imported values are untrusted input and pass
  normal validation. Passwords are never logged or left in temporary plaintext
  files; failed imports report the category and reason without exposing secret
  values. Unsupported categories remain in the source browser.
- Profile backups are encrypted before writing, never include private-session
  state, and are restored only after complete archive validation. Restore
  accepts compatible CasBrowser archive versions without performing schema
  migrations; incompatible versions are rejected with a clear explanation.
  Bookmark import treats every entry as untrusted data and never executes
  scripts or unsafe URL schemes. Profile and bookmark import never read another
  browser's profile without the explicit user-selected import flow.
- Installed web apps remain subject to the same origin, site permission,
  sandbox, update, and network-route policies as ordinary tabs. Private-session
  installs and offline data disappear with the private session; private
  sessions are never restored at startup.
- Managed enterprise policy takes precedence only for settings that it
  explicitly controls. Users can change all unmanaged settings. A policy may
  narrow permissions or disable optional capabilities but cannot grant page
  content direct host access or disable browser isolation.
- Theme accessibility is checked against WCAG 2.2 AA: at least 4.5:1 contrast
  for normal text, 3:1 for large text, and 3:1 for meaningful controls and
  indicators. No state is conveyed by color alone; text scaling, visible focus,
  and reduced-motion preferences are supported.
- AI remains disabled until configured with a user-supplied token and endpoint.
  AI requests require explicit user action and disclose the content sent to the
  selected Anthropic or OpenAI-compatible service. Store tokens only in
  supported protected storage.
- DNS defaults to Cloudflare DNS over HTTPS and can be changed without
  changing the system resolver. Resolver selection is visible and applies to
  browser DNS requests; a failed selected resolver does not silently fall back
  to another provider.
- Network routes are explicit and visible. A failed Tor, I2P, VPN, or proxy
  route must not silently fall back to a direct connection when the user
  selected that route as required.
- Protocol selection follows the explicit URL scheme; network routing is
  selected independently. `.onion` destinations require Tor and `.i2p`
  destinations require I2P for every supported protocol. If the matching route
  is unavailable, navigation fails visibly and never falls back to direct
  access. A protocol handler or route cannot silently change another.
- `https://` remains valid for `.onion` destinations when the service provides
  working TLS. Onion transport already provides end-to-end encryption and
  service authentication, so HTTPS is not required. If TLS fails, CasBrowser
  may offer an explicit retry over `http://` through Tor; it never rewrites or
  downgrades the request automatically.
- FTP, FTPS, rsync, and Gopher are implemented in-process in Blood; invoking
  system utilities or delegating to external protocol clients is prohibited.
  Remote listings and documents are untrusted input, parsed with size and time
  limits, and represented as browser-owned content with explicit destinations.
  File transfers use the built-in download manager; any upload, overwrite, or
  remote deletion requires explicit user action. Cleartext protocol sessions
  are visibly identified, and credential handling must not imply transport
  confidentiality. FTP control and data connections must both follow the
  selected network route; route failure never triggers a direct fallback.
- Error views are generated by CasBrowser and never load remote styles or
  scripts. For HTTP, show the actual status and reason when known and keep the
  origin's response body available; never relabel an unrecognized status as a
  different received code. For FTP/FTPS, preserve the actual three-digit reply
  and safely display its server text; keep TLS and certificate failures
  distinct from FTP replies. For Gopher, treat item type `3` as its protocol
  error marker and display the returned text; do not invent an HTTP status. For
  rsync, show only documented protocol/client error information and the
  sanitized server diagnostic. DNS, routing, and local transport failures use
  localized CasBrowser error categories without pretending the remote server
  returned a protocol code. Error details redact credentials and secrets.
- Structured content views prefer a valid response media type and allow the
  user to select another supported view. JSON, YAML, TOML, Markdown, XML, CSV,
  and plain text are treated as untrusted data. JSON problem details follow
  RFC 9457, with the actual HTTP status taking precedence over the advisory
  body field. Markdown raw HTML is disabled or escaped, and links use ordinary
  browser navigation and permission policy. Parse failures never discard the
  original bytes or turn content into executable markup; binary data goes to
  the download manager.
- DRM support must use authorized vendor components and comply with their
  distribution terms. No DRM circumvention or extraction of protected content.
- Media extraction and torrent features must respect user intent, site access
  controls, and applicable content rights. The browser does not bypass DRM.
- Downloads never execute automatically. Destructive file replacement and
  privileged network changes require clear user action.
- No hidden telemetry. Any optional diagnostics or update checks are disclosed
  and controllable.

**Platform constraints:**
- Linux x86-64 and arm64 are the initial required targets, following AI.md.
- The GUI supports both X11 and Wayland. The TUI works in local, SSH, and mosh
  interactive terminal sessions and preserves browser behavior across them.
- Network, DRM, codec, GPU, and VPN capabilities vary by platform and must be
  reported accurately. No capability is advertised when the platform cannot
  provide it.
- A usable first run must not depend on downloading a browser engine or
  executable code.

**Trust boundaries & abuse cases:**
- HTML, CSS, JavaScript, media, downloads, filter lists, torrent metadata,
  certificates, and remote responses are untrusted input.
- A hostile page may exploit parsers, script execution, origin confusion,
  resource exhaustion, device permissions, or local-file access; isolate and
  constrain it, enforce limits, and require permission for sensitive access.
- A malicious or compromised proxy, VPN, Tor/I2P endpoint, DNS service, or
  certificate authority may observe, alter, or misroute traffic; validate
  transport security and show the effective route and trust state.
- A crafted download or torrent may target path traversal, overwrite, resource
  exhaustion, or automatic execution; validate paths and sizes and require
  explicit approval before unsafe file operations.
- Imported browser profiles, bookmark files, and password exports are untrusted
  input. Parse them without executing content, enforce size and path limits,
  validate every imported URL and setting, and never expose credential values in
  logs or error messages.
- A malformed or compromised enterprise policy may try to weaken security or
  install unexpected trust and routing settings. Accept policy only from the
  authenticated operating-system management source, validate its schema and
  values, and retain the last valid effective policy if a new policy fails.
- A filter source or media extractor may be malicious or compromised; treat
  updates as untrusted data, authenticate where supported, and never execute
  downloaded code.
- DRM and codec integrations may have proprietary licensing, platform, and
  security requirements; do not distribute components or claim support without
  verified authorization and capability.
- Native platform interfaces used for display, input, graphics, media, secure
  credential storage, or network routing are trust boundaries. They may supply
  platform services but may not render web pages, execute page scripts, or
  replace CasBrowser's own web standards engine. Every native interface package
  and its platform-specific behavior must be reviewed before use.

**Security exceptions:** none

**Outbound network use:**
- User-requested web navigation, media, downloads, torrents, and configured
  proxy, Tor, I2P, VPN, and DNS routes
- Search through the user-selected provider: DuckDuckGo, a configured SearXNG
  or Scourli instance, Google Search, or a custom endpoint
- DNS through Cloudflare by default, or a selected Quad9, Google, custom,
  Pi-hole, or deployed RedXT resolver profile
- AI requests to a user-configured Anthropic or OpenAI-compatible endpoint
- User-enabled filter-list updates and browser security updates, with
  integrity verification and clear controls
- Optional diagnostics only when explicitly enabled

**Stored data location (per-user):**
- Profiles, history, bookmarks, cookies, site storage, permissions, and settings
  in the per-user data/config paths defined by AI.md
- Downloaded files in the user-selected destination
- Cache and temporary browser data in the per-user cache paths defined by AI.md
- Private-window data is memory-only and discarded when the last private
  window closes; user-saved downloads are stored at the selected destination
- Sensitive credentials and network secrets only in supported protected
  storage; if unavailable, disclose the limitation and protect local files

**License exceptions:**
- Widevine and other proprietary DRM components require vendor authorization;
  no license has been established. Their inclusion and distribution remain
  blocked until written terms and platform integration requirements are
  reviewed. Any codec with separate patent or redistribution obligations must
  receive the same review before it is shipped.

### Terminology

| Term | Meaning | Not |
|------|---------|-----|
| Browser engine | CasBrowser's Blood implementation of web parsing, execution, layout, media, and browser APIs | Embedded third-party renderer |
| TUI browser | Interactive terminal surface using the same browser engine and security policy as the GUI | Text-only HTML viewer or remote browser |
| Built-in feature | Browser capability shipped and maintained as part of CasBrowser | Extension or plugin |
| Private window | Isolated browsing session whose browser-generated data is discarded when its last window closes | Persistent private profile |
| Agent-control session | Browser session controlled by an external client through CasBrowser's MCP stdio interface | Provider-backed in-browser AI conversation |
| Protocol listing | Browser-owned navigable view of an FTP, rsync, or Gopher listing | HTML page or shell output |
| Structured content view | Safe browser-owned presentation of a supported data or document format | Executed response content |
