//// Configuration of the isolated Identity Provider (IdP): hosts, cookies, sign-in methods, SMS and
//// mail delivery, human checks, OAuth 2.1 clients, branding and short-lived signed tokens.
////
//// Every record is opaque. Build it with its constructor function and refine it with `with_*`
//// functions; a field added in a later release never breaks existing declarations. The code
//// generator reads these calls from `src/server.gleam` (`pub fn auth() -> idp.Config`).
////
//// ```gleam
//// import yumemi_auth/idp
//// import yumemi_auth/text
////
//// pub fn auth() -> idp.Config {
////   idp.new(
////     host: idp.OwnHost(env: "AUTH_HOST"),
////     cookie: idp.CookieDomain(env: "COOKIE_DOMAIN"),
////     methods: [idp.Password(idp.default_password()), idp.Google],
////     same_email: idp.Separate,
////     brand: idp.brand(name: "Acme", face: "public"),
////   )
////   |> idp.with_session_days(30)
////   |> idp.with_texts(text.en())
//// }
//// ```
////
//// Full reference: <https://yumemi.dev/references/auth>

import gleam/option.{type Option, None, Some}
import yumemi_auth/text.{type Texts}

// ── The IdP configuration ────────────────────────────────────────────────────

/// The IdP configuration of an app.
pub opaque type Config {
  Config(
    host: Host,
    cookie: Cookie,
    methods: List(Method),
    same_email: SameEmail,
    phone: Option(Phone),
    mail: Option(Mail),
    human: Option(HumanCheck),
    session_days: Int,
    clients: List(OAuthClient),
    no_subject: NoSubject,
    names: List(NameExposure),
    brand: Brand,
    texts: Texts,
    security_txt: Option(SecurityTxt),
    short_tokens: Option(ShortTokens),
  )
}

/// A configuration for `host`, `cookie`, `methods`, `same_email` and `brand`.
/// The session lasts 7 days, no OAuth client is registered, an account without a subject is
/// refused, no profile field is exposed, and the texts are the Japanese base dictionary.
pub fn new(
  host host: Host,
  cookie cookie: Cookie,
  methods methods: List(Method),
  same_email same_email: SameEmail,
  brand brand: Brand,
) -> Config {
  Config(
    host:,
    cookie:,
    methods:,
    same_email:,
    phone: None,
    mail: None,
    human: None,
    session_days: 7,
    clients: [],
    no_subject: Refuse,
    names: [],
    brand:,
    texts: text.ja(),
    security_txt: None,
    short_tokens: None,
  )
}

/// Enables SMS verification of a phone number.
pub fn with_phone(config: Config, phone: Phone) -> Config {
  Config(..config, phone: Some(phone))
}

/// Sets how the IdP sends email.
pub fn with_mail(config: Config, mail: Mail) -> Config {
  Config(..config, mail: Some(mail))
}

/// Turns on the human check for the gates it lists.
pub fn with_human(config: Config, human: HumanCheck) -> Config {
  Config(..config, human: Some(human))
}

/// Sets how many days a browser session lasts (default 7).
pub fn with_session_days(config: Config, days: Int) -> Config {
  Config(..config, session_days: days)
}

/// Registers the OAuth 2.1 clients the IdP serves.
pub fn with_clients(config: Config, clients: List(OAuthClient)) -> Config {
  Config(..config, clients:)
}

/// Sets what the consent screen does when an account has no subject for the app.
pub fn with_no_subject(config: Config, no_subject: NoSubject) -> Config {
  Config(..config, no_subject:)
}

/// Sets which profile fields a `PartyInfo` read may expose. Unlisted fields are always `None`.
pub fn with_names(config: Config, names: List(NameExposure)) -> Config {
  Config(..config, names:)
}

/// Sets the text dictionary of the screens and emails.
pub fn with_texts(config: Config, texts: Texts) -> Config {
  Config(..config, texts:)
}

/// Publishes `/.well-known/security.txt`.
pub fn with_security_txt(config: Config, security_txt: SecurityTxt) -> Config {
  Config(..config, security_txt: Some(security_txt))
}

