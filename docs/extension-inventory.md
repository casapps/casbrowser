# Browser extension capability inventory

Snapshot date: 2026-12-27.

The rankings below are the first 25 entries in each store's user-count
ranking, captured from Chrome-Stats on the snapshot date. The service says its
ranking signals differ by platform. This is a dated research snapshot, not a
claim that either store has a single permanent ranking. Chrome Web Store's
public top-charts page did not expose a usable full list in this research
session, so the Chrome list uses the third-party ranking page. Mozilla's
popular add-ons page was used as a store-side cross-check for Firefox.

The mapping names capabilities to implement in CasBrowser. It does not reuse
extension code, artwork, or proprietary services. Every capability is
implemented inside the browser; there is no extension runtime or plugin
loader. A mapping is a product requirement, not a claim that the feature is
already implemented.

| Store rank | Extension | CasBrowser capability or disposition |
|---|---|---|
| Chrome 1 | Adobe Acrobat: PDF edit, convert, sign tools | Built-in PDF viewing, forms, annotation, and document tools; verify signing and conversion formats and licenses separately. |
| Chrome 2 | 迅雷下载助手 | Built-in resumable and concurrent download manager. |
| Chrome 3 | AdBlock — block ads across the web | Built-in ad and tracker filtering with per-site controls. |
| Chrome 4 | Adblock Plus | Same built-in filtering capability; no Acceptable Ads dependency. |
| Chrome 5 | Chrome Remote Desktop | Built-in remote desktop over open protocols; Google remote service is excluded. |
| Chrome 6 | Grammarly: AI Writing Assistant and Grammar Checker App | Built-in spelling, writing, and accessibility assistance; AI remains hidden until the user configures a provider and token. |
| Chrome 7 | Google Translate | Excluded: no translation service integration. |
| Chrome 8 | Microsoft Single Sign On | Built-in standards-based enterprise SSO, including on-premises directory environments; vendor-specific Microsoft service integration is excluded. |
| Chrome 9 | Claude | Optional built-in AI using a user-selected Anthropic or OpenAI-compatible endpoint and user-provided token. |
| Chrome 10 | uBlock Origin Lite | Built-in content blocking and filter-list controls. |
| Chrome 11 | Cisco Webex Extension | WebRTC and web-platform support for meeting sites; no Webex account or proprietary extension service dependency. |
| Chrome 12 | Read&Write for Google Chrome | Built-in reading, text-accessibility, and writing assistance without a Google service dependency. |
| Chrome 13 | AdGuard AdBlocker | Built-in ad, tracker, and nuisance filtering. |
| Chrome 14 | ClassLink OneClick Extension | Standards-based SSO and bookmark launch flows; ClassLink-specific service integration is excluded. |
| Chrome 15 | Free VPN for Chrome - VPN Proxy VeePN | Built-in proxy, WireGuard, and OpenVPN profiles; no VeePN account or service dependency. |
| Chrome 16 | VPN for Chrome: NordVPN proxy protection | Same built-in user-owned VPN and proxy profiles; NordVPN service integration is excluded. |
| Chrome 17 | Kami for Google Chrome | Built-in PDF/document annotation and form tools; no Kami service dependency. |
| Chrome 18 | Microsoft Power Automate | Built-in user-authored browser automation with explicit site permissions; no Power Automate service dependency. |
| Chrome 19 | Extension for CAdES Browser Plugin | Built-in standards-based certificate and signing interfaces where supported; no browser-plugin loading or CAdES vendor dependency. |
| Chrome 20 | Tampermonkey | Built-in declarative site automation; arbitrary third-party userscript and extension-code loading is excluded. |
| Chrome 21 | Malwarebytes Browser Guard | Built-in phishing, malware-domain, and malicious-content protection using reviewed, user-configurable sources. |
| Chrome 22 | ChatGPT | Optional built-in AI using a user-selected compatible endpoint and user-provided token; no OpenAI service default. |
| Chrome 23 | Clever | Standards-based SSO and bookmark launch flows; Clever-specific service integration is excluded. |
| Chrome 24 | GoFullPage - Full Page Screen Capture | Built-in full-page and region screenshots. |
| Chrome 25 | Honey: Automated Coupons & Rewards | Excluded: no coupons, shopping rewards, or affiliate service. |
| Firefox 1 | uBlock Origin | Built-in ad and tracker filtering with maintained filter sources. |
| Firefox 2 | Adblock Plus | Same built-in filtering capability; no Acceptable Ads dependency. |
| Firefox 3 | Privacy Badger | Built-in tracker protection and per-site privacy controls. |
| Firefox 4 | AdGuard AdBlocker | Built-in ad, tracker, and nuisance filtering. |
| Firefox 5 | Video Download Helper | Built-in media downloads and extraction for supported, user-authorized content. |
| Firefox 6 | AdBlock for Firefox | Built-in ad and tracker filtering. |
| Firefox 7 | Dark Reader | Optional per-site page darkening, distinct from browser chrome themes. |
| Firefox 8 | Easy Screenshot | Built-in full-page and region screenshots. |
| Firefox 9 | DuckDuckGo Search & Tracker Protection | DuckDuckGo search option and built-in tracker controls; custom and self-hosted providers remain supported. |
| Firefox 10 | AdBlocker Ultimate | Built-in filtering with adjustable strictness and per-site controls. |
| Firefox 11 | Bitwarden Password Manager | Built-in password/passkey handling and Bitwarden API compatibility, with user-owned vaults. |
| Firefox 12 | Ghostery – Privacy Ad Blocker | Built-in tracker protection; no Ghostery account or service dependency. |
| Firefox 13 | Return YouTube Dislike | Optional user-configured, self-hostable community data source within video enhancements; no service is enabled by default. |
| Firefox 14 | Tampermonkey | Built-in declarative site automation; arbitrary third-party userscript and extension-code loading is excluded. |
| Firefox 15 | SponsorBlock - Skip Sponsorships on YouTube | Optional user-configured, self-hostable segment data source within video enhancements; no service is enabled by default. |
| Firefox 16 | Facebook Container | Built-in site isolation and separate storage contexts. |
| Firefox 17 | To Google Translate | Excluded: no translation service integration. |
| Firefox 18 | Enhancer for YouTube™ | Built-in video controls, playback preferences, and supported site-specific enhancements. |
| Firefox 19 | IDM Integration Module | Built-in resumable and concurrent downloads; no proprietary desktop manager integration. |
| Firefox 20 | TWP - Translate Web Pages | Excluded: no translation service integration. |
| Firefox 21 | AdBlocker for YouTube™ | Covered by built-in content blocking and video-site compatibility controls. |
| Firefox 22 | Grammarly: AI Writing and Grammar Checker App | Built-in writing and accessibility assistance; AI stays user-configured and hidden by default. |
| Firefox 23 | Malwarebytes Browser Guard | Built-in phishing, malware-domain, and malicious-content protection. |
| Firefox 24 | ClearURLs | Built-in tracking-parameter cleanup with an inspectable, reversible rule set. |
| Firefox 25 | BetterTTV | Built-in video-site enhancements with optional, user-configured data sources. |

## Sources

- Chrome user-count ranking: <https://chrome-stats.com/chrome/top>
- Firefox user-count ranking: <https://chrome-stats.com/firefox/top>
- Chrome store top charts: <https://chromewebstore.google.com/top-charts/notable>
- Mozilla Add-ons popular browse page: <https://addons.mozilla.org/en-US/firefox/?browse=popular>
- W3C Web Platform Tests overview: <https://web-platform-tests.org/>
- TC39 Test262 suite: <https://github.com/tc39/test262>

The third-party ranking pages are used for a comparable top-25 snapshot. Their
counts can change and are not copied into application data. The official store
pages remain the source for an individual listing's current identity and
availability.
