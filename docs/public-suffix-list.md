# Public Suffix List

CasBrowser validates custom site rules against the Mozilla Public Suffix List
(PSL). The copy at `src/data/public_suffix_list.dat` is the official list at
version `2026-12-23_14-22-00_UTC`, commit
`fb7b2f6c14cfb03225337305b59adbc9a0fadc1e`, retrieved on 2026-12-30. The
upstream file's MPL 2.0 notice is preserved. CasBrowser does not modify the
list.

The build and runtime image ship it at `data/public_suffix_list.dat` and
`/usr/share/casbrowser/data/public_suffix_list.dat`. Development executables
can use the artifact copy by setting `CASBROWSER_DATA_DIR` to the artifact's
`data` directory.

Source: [Mozilla Public Suffix List](https://publicsuffix.org/list/public_suffix_list.dat).
License: [Mozilla Public License 2.0](https://www.mozilla.org/MPL/2.0/). The
full license text is included in `LICENSE.md`.

The default PSL wildcard rule is not used to reject single-label local host
names. `localhost` and intranet names remain available for site-specific
settings; listed exact and wildcard public suffixes are rejected.