/// Enables short-lived signed tokens (ES256 JWTs).
pub fn with_short_tokens(config: Config, short_tokens: ShortTokens) -> Config {
  Config(..config, short_tokens: Some(short_tokens))
}

// ── Closed choices ───────────────────────────────────────────────────────────

/// Where the IdP is served.
pub type Host {
  /// A host of its own whose name is read from the env `env`. The cookie must be `CookieDomain`.
  OwnHost(env: String)
  /// The `/auth/*`, `/oauth/*` and `/.well-known/*` paths of the host of the entry `entry`.
  SharedHost(entry: String)
}

/// How the IdP shares the app session cookie.
pub type Cookie {
  /// Adds `Domain=<value of env>` to the `session` cookie.
  CookieDomain(env: String)
  /// Adds no `Domain` attribute. Valid only with `SharedHost`.
  HostOnly
}

/// A sign-in method.
pub type Method {
  /// Email and password, hashed with Argon2id under `policy`.
  Password(policy: PasswordPolicy)
  /// Google OpenID Connect. Reads the secrets `GOOGLE_CLIENT_ID` and `GOOGLE_CLIENT_SECRET`.
  Google
  /// GitHub App user OAuth. Reads the secrets `GITHUB_CLIENT_ID` and `GITHUB_CLIENT_SECRET`.
  GitHub
}

/// What to do when two sign-in methods report the same email address. There is no default.
pub type SameEmail {
  /// Keep them as separate accounts.
  Separate
  /// Merge them into one account.
  Merge
}

/// A point where the human check can be required.
pub type HumanGate {
  SignUpGate
  SignInGate
  ResetRequestGate
  VerifyResendGate
  ResetResendGate
  PhoneSendGate
  PhoneResendGate
}

/// Every gate that sends a code or a mail.
pub const every_send: List(HumanGate) = [
  SignUpGate,
  SignInGate,
  ResetRequestGate,
  VerifyResendGate,
  ResetResendGate,
  PhoneSendGate,
  PhoneResendGate,
]

/// The redirect URIs a static OAuth client accepts.
pub type StaticRedirects {
  /// `http://127.0.0.1/callback` and `http://localhost/callback`, with any port (RFC 8252 §7.3).
  Loopback
  /// Read from the env `env`, as a comma-separated list or a JSON array.
  FromEnv(env: String)
  /// A fixed list of canonical URLs.
  RedirectUris(uris: List(String))
}

/// What happens when an account has no subject for the app.
pub type NoSubject {
  /// Refuse the connection.
  Refuse
  /// Send the browser to `path` so that it can create a subject.
  SendTo(path: String)
}

/// A profile field a `PartyInfo` read may expose.
pub type NameExposure {
  ShowLogin
  ShowName
  ShowEmail
}

/// The audience a short-lived token may be issued for.
pub type AudiencePattern {
  /// `https://<label>.<value of domain_env>`. The label shape is closed by `SubdomainShape`;
  /// a raw regular expression is never accepted.
  HttpsSubdomain(domain_env: String, label: SubdomainShape)
  /// `https://<value of host_env>`.
  HttpsHostFromEnv(host_env: String)
}

/// The shape of the subdomain label of an `AudiencePattern`.
pub type SubdomainShape {
  /// An RFC 1123 label, 1 to 63 characters.
  DnsLabel
  /// Lowercase letters and digits of a fixed `length`.
  LowerAlnum(length: Int)
}

// ── Password policy ──────────────────────────────────────────────────────────

/// The hashing parameters, lockout and strength rules of the password method.
pub opaque type PasswordPolicy {
  PasswordPolicy(
    memory_kib: Int,
    iterations: Int,
    parallelism: Int,
    lock_failures: Int,
    lock_seconds: Int,
    min_length: Int,
    max_length: Int,
    require_letter_and_digit: Bool,
  )
}

/// The default policy: Argon2id with m=19,456 KiB, t=2 and p=1; a 900 second lock after 5
/// failures; 6 to 256 characters with at least one letter and one digit.
pub fn default_password() -> PasswordPolicy {
  PasswordPolicy(
    memory_kib: 19_456,
    iterations: 2,
    parallelism: 1,
    lock_failures: 5,
    lock_seconds: 900,
    min_length: 6,
    max_length: 256,
    require_letter_and_digit: True,
  )
}

