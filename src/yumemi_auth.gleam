//// Types that an app's Services use to talk to the isolated Identity Provider (IdP), and the
//// declaration of the Auth connector that exposes those calls.
////
//// An app declares one `Connector` with `call_port` (a synchronous read of the IdP) and
//// `task_port` (a write queued in the app's transaction and delivered to the IdP after commit).
//// The result types below are what the generated connector returns to a Service.
////
//// ```gleam
//// import yumemi_auth as auth
////
//// pub fn connector() -> auth.Connector {
////   auth.connector("auth", [
////     auth.call_port("verification", auth.Verification),
////     auth.task_port("unlink", auth.Unlink),
////   ])
//// }
//// ```
////
//// Full reference: <https://yumemi.dev/references/auth>

import gleam/list
import gleam/option.{type Option}
import yumemi/party.{type PartyId}
import yumemi/time.{type Datetime}

// ── Upstream providers ───────────────────────────────────────────────────────

/// An upstream identity provider that a party can sign in with. Compare providers by
/// `provider_id`, never by pattern matching, so that a new provider is not a breaking change.
pub opaque type Provider {
  Provider(id: String)
}

/// Google OpenID Connect (`"google"`).
pub fn google_provider() -> Provider {
  Provider(id: "google")
}

/// GitHub App user OAuth (`"github"`).
pub fn github_provider() -> Provider {
  Provider(id: "github")
}

/// A provider that is identified by `id`, for example `"gitlab"`. The id is the wire value.
pub fn custom_provider(id: String) -> Provider {
  Provider(id:)
}

/// The wire id of a provider (`"google"`, `"github"`, or the id given to `custom_provider`).
pub fn provider_id(provider: Provider) -> String {
  provider.id
}

// ── Results of the reads ─────────────────────────────────────────────────────

/// The verification state of a party. It never carries a phone number or an email address.
pub opaque type Verification {
  VerificationFacts(
    email: Bool,
    phone: Bool,
    phone_required: Bool,
    phone_at: Option(Datetime),
    providers: List(Provider),
  )
}

/// Builds a `Verification` from the IdP response. Used by the generated client only.
@internal
pub fn new_verification(
  email email: Bool,
  phone phone: Bool,
  phone_required phone_required: Bool,
  phone_at phone_at: Option(Datetime),
  providers providers: List(Provider),
) -> Verification {
  VerificationFacts(email:, phone:, phone_required:, phone_at:, providers:)
}

/// True when the email is verified (or verified by an upstream provider) and, if a phone
/// check is required, the phone is verified too.
pub fn verified(state: Verification) -> Bool {
  state.email && { state.phone || !state.phone_required }
}

/// True when the email address is verified, by a code or by an upstream provider.
pub fn email_verified(state: Verification) -> Bool {
  state.email
}

/// True when a phone number is verified.
pub fn phone_verified(state: Verification) -> Bool {
  state.phone
}

/// True when the IdP requires a verified phone before it treats the party as verified.
pub fn phone_required(state: Verification) -> Bool {
  state.phone_required
}

/// When the phone was verified, if it was.
pub fn phone_verified_at(state: Verification) -> Option(Datetime) {
  state.phone_at
}

/// The upstream providers linked to the party.
pub fn verified_providers(state: Verification) -> List(Provider) {
  state.providers
}

/// The key of a `PartyOf` lookup. An unverified public profile field of an upstream provider
/// is never matched.
pub type PartyLookup {
  /// Looks a party up by email. `verified_only` skips unverified addresses.
  ByEmail(email: String, verified_only: Bool)
  /// Looks a party up by the login name that an upstream provider reports.
  /// For the `"github"` provider the wire form is `{ "kind": "github_login", "login": ... }`.
  /// In 0.1.0 the IdP resolves logins for the `"github"` provider only; other providers are refused.
  ByProviderLogin(provider: Provider, login: String)
}

/// The result of a `PartyOf` lookup. `bound` is true while the party is still bound to the
/// initial code of an operator invitation (`reset_required = true`).
pub opaque type Account {
  Account(party: PartyId, bound: Bool)
}

/// Builds an `Account` from the IdP response. Used by the generated client only.
@internal
pub fn new_account(party party: PartyId, bound bound: Bool) -> Account {
  Account(party:, bound:)
}

/// The party of an account.
pub fn account_party(account: Account) -> PartyId {
  account.party
}

/// True while the party is bound to the initial code of an invitation.
pub fn account_bound(account: Account) -> Bool {
  account.bound
}

/// The result of a `PartyInfo` read. The login, name and email are present only when the
/// IdP configuration exposes them with `NameExposure`; an unexposed field is always `None`.
pub opaque type PartyInfo {
  PartyFacts(
    providers: List(Provider),
    has_password: Bool,
    login: Option(String),
    name: Option(String),
    email: Option(String),
    email_verified: Bool,
  )
}

/// Builds a `PartyInfo` from the IdP response. Used by the generated client only.
@internal
pub fn new_party_info(
  providers providers: List(Provider),
  has_password has_password: Bool,
  login login: Option(String),
  name name: Option(String),
  email email: Option(String),
  email_verified email_verified: Bool,
) -> PartyInfo {
  PartyFacts(providers:, has_password:, login:, name:, email:, email_verified:)
}

/// The upstream providers linked to the party.
pub fn info_providers(info: PartyInfo) -> List(Provider) {
  info.providers
}

/// True when the party has a password credential.
pub fn has_password(info: PartyInfo) -> Bool {
  info.has_password
}

/// True when `provider` is linked to the party.
pub fn has_provider(info: PartyInfo, provider: Provider) -> Bool {
  list.any(info.providers, fn(linked) { linked.id == provider.id })
}

