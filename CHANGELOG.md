# Changelog

## [0.1.0] - 2027-01-01

First release of `yumemi_auth`. It is the identity provider that used to ship inside `yumemi` 0.21, split into its own package.

### Added

- `yumemi_auth`: `Provider` (`google_provider`, `github_provider`, `custom_provider`, `provider_id`), the opaque `Verification`, `PartyInfo` and `Account` with getters, `PartyLookup` (`ByEmail`, `ByProviderLogin`), the result types of the Auth calls, and the opaque `Connector` with `call_port` and `task_port`.
- `yumemi_auth/idp`: opaque builders for `Config`, `PasswordPolicy`, `Phone`, `Mail`, `HumanCheck`, `OAuthClient`, `Brand`, `SecurityTxt`, `ShortTokens`, `TokenExchange` and `SignedRedirect`, and the closed choices `Host`, `Cookie`, `Method`, `SameEmail`, `HumanGate`, `StaticRedirects`, `NoSubject`, `NameExposure`, `AudiencePattern` and `SubdomainShape`.
- `yumemi_auth/text`: the opaque `Texts` and `ReasonBanner`, `ja()` and `en()` base dictionaries, and a `with_*` builder for every text.
- `idp/text_dict.mjs`: the text dictionaries are merged with an app's overrides at run time (`resolveTexts`). The old key names are still accepted.
- `idp/theme.mjs`: the standard theme, its colors, the page CSS and the CSP `style-src` hash are computed at run time and cached for the isolate.

### Changed

- The package depends only on `gleam_stdlib` and `yumemi`.
- Vendor- and company-specific names are generic: `UpstreamProvider` is `Provider`, `ByGitHubLogin` is `ByProviderLogin`, `IdentityClient` is `identity_relay`, `ViewerToken` is `SignedRedirect`, `viewer_sign_in_lead` is `redirect_sign_in_lead`, `recaptcha_legal_html` is `challenge_legal_html`, and the `access_*` / `viewer_*` entry texts are `relay_*` / `redirect_*`. `Brand` and `GateBrand` are one `Brand` with `with_gate_layout` and `with_custom_css`.
- The signed redirect endpoint path is configurable with `with_redirect_endpoint_path`. The default stays `/oauth/viewer`.

### Compatibility

The database tables, cookies, cryptography, JWT headers and claims, RPC method names and URLs are unchanged from `yumemi` 0.21.