/// Sets the Argon2id parameters. Changing them makes existing hashes rehash on the next sign-in.
pub fn with_argon2(
  policy: PasswordPolicy,
  memory_kib memory_kib: Int,
  iterations iterations: Int,
  parallelism parallelism: Int,
) -> PasswordPolicy {
  PasswordPolicy(..policy, memory_kib:, iterations:, parallelism:)
}

/// Locks an account for `seconds` after `failures` failed attempts.
pub fn with_lockout(
  policy: PasswordPolicy,
  failures failures: Int,
  seconds seconds: Int,
) -> PasswordPolicy {
  PasswordPolicy(..policy, lock_failures: failures, lock_seconds: seconds)
}

/// Sets the allowed password length.
pub fn with_length(
  policy: PasswordPolicy,
  min min: Int,
  max max: Int,
) -> PasswordPolicy {
  PasswordPolicy(..policy, min_length: min, max_length: max)
}

/// Requires (or not) at least one letter and one digit.
pub fn with_require_letter_and_digit(
  policy: PasswordPolicy,
  required: Bool,
) -> PasswordPolicy {
  PasswordPolicy(..policy, require_letter_and_digit: required)
}

// ── SMS ──────────────────────────────────────────────────────────────────────

/// SMS verification of a phone number.
pub opaque type Phone {
  FirebasePhone(
    project_id: String,
    api_key: String,
    daily_budget: String,
    allowed_prefixes: List(String),
    required: String,
    after_email: Bool,
    test_numbers: Option(String),
  )
}

/// SMS verification through Firebase Identity Toolkit. `project_id`, `api_key`, `daily_budget`
/// and `required` are env names; `allowed_prefixes` are the E.164 prefixes that may receive a code.
pub fn firebase_phone(
  project_id project_id: String,
  api_key api_key: String,
  daily_budget daily_budget: String,
  allowed_prefixes allowed_prefixes: List(String),
  required required: String,
) -> Phone {
  FirebasePhone(
    project_id:,
    api_key:,
    daily_budget:,
    allowed_prefixes:,
    required:,
    after_email: False,
    test_numbers: None,
  )
}

/// Asks for the phone only after the email address is verified.
pub fn with_after_email(phone: Phone, after_email: Bool) -> Phone {
  FirebasePhone(..phone, after_email:)
}

/// Reads fixed test numbers and codes from the env `env`, for development projects.
pub fn with_test_numbers(phone: Phone, env: String) -> Phone {
  FirebasePhone(..phone, test_numbers: Some(env))
}

// ── Mail ─────────────────────────────────────────────────────────────────────

/// How the IdP sends email: a `send_email` binding on Workers, SES v2 on Lambda.
pub opaque type Mail {
  Mail(binding: String, from: String, daily_budget: Int, zone: String)
}

/// Mail through the binding `binding`, from the address held in the vars env `from`.
/// The daily budget is 200 and the day is counted in UTC.
pub fn mail(binding binding: String, from from: String) -> Mail {
  Mail(binding:, from:, daily_budget: 200, zone: "UTC")
}

/// Sets the number of mails per day. The vars `MAIL_DAILY_BUDGET` overrides it at run time.
pub fn with_daily_budget(mail: Mail, daily_budget: Int) -> Mail {
  Mail(..mail, daily_budget:)
}

/// Sets the time zone that decides where a day starts.
pub fn with_zone(mail: Mail, zone: String) -> Mail {
  Mail(..mail, zone:)
}

// ── Human check ──────────────────────────────────────────────────────────────

/// The human check. The vendor and its secret come from the app's `Challenge`; `site_key`
/// is the vars env that holds the public site key.
pub opaque type HumanCheck {
  HumanCheck(on: List(HumanGate), site_key: String)
}

/// A human check for every send, with the site key in the vars env `site_key`.
pub fn human_check(site_key site_key: String) -> HumanCheck {
  HumanCheck(on: every_send, site_key:)
}

