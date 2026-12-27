# yumemi_auth

[![Package Version](https://img.shields.io/hexpm/v/yumemi_auth)](https://hex.pm/packages/yumemi_auth)
[![Website](https://img.shields.io/badge/website-yumemi.dev-blue)](https://yumemi.dev)

An isolated Identity Provider (IdP), OAuth 2.1 authorization server and session authentication for [yumemi](https://hex.pm/packages/yumemi) apps. The IdP runs as its own Worker or Lambda with its own database schema, so an application never reads a password hash, a verification code or a signing key.

This package contains:

- **Declarations** (`yumemi_auth/idp`, `yumemi_auth/text`): opaque builders for the IdP configuration — hosts and cookies, password, Google and GitHub sign-in, SMS and mail delivery, the human check, OAuth clients, branding, signed redirects and short-lived tokens — and the text dictionary (`ja` and `en`).
- **Service types** (`yumemi_auth`): the Auth connector, the results of its calls and tasks, and `Provider`.
- **Runtime** (JavaScript): the IdP request handlers, the cryptography, the SMS and mail clients, and the client an app uses to call the IdP.

## Quick Start

```sh
gleam add yumemi_auth
```

Declare the IdP in `src/server.gleam` of your app:

```gleam
import yumemi_auth/idp
import yumemi_auth/text

pub fn auth() -> idp.Config {
  idp.new(
    host: idp.OwnHost(env: "AUTH_HOST"),
    cookie: idp.CookieDomain(env: "COOKIE_DOMAIN"),
    methods: [idp.Password(idp.default_password()), idp.Google],
    same_email: idp.Separate,
    brand: idp.brand(name: "Acme", face: "public"),
  )
  |> idp.with_texts(text.en())
}
```

Then run the generator of your app, `gleam run -m yumemi_gen`. It writes the IdP entry point that imports this package. A wording or style change in `yumemi_auth` needs only `gleam update yumemi_auth`: the texts and the standard theme, including its CSP hash, are resolved at run time.

## Package Architecture

| Package | Role | Depends on |
|---|---|---|
| `yumemi` | Runtime and declaration vocabulary | `gleam_stdlib`, `sketch` |
| `yumemi_gen` | Code generator and project scaffolder; add it to `[dev-dependencies]` | `yumemi` |
| `yumemi_auth` | Isolated IdP, OAuth server and session authentication (this package) | `gleam_stdlib`, `yumemi` |

`yumemi_auth` and `yumemi_gen` do not depend on each other, and `yumemi_auth` has no parser dependency.

## Documentation & References

- Start guide: <https://yumemi.dev/start>
- Guide: <https://yumemi.dev/guide>
- Reference of the identity provider, the OAuth endpoints, the database tables and the Auth connector: <https://yumemi.dev/references/auth>

Every module of the API documentation on HexDocs links to the matching reference page.

## License and Security

Apache-2.0, see [LICENSE](LICENSE). Report vulnerabilities privately as described in [SECURITY.md](SECURITY.md); please do not open a public issue for them.
