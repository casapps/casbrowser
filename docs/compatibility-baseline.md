# Web compatibility baseline

Research snapshot: 2026-12-27.

## Reference releases

The initial stable comparison point is Chrome 159 and Firefox 162. Chrome's
stable desktop channel reached 159 on 2026-12-08; Firefox 162.0 reached the
release channel on 2026-12-08. Recheck both official release channels before
each CasBrowser compatibility release and record the exact tested versions.

The preview comparison point is Chrome 160 Beta and Firefox 163 Beta. Beta
features are recorded separately from stable support. A feature appearing in a
browser beta does not become a stable CasBrowser feature until its status,
specification, interoperability, and conformance tests have been reviewed.

## Stable changes to include in the baseline

Chrome 159 includes CSS behavior changes for `AccentColor` and
`AccentColorText`, background longhand layer counts, and single-axis scroll
containers. Firefox 162 includes `background-clip: border-area` and the
`headingoffset` and `headingreset` HTML attributes. The browser baseline also
covers the standards and APIs implemented by both named stable releases, with
support recorded per feature instead of inferred from a broad “HTML5” label.

## Preview inventory

The December 2026 preview notes identify these features for research and
experimental controls:

| Feature | Preview reference | CasBrowser classification |
|---|---|---|
| CSS `corner` shorthand and corner/edge sub-shorthands | Chrome 160 Beta | Experimental until the specification and conformance status are reviewed. |
| `CSSPseudoElement.selectorText` | Chrome 160 Beta | Experimental until the specification and conformance status are reviewed. |
| Canvas 2D HDR `toneMapping` | Chrome 160 Beta | Experimental and platform-dependent. |
| CSS `ident()` | Firefox 163 Beta | Experimental until the specification and conformance status are reviewed. |
| Unprefixed CSS `line-clamp` | Firefox Nightly in 163 notes | Experimental; disabled-by-default preview behavior is not stable support. |

Keep experimental features independently discoverable and configurable. They
must not silently change stable page behavior. Record support, unsupported
cases, and test results for each feature.

## Blood runtime feasibility

The package pins Blood 0.0.25. CasBrowser's dependency graph now includes
HTTP/TLS, terminal, TUI, the native `ui` and `ui.app` packages, and the
first-party WHATWG character-reference decoder. The GUI displays the shared
page extraction in a native window, but its browser controls are not
implemented. HTML parsing remains partial; CasBrowser still has no JavaScript
runtime, CSS layout, or page-painting engine, and it does not embed a
third-party browser engine.

The pinned Blood package catalog does not include a JavaScript runtime. The
`javascript` package lookup is absent, so standards-complete JavaScript and
DOM execution remain project-owned work in Blood; the browser must not
substitute a restricted scripting interpreter for ECMAScript compatibility.

Blood's pinned `ui` package provides Linux X11 and Wayland host code, but a
Linux window also needs Vulkan, `wgpu-native` v29, and development packages for
Wayland, XCB, xkbcommon, FreeType, HarfBuzz, and Fontconfig. The current Blood
toolchain image does not provide the renderer or those headers, so the GUI
build has not been verified on either desktop backend. The application is not
ready for sensitive browsing; Blood describes its TLS and cryptography as
unaudited, and CasBrowser makes no independent audit claim.

The native linux-x64 release build succeeds with the pinned image. The
linux-arm64 cross-build cannot link in the x64 image because it lacks an
aarch64 glibc sysroot. The pinned image publishes an arm64 variant, so CI uses
a native GitHub-hosted arm64 runner for that target. A local arm64 emulation
attempt did not produce output and was stopped; the CI job is the pending
verification for native arm64 builds.

## Conformance gates

- Use Web Platform Tests for HTML, CSS, DOM, URL, and browser-platform
  behavior. Keep a pinned test revision and report results by test directory
  and feature.
- Use Test262 for ECMAScript language and built-in behavior. Keep its results
  separate from Web Platform Tests because the suites cover different
  standards.
- Add the relevant WebGL, WebGPU, media, accessibility, and site-workflow
  suites when those APIs are implemented. Report unavailable host capabilities
  as platform skips with a reason, not as passes.
- Maintain a CasBrowser feature matrix with stable, experimental,
  unsupported, and platform-dependent states. Do not claim 100% conformance or
  Chrome/Firefox parity without reproducible suite results tied to a release.

## Sources

- [Chrome 159 stable channel update](https://chromereleases.googleblog.com/2026/12/stable-channel-update-for-desktop_01009249016.html?hl=en_US)
- [Firefox 162 release notes](https://www.firefox.com/en-US/firefox/162.0/releasenotes/)
- [Chrome 160 Beta channel update](https://chromereleases.googleblog.com/2026/12/chrome-beta-for-desktop-update.html)
- [Firefox 163 Beta release notes](https://www.firefox.com/en-US/firefox/163.0beta/releasenotes/)
- [Web platform updates in November 2026](https://web.dev/blog/web-platform-11-2026)
- [Web Platform Tests documentation](https://web-platform-tests.org/)
- [TC39 Test262](https://github.com/tc39/test262)
- [Blood releases and toolchain status](https://github.com/anomalyco/blood/releases)
- [Blood native UI package at v0.0.25](https://github.com/anomalyco/blood/blob/v0.0.25/pkg/ui/README.md)
- [Blood package catalog](https://github.com/anomalyco/blood/blob/v0.0.25/pkg/README.md)
- [Blood supported build targets](https://github.com/anomalyco/blood/blob/dev/docs/targets.md)
- [GitHub-hosted runner labels](https://docs.github.com/en/actions/reference/runners/github-hosted-runners)