/// Limits the check to the listed gates.
pub fn with_gates(check: HumanCheck, gates: List(HumanGate)) -> HumanCheck {
  HumanCheck(..check, on: gates)
}

// ── OAuth clients ────────────────────────────────────────────────────────────

/// An OAuth 2.1 client the IdP serves.
pub opaque type OAuthClient {
  /// RFC 7591 dynamic client registration (public clients only).
  Dcr(entries: List(String), redirects: String)
  /// A Client ID Metadata Document client (the client id is an https URL).
  Cimd(entries: List(String), redirects: String, refuse_domains: List(String))
  /// A client fixed in the declaration.
  Static(
    id: String,
    name: String,
    redirects: StaticRedirects,
    secret: Option(String),
    entries: List(String),
  )
  /// A confidential client that returns the identity `{sub, provider, email, email_verified}`
  /// after a one-time PKCE code exchange of 60 seconds, without creating an app grant.
  IdentityRelay(
    path: String,
    client_id: String,
    client_secret: String,
    redirect_uri: String,
  )
}

/// A dynamic-registration client for `entries`. `redirects` is the vars env that lists the
/// allowed redirect URIs.
pub fn dcr_client(
  entries entries: List(String),
  redirects redirects: String,
) -> OAuthClient {
  Dcr(entries:, redirects:)
}

/// A metadata-document client for `entries`. `redirects` is the vars env that lists the
/// allowed redirect URIs.
pub fn cimd_client(
  entries entries: List(String),
  redirects redirects: String,
) -> OAuthClient {
  Cimd(entries:, redirects:, refuse_domains: [])
}

/// Refuses metadata documents hosted on the domains held in the listed vars envs (SSRF guard).
/// It changes a client made by `cimd_client` and leaves the other kinds as they are.
pub fn with_refuse_domains(
  client: OAuthClient,
  envs: List(String),
) -> OAuthClient {
  case client {
    Cimd(..) -> Cimd(..client, refuse_domains: envs)
    other -> other
  }
}

/// A fixed public client. Add a secret with `with_client_secret` to make it confidential.
pub fn static_client(
  id id: String,
  name name: String,
  redirects redirects: StaticRedirects,
  entries entries: List(String),
) -> OAuthClient {
  Static(id:, name:, redirects:, secret: None, entries:)
}

/// Makes a fixed client confidential. `env` names the secret that holds the client secret,
/// which is compared by SHA-256 in constant time. It changes a client made by `static_client`.
pub fn with_client_secret(client: OAuthClient, env: String) -> OAuthClient {
  case client {
    Static(..) -> Static(..client, secret: Some(env))
    other -> other
  }
}

/// A relay that hands the verified identity of a signed-in party to another site: `GET <path>`
/// starts it and `POST <path>/token` exchanges the code. `client_id`, `client_secret` and
/// `redirect_uri` are env names.
pub fn identity_relay(
  path path: String,
  client_id client_id: String,
  client_secret client_secret: String,
  redirect_uri redirect_uri: String,
) -> OAuthClient {
  IdentityRelay(path:, client_id:, client_secret:, redirect_uri:)
}

// ── Brand ────────────────────────────────────────────────────────────────────

/// How the IdP screens look: a name, the face that serves the static files, a logo and a layout.
pub opaque type Brand {
  Brand(
    name: String,
    face: String,
    logo: Option(String),
    gate_layout: Bool,
    css: Option(String),
  )
}

/// A brand named `name` whose static files are served by the face `face`.
pub fn brand(name name: String, face face: String) -> Brand {
  Brand(name:, face:, logo: None, gate_layout: False, css: None)
}

/// Sets the logo path.
pub fn with_logo(brand: Brand, logo: String) -> Brand {
  Brand(..brand, logo: Some(logo))
}

/// Uses the gate layout: no header band, and the logo at the top of `<main>`.
pub fn with_gate_layout(brand: Brand) -> Brand {
  Brand(..brand, gate_layout: True)
}

