# Site policy seed

`src/data/site-policy-seed.csv` contains global ranks 1 through 250 from the
Majestic Million download retrieved on 2026-12-30. The publisher's CSV
response was dated 2026-12-30. The list is a compatibility seed, not a claim
that these are the only important sites or a durable ranking.

Every row explicitly seeds the same values: JavaScript enabled, first-party
cookies allowed, third-party cookies denied, and the domain plus its
subdomains in scope. GUI and TUI settings load this seed, then overlay saved
user rules by domain. Site matching
uses a dot-delimited label boundary; a rule for `facebook.com` matches
`facebook.com` and `www.facebook.com`, but not `notfacebook.com`. Public suffix
data must be used when validating that a user-entered rule is a registrable
domain.

The seed file was extracted from the first 250 rows of the official one-million
domain download. Rebuild it by selecting rows with global ranks 1 through 250 and
writing the columns `rank,domain,scope,javascript,first_party_cookies,third_party_cookies`
with the values shown above. Record the retrieval date and publisher's source
response date here when refreshing it. Blood 0.0.25 has no documented compile-time asset
inclusion feature, so build output and the runtime image package a separate
copy at `data/site-policy-seed.csv` and `/usr/share/casbrowser/data/site-policy-seed.csv`.

Sources:

- Publisher: Majestic-12 Ltd., [Majestic Million](https://majestic.com/reports/majestic-million)
- Download: [Majestic Million CSV](https://downloads.majestic.com/majestic_million.csv)
- License: [Creative Commons Attribution 3.0 Unported (CC BY 3.0)](https://creativecommons.org/licenses/by/3.0/)
- Modifications: selected global ranks 1–250, lowercased domains, and added CasBrowser policy values; source ranking values were otherwise unchanged.
