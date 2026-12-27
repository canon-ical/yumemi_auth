//// The opaque builders of `yumemi_auth`, `yumemi_auth/idp` and `yumemi_auth/text`: their defaults,
//// every `with_*` function and the labels the code generator reads.

import gleam/option.{None, Some}
import gleam/string
import yumemi/party
import yumemi_auth as auth
import yumemi_auth/idp
import yumemi_auth/text

fn shown(value: a) -> String {
  string.inspect(value)
}

pub fn providers_are_compared_by_id_test() {
  assert auth.provider_id(auth.google_provider()) == "google"
  assert auth.provider_id(auth.github_provider()) == "github"
  assert auth.provider_id(auth.custom_provider("gitlab")) == "gitlab"
}

pub fn verification_getters_test() {
  let assert Ok(id) = party.parse("p1")
  let google = auth.google_provider()
  let state =
    auth.new_verification(
      email: True,
      phone: False,
      phone_required: True,
      phone_at: None,
      providers: [google],
    )
  assert auth.email_verified(state)
  assert !auth.phone_verified(state)
  assert auth.phone_required(state)
  assert auth.phone_verified_at(state) == None
  assert auth.verified_providers(state) == [google]
  // The email is verified but the phone is required and not verified.
  assert !auth.verified(state)
  let account = auth.new_account(party: id, bound: True)
  assert auth.account_party(account) == id
  assert auth.account_bound(account)
  let info =
    auth.new_party_info(
      providers: [google],
      has_password: True,
      login: Some("octo"),
      name: None,
      email: Some("o@example.test"),
      email_verified: True,
    )
  assert auth.has_password(info)
  assert auth.has_provider(info, auth.custom_provider("google"))
  assert !auth.has_provider(info, auth.github_provider())
  assert auth.info_login(info) == Some("octo")
  assert auth.info_name(info) == None
  assert auth.info_email(info) == Some("o@example.test")
  assert auth.info_email_verified(info)
  assert auth.info_providers(info) == [google]
}

pub fn connector_ports_test() {
  let connector =
    auth.connector("auth", [
      auth.call_port("verification", auth.Verification),
      auth.task_port("unlink", auth.Unlink),
    ])
  assert shown(connector)
    == "Connector(name: \"auth\", ports: [Call(name: \"verification\", method: Verification), Task(name: \"unlink\", method: Unlink)])"
}

fn by_email(verified_only: Bool) -> auth.PartyLookup {
  auth.ByEmail("a@example.test", verified_only)
}

fn by_login(provider: auth.Provider) -> auth.PartyLookup {
  auth.ByProviderLogin(provider, "octo")
}

pub fn party_lookup_keeps_both_keys_test() {
  assert by_email(True) != by_email(False)
  assert by_login(auth.github_provider())
    == by_login(auth.custom_provider("github"))
}

pub fn password_policy_defaults_and_builders_test() {
  assert shown(idp.default_password())
    == "PasswordPolicy(memory_kib: 19456, iterations: 2, parallelism: 1, lock_failures: 5, lock_seconds: 900, min_length: 6, max_length: 256, require_letter_and_digit: True)"
  let custom =
    idp.default_password()
    |> idp.with_argon2(memory_kib: 4096, iterations: 1, parallelism: 2)
    |> idp.with_lockout(failures: 3, seconds: 60)
    |> idp.with_length(min: 8, max: 64)
    |> idp.with_require_letter_and_digit(False)
  assert shown(custom)
    == "PasswordPolicy(memory_kib: 4096, iterations: 1, parallelism: 2, lock_failures: 3, lock_seconds: 60, min_length: 8, max_length: 64, require_letter_and_digit: False)"
}

pub fn phone_mail_and_human_check_test() {
  let phone =
    idp.firebase_phone(
      project_id: "FB_PROJECT",
      api_key: "FB_KEY",
      daily_budget: "SMS_BUDGET",
      allowed_prefixes: ["+81"],
      required: "PHONE_REQUIRED",
    )
  assert shown(phone)
    == "FirebasePhone(project_id: \"FB_PROJECT\", api_key: \"FB_KEY\", daily_budget: \"SMS_BUDGET\", allowed_prefixes: [\"+81\"], required: \"PHONE_REQUIRED\", after_email: False, test_numbers: None)"
  assert shown(
      phone |> idp.with_after_email(True) |> idp.with_test_numbers("FB_TEST"),
    )
    == "FirebasePhone(project_id: \"FB_PROJECT\", api_key: \"FB_KEY\", daily_budget: \"SMS_BUDGET\", allowed_prefixes: [\"+81\"], required: \"PHONE_REQUIRED\", after_email: True, test_numbers: Some(\"FB_TEST\"))"
  let mail = idp.mail(binding: "MAIL", from: "MAIL_FROM")
  assert shown(mail)
    == "Mail(binding: \"MAIL\", from: \"MAIL_FROM\", daily_budget: 200, zone: \"UTC\")"
  assert shown(mail |> idp.with_daily_budget(50) |> idp.with_zone("Asia/Tokyo"))
    == "Mail(binding: \"MAIL\", from: \"MAIL_FROM\", daily_budget: 50, zone: \"Asia/Tokyo\")"
  let check = idp.human_check(site_key: "SITE_KEY")
  assert shown(check)
    == "HumanCheck(on: [SignUpGate, SignInGate, ResetRequestGate, VerifyResendGate, ResetResendGate, PhoneSendGate, PhoneResendGate], site_key: \"SITE_KEY\")"
  assert shown(check |> idp.with_gates([idp.SignInGate]))
    == "HumanCheck(on: [SignInGate], site_key: \"SITE_KEY\")"
}