/// Uses the file `<face>/priv/static/<path>` as the page `<style>`, and takes the CSP hash from
/// it. It applies to the gate layout; call `with_gate_layout` as well.
pub fn with_custom_css(brand: Brand, path: String) -> Brand {
  Brand(..brand, css: Some(path))
}

// ── security.txt ─────────────────────────────────────────────────────────────

/// The content of `/.well-known/security.txt` (RFC 9116).
pub opaque type SecurityTxt {
  SecurityTxt(contact: String, expires: String, languages: String)
}

/// A `security.txt` with a contact URI and an `expires` timestamp. The language is `"en"`.
pub fn security_txt(
  contact contact: String,
  expires expires: String,
) -> SecurityTxt {
  SecurityTxt(contact:, expires:, languages: "en")
}

/// Sets the `Preferred-Languages` value.
pub fn with_languages(txt: SecurityTxt, languages: String) -> SecurityTxt {
  SecurityTxt(..txt, languages:)
}

// ── Short-lived signed tokens ────────────────────────────────────────────────

/// Short-lived signed tokens. `kek` names the secret that holds the 32-byte key that seals the
/// ES256 private keys with AES-GCM (the key id is the AAD).
pub opaque type ShortTokens {
  ShortTokens(
    kek: String,
    exchange: Option(TokenExchange),
    redirect: Option(SignedRedirect),
  )
}

/// Short-lived tokens sealed with the key held in the secret `kek`.
pub fn short_tokens(kek kek: String) -> ShortTokens {
  ShortTokens(kek:, exchange: None, redirect: None)
}

/// Enables RFC 8693 token exchange.
pub fn with_token_exchange(
  tokens: ShortTokens,
  exchange: TokenExchange,
) -> ShortTokens {
  ShortTokens(..tokens, exchange: Some(exchange))
}

/// Enables the signed redirect endpoint.
pub fn with_signed_redirect(
  tokens: ShortTokens,
  redirect: SignedRedirect,
) -> ShortTokens {
  ShortTokens(..tokens, redirect: Some(redirect))
}

/// RFC 8693 token exchange for a party's session.
pub opaque type TokenExchange {
  TokenExchange(
    typ: String,
    ttl_seconds: Int,
    actor: String,
    audience: AudiencePattern,
  )
}

/// Tokens whose JWT header `typ` is `typ`, whose `act` claim is `actor`, and whose audience
/// matches `audience`. They live 300 seconds.
pub fn token_exchange(
  typ typ: String,
  actor actor: String,
  audience audience: AudiencePattern,
) -> TokenExchange {
  TokenExchange(typ:, ttl_seconds: 300, actor:, audience:)
}

/// Sets how long an exchanged token lives.
pub fn with_ttl_seconds(
  exchange: TokenExchange,
  seconds: Int,
) -> TokenExchange {
  TokenExchange(..exchange, ttl_seconds: seconds)
}

/// A signed redirect: a signed-in browser is sent back to a callback of another host together
/// with a short-lived token that proves the party.
pub opaque type SignedRedirect {
  SignedRedirect(
    domain_env: String,
    callback_path: String,
    typ: String,
    ttl_seconds: Int,
    endpoint_path: String,
  )
}

/// A signed redirect to `<label>.<value of domain_env>` at `callback_path`, with the JWT header
/// `typ`. The token lives 300 seconds and the endpoint is `/oauth/viewer`.
pub fn signed_redirect(
  domain_env domain_env: String,
  callback_path callback_path: String,
  typ typ: String,
) -> SignedRedirect {
  SignedRedirect(
    domain_env:,
    callback_path:,
    typ:,
    ttl_seconds: 300,
    endpoint_path: "/oauth/viewer",
  )
}

/// Sets how long the redirect token lives.
pub fn with_redirect_ttl_seconds(
  redirect: SignedRedirect,
  seconds: Int,
) -> SignedRedirect {
  SignedRedirect(..redirect, ttl_seconds: seconds)
}

/// Sets the path of the redirect endpoint. The token endpoint is `<path>/token`.
pub fn with_redirect_endpoint_path(
  redirect: SignedRedirect,
  path: String,
) -> SignedRedirect {
  SignedRedirect(..redirect, endpoint_path: path)
}