/// The login name, when exposed.
pub fn info_login(info: PartyInfo) -> Option(String) {
  info.login
}

/// The display name, when exposed.
pub fn info_name(info: PartyInfo) -> Option(String) {
  info.name
}

/// The email address, when exposed.
pub fn info_email(info: PartyInfo) -> Option(String) {
  info.email
}

/// True when the email address is verified.
pub fn info_email_verified(info: PartyInfo) -> Bool {
  info.email_verified
}

/// The result of `Invite` or `Reissue`. `initial_code` has the form `XXXX-XXXX-XXXX`.
/// `Reissue` never returns `Bound`.
pub type Invitation {
  Invited(party: PartyId, initial_code: String)
  Bound(party: PartyId)
  MailTaken
}

/// The kind of a `SendMail` call.
pub type MailKind {
  /// A notice: at most 100 characters of subject and 2,000 of body. An unsubscribe URL is
  /// appended, unsubscribed and unverified recipients are skipped, and the daily fuse is 50%.
  Notice
  /// A contractual notice: at most 300 characters of subject and 10,000 of body, no
  /// unsubscribe URL, sent to unsubscribed recipients as well, and the daily fuse is 90%.
  Transactional
}

/// The result of `SendMail`. A closed fuse or a delivery failure is reported as
/// `MailFailed` and does not fail a whole batch.
pub type MailResult {
  MailSent
  MailSkipped
  MailFailed(reason: String)
}

/// The result of `CheckStart`. `ticket` is an opaque token. A refusal `code` is one of
/// `"phone_mismatch"`, `"too_many_codes"`, `"phone_unregistered"`, `"invalid_phone"` and
/// `"recaptcha_failed"`.
pub type CheckStart {
  CheckSent(ticket: String)
  CheckStartRefused(code: String)
}

/// The result of `CheckFinish`. `phone` is the normalized E.164 number. A refusal `code` is
/// one of `"phone_mismatch"`, `"too_many_codes"`, `"invalid_code"`, `"invalid_ticket"` and
/// `"phone_unregistered"`.
pub type CheckFinish {
  CheckConfirmed(phone: String)
  CheckFinishRefused(code: String)
}

/// The result of `ExchangeToken` (RFC 8693).
pub type ExchangeResult {
  TokenExchanged(jwt: String, expires_in: Int)
  TokenExchangeRefused(code: String)
}

/// The result of the synchronous `EraseCall`, for Services whose `allow` is `[System]` only.
pub type EraseResult {
  Erased(party: PartyId, version: Int)
  EraseTargetMissing
}

/// The result of the synchronous `DropCall`, for Services whose `allow` is `[System]` only.
pub type DropResult {
  Dropped(party: PartyId, version: Int)
  DropTargetMissing
}

/// The result of the synchronous `DisableCall`, for Services whose `allow` is `[System]` only.
pub type DisableResult {
  Disabled(party: PartyId, version: Int)
  DisableTargetMissing
}

// ── The Auth connector ───────────────────────────────────────────────────────

/// The declaration of the Auth connector: a name and its ports.
pub opaque type Connector {
  Connector(name: String, ports: List(Port))
}

/// A port of the Auth connector.
pub type Port {
  /// A synchronous read of the IdP (a read boundary, `step.call`). The destructive methods
  /// (`EraseCall`, `DropCall`, `DisableCall`) are allowed only in Services whose `allow` is `[System]`.
  Call(name: String, method: CallMethod)
  /// A write queued in the app's transaction and delivered to the IdP after commit
  /// (a write boundary, `step.apply`). The Service keeps answering 200.
  Task(name: String, method: TaskMethod)
}

/// A method of the IdP that a Service can call synchronously.
pub type CallMethod {
  /// `party: PartyId` -> `Verification`
  Verification
  /// `lookup: PartyLookup` -> `Option(Account)`
  PartyOf
  /// `party: PartyId` -> `Option(PartyInfo)`
  PartyInfo
  /// `parties: List(PartyId)` -> `Dict(String, String)`
  Names
  /// `clients: List(String)` -> `Dict(String, String)`
  ClientNames
  /// `()` -> `Option(String)`
  CheckSiteKey
  /// `email: String` -> `Invitation`
  Invite
  /// `party: PartyId, email: String` -> `Invitation`
  Reissue
  /// `party: PartyId, kind: MailKind, subject: String, text: String` -> `MailResult`
  SendMail
  /// `party: PartyId, phone: String, recaptcha: String, context: String` -> `CheckStart`
  CheckStart
  /// `party: PartyId, ticket: String, code: String, context: String` -> `CheckFinish`
  CheckFinish
  /// `resource: String` -> `ExchangeResult`
  ExchangeToken
  /// `party: PartyId` -> `EraseResult`
  EraseCall
  /// `party: PartyId` -> `DropResult`
  DropCall
  /// `party: PartyId` -> `DisableResult`
  DisableCall
}

/// A method of the IdP that a Service queues as a task.
pub type TaskMethod {
  /// `party: PartyId`
  Erase
  /// `party: PartyId`
  Drop
  /// `party: PartyId`
  Disable
  /// `party: PartyId, provider: Provider`
  /// In 0.1.0 the IdP unlinks the `"google"` and `"github"` providers only; a task for another
  /// provider is refused and not retried.
  Unlink
  /// `grant_id: String`
  ProofRevoke
}

/// The Auth connector named `name` with its `ports`.
pub fn connector(name: String, ports: List(Port)) -> Connector {
  Connector(name:, ports:)
}

/// A port that calls `method` synchronously.
pub fn call_port(name: String, method: CallMethod) -> Port {
  Call(name:, method:)
}

/// A port that queues `method` as a task in the app's transaction.
pub fn task_port(name: String, method: TaskMethod) -> Port {
  Task(name:, method:)
}