pub fn oauth_clients_test() {
  assert shown(idp.dcr_client(entries: ["api"], redirects: "REDIRECTS"))
    == "Dcr(entries: [\"api\"], redirects: \"REDIRECTS\")"
  let cimd = idp.cimd_client(entries: ["api"], redirects: "REDIRECTS")
  assert shown(cimd)
    == "Cimd(entries: [\"api\"], redirects: \"REDIRECTS\", refuse_domains: [])"
  assert shown(idp.with_refuse_domains(cimd, ["BLOCKED"]))
    == "Cimd(entries: [\"api\"], redirects: \"REDIRECTS\", refuse_domains: [\"BLOCKED\"])"
  let static =
    idp.static_client(id: "cli", name: "CLI", redirects: idp.Loopback, entries: [
      "api",
    ])
  assert shown(static)
    == "Static(id: \"cli\", name: \"CLI\", redirects: Loopback, secret: None, entries: [\"api\"])"
  assert shown(idp.with_client_secret(static, "CLI_SECRET"))
    == "Static(id: \"cli\", name: \"CLI\", redirects: Loopback, secret: Some(\"CLI_SECRET\"), entries: [\"api\"])"
  // A modifier that does not fit the kind leaves the client as it is.
  assert idp.with_client_secret(cimd, "X") == cimd
  assert idp.with_refuse_domains(static, ["X"]) == static
  assert shown(idp.identity_relay(
      path: "/oauth/access",
      client_id: "ID",
      client_secret: "SECRET",
      redirect_uri: "URI",
    ))
    == "IdentityRelay(path: \"/oauth/access\", client_id: \"ID\", client_secret: \"SECRET\", redirect_uri: \"URI\")"
}

pub fn brand_and_security_txt_test() {
  let brand = idp.brand(name: "Acme", face: "public")
  assert shown(brand)
    == "Brand(name: \"Acme\", face: \"public\", logo: None, gate_layout: False, css: None)"
  assert shown(
      brand
      |> idp.with_logo("/logo.svg")
      |> idp.with_gate_layout()
      |> idp.with_custom_css("/auth.css"),
    )
    == "Brand(name: \"Acme\", face: \"public\", logo: Some(\"/logo.svg\"), gate_layout: True, css: Some(\"/auth.css\"))"
  let txt =
    idp.security_txt(
      contact: "mailto:s@example.test",
      expires: "2028-01-01T00:00:00Z",
    )
  assert shown(txt)
    == "SecurityTxt(contact: \"mailto:s@example.test\", expires: \"2028-01-01T00:00:00Z\", languages: \"en\")"
  assert shown(idp.with_languages(txt, "en, ja"))
    == "SecurityTxt(contact: \"mailto:s@example.test\", expires: \"2028-01-01T00:00:00Z\", languages: \"en, ja\")"
}

pub fn short_tokens_test() {
  let exchange =
    idp.token_exchange(
      typ: "app+jwt",
      actor: "app",
      audience: idp.HttpsSubdomain("TENANT_DOMAIN", idp.LowerAlnum(12)),
    )
  assert shown(exchange)
    == "TokenExchange(typ: \"app+jwt\", ttl_seconds: 300, actor: \"app\", audience: HttpsSubdomain(domain_env: \"TENANT_DOMAIN\", label: LowerAlnum(length: 12)))"
  assert shown(idp.with_ttl_seconds(exchange, 60))
    == "TokenExchange(typ: \"app+jwt\", ttl_seconds: 60, actor: \"app\", audience: HttpsSubdomain(domain_env: \"TENANT_DOMAIN\", label: LowerAlnum(length: 12)))"
  let redirect =
    idp.signed_redirect(
      domain_env: "VIEW_DOMAIN",
      callback_path: "/callback",
      typ: "view+jwt",
    )
  // The default endpoint path keeps the production URL of the old declaration.
  assert shown(redirect)
    == "SignedRedirect(domain_env: \"VIEW_DOMAIN\", callback_path: \"/callback\", typ: \"view+jwt\", ttl_seconds: 300, endpoint_path: \"/oauth/viewer\")"
  assert shown(
      redirect
      |> idp.with_redirect_ttl_seconds(120)
      |> idp.with_redirect_endpoint_path("/oauth/signed"),
    )
    == "SignedRedirect(domain_env: \"VIEW_DOMAIN\", callback_path: \"/callback\", typ: \"view+jwt\", ttl_seconds: 120, endpoint_path: \"/oauth/signed\")"
  let tokens =
    idp.short_tokens(kek: "KEK")
    |> idp.with_token_exchange(exchange)
    |> idp.with_signed_redirect(redirect)
  assert string.contains(
    shown(tokens),
    "ShortTokens(kek: \"KEK\", exchange: Some(TokenExchange(",
  )
  assert string.contains(shown(tokens), "redirect: Some(SignedRedirect(")
}

