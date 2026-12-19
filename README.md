# ietf-rfc-6761

Use this package when you must know whether a host name is a special-use domain name: for example, to refuse a name under `localhost.` before you fetch a URL, because such a name resolves to the loopback address. It holds the special-use domain names of RFC 6761, Section 6, each with its section and what a name resolution API answers for it. Start from `IETF.RFC.`6761`.name(containing:)`, which gives the `IETF.RFC.`6761`.Name` a host name falls under, or `nil`. Use `names` for the full table, and `Name.localhost`, `Name.invalid` and `Name.test` for the single names.

## Laws

- The table holds the 25 names of Section 6, in the order of the document: the 18 reverse zones of the private addresses (6.1), `test.` (6.2), `localhost.` (6.3), `invalid.` (6.4) and `example.`, `example.com.`, `example.net.` and `example.org.` (6.5).
- `Name.section` is the section of RFC 6761 that reserves the name, such as `"6.3"`.
- `Name.resolution` is what a name resolution API answers for an address query of a name under it: `loopback` for `localhost.` (6.3), `negative` for `invalid.` (6.4), and `ordinary` for the others, which the API does not treat as special.
- A host name falls under a name when it is that name or a name below it, compared label by label. `notlocalhost` and `localhost.com` fall under no name.
- Case does not matter for ASCII letters, and one trailing period, the root, does not matter: `API.LocalHost.` falls under `localhost.`.
- `name(containing:)` gives the most specific name that the host name falls under.
- `Name.domain` is the name without its trailing period, in lowercase; `description` writes it fully qualified, as `localhost.`.
