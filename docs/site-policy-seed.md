# Site policy seed

`data/site-policy-seed.csv` contains the first 250 pay-level domains from
Tranco list `797ZX`, generated on 2026-12-29 from the 2026-11-30 through
2026-12-29 ranking window. The list is a reproducible compatibility seed, not
a claim that these are the only important sites or a durable ranking.

Every row explicitly seeds the same values: JavaScript enabled, first-party
cookies allowed, third-party cookies denied, and the domain plus its
subdomains in scope. Users can change or delete seeded rules. Site matching
uses a dot-delimited label boundary; a rule for `facebook.com` matches
`facebook.com` and `www.facebook.com`, but not `notfacebook.com`. Public suffix
data must be used when validating that a user-entered rule is a registrable
domain.

The seed file was extracted from the first 250 rows of the official one-million
domain download. Rebuild it by selecting rows with ranks 1 through 250 and
writing the columns `rank,domain,scope,javascript,first_party_cookies,third_party_cookies`
with the values shown above. Keep the list ID and generation date in this
document when refreshing it.

Sources:

- [Tranco list 797ZX](https://tranco-list.eu/list/797ZX/1000000)
- [Tranco list download](https://tranco-list.eu/download/797ZX/1000000)
- [Tranco: A Research-Oriented Top Sites Ranking Hardened Against Manipulation](https://www.ndss-symposium.org/ndss-paper/tranco-a-research-oriented-top-sites-ranking-hardened-against-manipulation/)