pub fn config_defaults_and_builders_test() {
  let base =
    idp.new(
      host: idp.OwnHost(env: "AUTH_HOST"),
      cookie: idp.CookieDomain(env: "COOKIE_DOMAIN"),
      methods: [idp.Password(idp.default_password()), idp.Google, idp.GitHub],
      same_email: idp.Separate,
      brand: idp.brand(name: "Acme", face: "public"),
    )
  let initial = shown(base)
  assert string.contains(initial, "OwnHost(env: \"AUTH_HOST\")")
  assert string.contains(
    initial,
    "phone: None, mail: None, human: None, session_days: 7, clients: [], no_subject: Refuse, names: []",
  )
  let full =
    base
    |> idp.with_phone(idp.firebase_phone("A", "B", "C", [], "D"))
    |> idp.with_mail(idp.mail("MAIL", "FROM"))
    |> idp.with_human(idp.human_check("KEY"))
    |> idp.with_session_days(30)
    |> idp.with_clients([idp.dcr_client(["api"], "R")])
    |> idp.with_no_subject(idp.SendTo("/new"))
    |> idp.with_names([idp.ShowLogin, idp.ShowName])
    |> idp.with_texts(text.en())
    |> idp.with_security_txt(idp.security_txt(
      "mailto:s@example.test",
      "2028-01-01T00:00:00Z",
    ))
    |> idp.with_short_tokens(idp.short_tokens("KEK"))
  let shown_full = shown(full)
  assert string.contains(shown_full, "phone: Some(FirebasePhone(")
  assert string.contains(shown_full, "mail: Some(Mail(")
  assert string.contains(shown_full, "human: Some(HumanCheck(")
  assert string.contains(
    shown_full,
    "session_days: 30, clients: [Dcr(entries: [\"api\"], redirects: \"R\")], no_subject: SendTo(path: \"/new\"), names: [ShowLogin, ShowName]",
  )
  assert string.contains(shown_full, "Texts(base: \"en\"")
  assert string.contains(shown_full, "security_txt: Some(SecurityTxt(")
  assert string.contains(shown_full, "short_tokens: Some(ShortTokens(")
}

pub fn texts_test() {
  assert string.contains(shown(text.ja()), "Texts(base: \"ja\"")
  assert string.contains(shown(text.en()), "Texts(base: \"en\"")
  let texts =
    text.en()
    |> text.with_sign_in_title("Welcome")
    |> text.with_redirect_sign_in_lead("Sign in to view")
    |> text.with_relay_refused_title("Refused")
    |> text.with_relay_bad_entry_message("Bad entry")
    |> text.with_redirect_bad_entry_message("Bad redirect")
    |> text.with_challenge_legal_html(
      "<a href=\"https://example.test\">legal</a>",
    )
    |> text.with_subject_labels([#("person", "Acme account")])
    |> text.with_text("consent_title", "Connect")
    |> text.with_reasons([
      text.reason_banner("expired", "Your session expired")
      |> text.with_hide_links(["/auth/sign-up"]),
    ])
  let shown_texts = shown(texts)
  assert string.contains(shown_texts, "#(\"sign_in_title\", \"Welcome\")")
  assert string.contains(
    shown_texts,
    "#(\"redirect_sign_in_lead\", \"Sign in to view\")",
  )
  assert string.contains(shown_texts, "#(\"relay_refused_title\", \"Refused\")")
  assert string.contains(
    shown_texts,
    "#(\"relay_bad_entry_message\", \"Bad entry\")",
  )
  assert string.contains(
    shown_texts,
    "#(\"redirect_bad_entry_message\", \"Bad redirect\")",
  )
  assert string.contains(shown_texts, "#(\"challenge_legal_html\"")
  assert string.contains(
    shown_texts,
    "#(\"subject_labels\", [#(\"person\", \"Acme account\")])",
  )
  assert string.contains(shown_texts, "#(\"consent_title\", \"Connect\")")
  assert string.contains(
    shown_texts,
    "ReasonBanner(key: \"expired\", message: \"Your session expired\", hide_links: [\"/auth/sign-up\"])",
  )
}
