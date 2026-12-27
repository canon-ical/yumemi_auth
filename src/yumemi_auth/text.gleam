//// Texts of the IdP screens and emails, built as a value the generator reads.
////
//// Start from a base dictionary with `ja` or `en`, then override single texts with the
//// `with_*` functions. Only the overrides are written into the generated config, so
//// a wording change in `yumemi_auth` reaches an app by `gleam update yumemi_auth`.
//// The full dictionary lives in `yumemi_auth/idp/text_dict.mjs`.
////
//// ```gleam
//// import yumemi_auth/text
////
//// pub fn texts() -> text.Texts {
////   text.en()
////   |> text.with_consent_title("Connect an app to Acme")
////   |> text.with_subject_labels([#("workspace", "Acme workspace")])
//// }
//// ```
////
//// Full reference: <https://yumemi.dev/references/auth>

import gleam/dict.{type Dict}
import gleam/option.{type Option, None, Some}

/// A banner shown on `/auth/sign-in` when the page is opened with `?reason=<key>`.
pub opaque type ReasonBanner {
  ReasonBanner(key: String, message: String, hide_links: List(String))
}

/// A banner for `?reason=<key>` that shows `message` and hides no link.
/// A `reason` that is not in the list is ignored, so a query string cannot inject text.
pub fn reason_banner(key: String, message: String) -> ReasonBanner {
  ReasonBanner(key:, message:, hide_links: [])
}

/// Hides the links to the given paths (for example `["/auth/sign-up"]`) while the banner is shown.
pub fn with_hide_links(
  banner: ReasonBanner,
  paths: List(String),
) -> ReasonBanner {
  ReasonBanner(..banner, hide_links: paths)
}

/// The text dictionary: a base locale and the overrides an app declared.
pub opaque type Texts {
  Texts(
    base: String,
    strings: Dict(String, String),
    options: Dict(String, String),
    pairs: Dict(String, List(#(String, String))),
    reasons: Option(List(ReasonBanner)),
  )
}

/// The Japanese base dictionary.
pub fn ja() -> Texts {
  new("ja")
}

/// The English base dictionary.
pub fn en() -> Texts {
  new("en")
}

fn new(base: String) -> Texts {
  Texts(
    base:,
    strings: dict.new(),
    options: dict.new(),
    pairs: dict.new(),
    reasons: None,
  )
}

/// Sets any text by its key, for a key that has no `with_*` function of its own.
/// The generator rejects a key that the dictionary does not know.
pub fn with_text(texts: Texts, key: String, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, key, value))
}

/// Sets the `sign_up_title` text. Default (`en`): "Create an account"
pub fn with_sign_up_title(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "sign_up_title", value))
}

/// Sets the `sign_up_submit` text. Default (`en`): "Create account"
pub fn with_sign_up_submit(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "sign_up_submit", value))
}

/// Sets the `sign_up_to_sign_in` text. Default (`en`): "Already have an account? Sign in"
pub fn with_sign_up_to_sign_in(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "sign_up_to_sign_in", value),
  )
}

/// Sets the `sign_in_title` text. Default (`en`): "Sign in"
pub fn with_sign_in_title(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "sign_in_title", value))
}

/// Sets the `sign_in_submit` text. Default (`en`): "Sign in"
pub fn with_sign_in_submit(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "sign_in_submit", value))
}

/// Sets the `sign_in_to_sign_up` text. Default (`en`): "Create an account"
pub fn with_sign_in_to_sign_up(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "sign_in_to_sign_up", value),
  )
}

/// Sets the `sign_in_to_reset` text. Default (`en`): "Forgot your password?"
pub fn with_sign_in_to_reset(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "sign_in_to_reset", value))
}

/// Sets the lead text of the sign-in page. It is unset by default.
pub fn with_sign_in_lead(texts: Texts, value: String) -> Texts {
  Texts(..texts, options: dict.insert(texts.options, "sign_in_lead", value))
}

/// Sets the lead text of a sign-in that arrives through a signed redirect. It replaces `sign_in_lead` there.
pub fn with_redirect_sign_in_lead(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    options: dict.insert(texts.options, "redirect_sign_in_lead", value),
  )
}

/// Sets the `sign_in_with_google` text. Default (`en`): "Sign in with Google"
pub fn with_sign_in_with_google(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "sign_in_with_google", value),
  )
}

/// Sets the `sign_in_with_github` text. Default (`en`): "Sign in with GitHub"
pub fn with_sign_in_with_github(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "sign_in_with_github", value),
  )
}

/// Sets the `sign_out_title` text. Default (`en`): "Sign out"
pub fn with_sign_out_title(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "sign_out_title", value))
}

/// Sets the `sign_out_submit` text. Default (`en`): "Sign out"
pub fn with_sign_out_submit(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "sign_out_submit", value))
}

/// Sets the `verify_title` text. Default (`en`): "Verify your email address"
pub fn with_verify_title(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "verify_title", value))
}

/// Sets the `verify_lead` text. Default (`en`): "We sent a 6-digit verification code to your email address. Enter it below. The code is valid for 15 minutes."
pub fn with_verify_lead(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "verify_lead", value))
}

/// Sets the `verify_submit` text. Default (`en`): "Verify"
pub fn with_verify_submit(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "verify_submit", value))
}

/// Sets the `resend_submit` text. Default (`en`): "Resend the code"
pub fn with_resend_submit(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "resend_submit", value))
}

/// Sets the `reset_request_title` text. Default (`en`): "Request a password reset"
pub fn with_reset_request_title(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "reset_request_title", value),
  )
}

/// Sets the `reset_request_lead` text. Default (`en`): "We will send a 6-digit verification code to your registered email address."
pub fn with_reset_request_lead(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "reset_request_lead", value),
  )
}

/// Sets the `reset_request_submit` text. Default (`en`): "Send the code"
pub fn with_reset_request_submit(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "reset_request_submit", value),
  )
}

/// Sets the `reset_code_title` text. Default (`en`): "Reset your password"
pub fn with_reset_code_title(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "reset_code_title", value))
}

/// Sets the `reset_code_lead` text. Default (`en`): "If the address is registered, we sent a 6-digit verification code to it. Enter it below. The code is valid for 15 minutes."
pub fn with_reset_code_lead(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "reset_code_lead", value))
}

/// Sets the `reset_code_submit` text. Default (`en`): "Verify"
pub fn with_reset_code_submit(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "reset_code_submit", value),
  )
}

/// Sets the `reset_code_to_request` text. Default (`en`): "Request a new reset"
pub fn with_reset_code_to_request(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "reset_code_to_request", value),
  )
}

/// Sets the `reset_password_title` text. Default (`en`): "Choose a new password"
pub fn with_reset_password_title(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "reset_password_title", value),
  )
}

/// Sets the `reset_password_submit` text. Default (`en`): "Set password"
pub fn with_reset_password_submit(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "reset_password_submit", value),
  )
}

/// Sets the `change_password_title` text. Default (`en`): "Change your password"
pub fn with_change_password_title(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "change_password_title", value),
  )
}

/// Sets the `change_password_submit` text. Default (`en`): "Change password"
pub fn with_change_password_submit(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "change_password_submit", value),
  )
}

/// Sets the `change_password_done` text. Default (`en`): "Your password has been changed."
pub fn with_change_password_done(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "change_password_done", value),
  )
}

/// Sets the `back_to_sign_in` text. Default (`en`): "Back to sign in"
pub fn with_back_to_sign_in(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "back_to_sign_in", value))
}

/// Sets the `back_to_app` text. Default (`en`): "Back to the app"
pub fn with_back_to_app(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "back_to_app", value))
}

/// Sets the `phone_title` text. Default (`en`): "Verify your phone number"
pub fn with_phone_title(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "phone_title", value))
}

/// Sets the `phone_lead` text. Default (`en`): "We will send a verification code by SMS. Enter your mobile phone number."
pub fn with_phone_lead(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "phone_lead", value))
}

/// Sets the `phone_submit` text. Default (`en`): "Send the code"
pub fn with_phone_submit(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "phone_submit", value))
}

/// Sets the `phone_sms_note` text. Default (`en`): "We send the verification code by SMS. Message and data rates may apply."
pub fn with_phone_sms_note(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "phone_sms_note", value))
}

/// Sets the `phone_verify_lead` text. Default (`en`): "We sent a 6-digit verification code by SMS. Enter it below. The code is valid for 15 minutes."
pub fn with_phone_verify_lead(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "phone_verify_lead", value),
  )
}

/// Sets the `phone_verify_submit` text. Default (`en`): "Verify"
pub fn with_phone_verify_submit(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "phone_verify_submit", value),
  )
}

/// Sets the `phone_back_to_input` text. Default (`en`): "Enter the number again"
pub fn with_phone_back_to_input(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "phone_back_to_input", value),
  )
}

/// Sets the `challenge_legal_html` text. Default (`en`): "This page is protected by reCAPTCHA, and the Google <a href="https://policies.google.com/privacy">Privacy Policy</a> and <a href="https://policies.google.com/terms">Terms of Service</a> apply."
pub fn with_challenge_legal_html(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "challenge_legal_html", value),
  )
}

/// Sets the `mail_stop_title` text. Default (`en`): "Stop notification emails"
pub fn with_mail_stop_title(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "mail_stop_title", value))
}

/// Sets the `mail_stop_lead` text. Default (`en`): "This stops notification emails from {brand}. Verification codes and important notices are still delivered."
pub fn with_mail_stop_lead(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "mail_stop_lead", value))
}

/// Sets the `mail_stop_submit` text. Default (`en`): "Stop"
pub fn with_mail_stop_submit(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "mail_stop_submit", value))
}

/// Sets the `mail_stop_done` text. Default (`en`): "Notification emails are stopped. Verification codes and important notices are still delivered."
pub fn with_mail_stop_done(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "mail_stop_done", value))
}

/// Sets the `link_title` text. Default (`en`): "Manage sign-in methods"
pub fn with_link_title(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "link_title", value))
}

/// Sets the `link_google_submit` text. Default (`en`): "Link Google"
pub fn with_link_google_submit(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "link_google_submit", value),
  )
}

/// Sets the `link_github_submit` text. Default (`en`): "Link GitHub"
pub fn with_link_github_submit(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "link_github_submit", value),
  )
}

/// Sets the `unlink_google_submit` text. Default (`en`): "Unlink Google"
pub fn with_unlink_google_submit(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "unlink_google_submit", value),
  )
}

/// Sets the `unlink_github_submit` text. Default (`en`): "Unlink GitHub"
pub fn with_unlink_github_submit(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "unlink_github_submit", value),
  )
}

/// Sets the `link_fresh_required_title` text. Default (`en`): "Please sign in again"
pub fn with_link_fresh_required_title(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "link_fresh_required_title", value),
  )
}

/// Sets the `link_fresh_required_message` text. Default (`en`): "Before linking an identity, sign in again with your current method (linking is allowed only within 10 minutes of signing in)."
pub fn with_link_fresh_required_message(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "link_fresh_required_message", value),
  )
}

/// Sets the `link_retry_title` text. Default (`en`): "Could not link"
pub fn with_link_retry_title(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "link_retry_title", value))
}

/// Sets the `link_retry_message` text. Default (`en`): "Please try linking again. You must come back signed in, in the same browser that started the link."
pub fn with_link_retry_message(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "link_retry_message", value),
  )
}

/// Sets the `consent_title` text. Default (`en`): "Connect an app to {brand}"
pub fn with_consent_title(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "consent_title", value))
}

/// Sets the `consent_lead` text. Default (`en`): "{client} (redirecting to {host}) will be able to use {entry} of {brand} on your behalf."
pub fn with_consent_lead(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "consent_lead", value))
}

/// Sets the `consent_subject_label` text. Default (`en`): "Acting as:"
pub fn with_consent_subject_label(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "consent_subject_label", value),
  )
}

/// Sets the `consent_choose_below` text. Default (`en`): "Choose with the buttons below"
pub fn with_consent_choose_below(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "consent_choose_below", value),
  )
}

/// Sets the `consent_default_can` text. Default (`en`): "Can do: this app can perform, on your behalf, the actions you can perform in {entry}. Those actions are treated as yours."
pub fn with_consent_default_can(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "consent_default_can", value),
  )
}

/// Sets the `consent_loopback_warning` text. Default (`en`): "This app is a program running on your own device. Do not allow it unless you started it yourself."
pub fn with_consent_loopback_warning(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "consent_loopback_warning", value),
  )
}

/// Sets the `consent_revoke_note` text. Default (`en`): "You can revoke access later from your account settings or by changing your password."
pub fn with_consent_revoke_note(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "consent_revoke_note", value),
  )
}

/// Sets the `consent_unfamiliar_note` text. Default (`en`): "If you do not recognize this screen, close it without allowing access."
pub fn with_consent_unfamiliar_note(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "consent_unfamiliar_note", value),
  )
}

/// Sets the `consent_allow_one` text. Default (`en`): "Allow"
pub fn with_consent_allow_one(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "consent_allow_one", value),
  )
}

/// Sets the `consent_allow_as` text. Default (`en`): "Allow as {subject}"
pub fn with_consent_allow_as(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "consent_allow_as", value))
}

/// Sets the `consent_deny` text. Default (`en`): "Deny"
pub fn with_consent_deny(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "consent_deny", value))
}

/// Sets the `consent_refused_title` text. Default (`en`): "This account cannot connect"
pub fn with_consent_refused_title(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "consent_refused_title", value),
  )
}

/// Sets the `consent_no_subject_message` text. Default (`en`): "This account has no identity that can be used here. Sign in again with another account."
pub fn with_consent_no_subject_message(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "consent_no_subject_message", value),
  )
}

/// Sets the `consent_bad_client_message` text. Default (`en`): "This app's registration or redirect cannot be verified. Reconnect from the app."
pub fn with_consent_bad_client_message(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "consent_bad_client_message", value),
  )
}

/// Sets the `consent_switch_account` text. Default (`en`): "Sign in with another account"
pub fn with_consent_switch_account(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "consent_switch_account", value),
  )
}

/// Sets the `relay_refused_title` text. Default (`en`): "Cannot sign in"
pub fn with_relay_refused_title(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "relay_refused_title", value),
  )
}

/// Sets the `relay_bad_entry_message` text. Default (`en`): "The entry point to this sign-in is not valid. Start again from the site you were opening."
pub fn with_relay_bad_entry_message(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "relay_bad_entry_message", value),
  )
}

/// Sets the `redirect_bad_entry_message` text. Default (`en`): "The entry point to this page is not valid. Start again from the page URL."
pub fn with_redirect_bad_entry_message(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "redirect_bad_entry_message", value),
  )
}

/// Sets the `email_label` text. Default (`en`): "Email address"
pub fn with_email_label(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "email_label", value))
}

/// Sets the `password_label` text. Default (`en`): "Password"
pub fn with_password_label(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "password_label", value))
}

/// Sets the `new_password_label` text. Default (`en`): "New password"
pub fn with_new_password_label(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "new_password_label", value),
  )
}

/// Sets the `old_password_label` text. Default (`en`): "Current password"
pub fn with_old_password_label(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "old_password_label", value),
  )
}

/// Sets the `password_hint` text. Default (`en`): "Use at least 6 characters, including both letters and digits."
pub fn with_password_hint(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "password_hint", value))
}

/// Sets the `code_label` text. Default (`en`): "Verification code"
pub fn with_code_label(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "code_label", value))
}

/// Sets the `phone_label` text. Default (`en`): "Mobile phone number"
pub fn with_phone_label(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "phone_label", value))
}

/// Sets the `sending_title` text. Default (`en`): "Sending…"
pub fn with_sending_title(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "sending_title", value))
}

/// Sets the `sending_sms_note` text. Default (`en`): "Sending the SMS"
pub fn with_sending_sms_note(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "sending_sms_note", value))
}

/// Sets the `notice_password_reset` text. Default (`en`): "Your password has been changed. Please sign in."
pub fn with_notice_password_reset(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "notice_password_reset", value),
  )
}

/// Sets the `notice_code_resent` text. Default (`en`): "We sent the verification code again."
pub fn with_notice_code_resent(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "notice_code_resent", value),
  )
}

/// Sets the `notice_linked` text. Default (`en`): "A sign-in method was added."
pub fn with_notice_linked(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "notice_linked", value))
}

/// Sets the `notice_unlinked` text. Default (`en`): "A sign-in method was removed."
pub fn with_notice_unlinked(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "notice_unlinked", value))
}

/// Sets a note shown at the bottom of every page except `/auth/mail/stop`. It is unset by default.
pub fn with_footer_note(texts: Texts, value: String) -> Texts {
  Texts(..texts, options: dict.insert(texts.options, "footer_note", value))
}

/// Maps an entry name to the label shown on the consent screen. An entry that is not listed shows its own name.
pub fn with_entry_labels(
  texts: Texts,
  pairs: List(#(String, String)),
) -> Texts {
  Texts(..texts, pairs: dict.insert(texts.pairs, "entry_labels", pairs))
}

/// Maps an entry name to the description of what the app may do on the consent screen. An entry that is not listed uses `consent_default_can`.
pub fn with_entry_capabilities(
  texts: Texts,
  pairs: List(#(String, String)),
) -> Texts {
  Texts(..texts, pairs: dict.insert(texts.pairs, "entry_capabilities", pairs))
}

/// Maps a subject kind (snake_case) to the name shown on the consent screen, for example `#("workspace", "Acme workspace")`.
pub fn with_subject_labels(
  texts: Texts,
  pairs: List(#(String, String)),
) -> Texts {
  Texts(..texts, pairs: dict.insert(texts.pairs, "subject_labels", pairs))
}

/// Sets the `?reason=<key>` banners. A `reason` that is not listed is ignored.
pub fn with_reasons(texts: Texts, reasons: List(ReasonBanner)) -> Texts {
  Texts(..texts, reasons: Some(reasons))
}

/// Sets the `error_human_check` text. Default (`en`): "The human check did not pass. Please try again."
pub fn with_error_human_check(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_human_check", value),
  )
}

/// Sets the `error_phone_format` text. Default (`en`): "Enter the mobile phone number in a valid format."
pub fn with_error_phone_format(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_phone_format", value),
  )
}

/// Sets the `error_email_format` text. Default (`en`): "Check the format of the email address."
pub fn with_error_email_format(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_email_format", value),
  )
}

/// Sets the `error_password_length` text. Default (`en`): "The password must be 1 to 256 characters."
pub fn with_error_password_length(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_password_length", value),
  )
}

/// Sets the `error_password_weak` text. Default (`en`): "Use at least 6 characters, including both letters and digits."
pub fn with_error_password_weak(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_password_weak", value),
  )
}

/// Sets the `error_code_format` text. Default (`en`): "Enter the verification code as 6 digits."
pub fn with_error_code_format(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_code_format", value),
  )
}

/// Sets the `error_ticket_expired` text. Default (`en`): "This verification code can no longer be used (expired, already used, or too many attempts). Sign in again to receive a new code."
pub fn with_error_ticket_expired(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_ticket_expired", value),
  )
}

/// Sets the `error_phone_ticket_expired` text. Default (`en`): "This verification code can no longer be used (expired, already used, or too many attempts). Enter the phone number again to receive a new code."
pub fn with_error_phone_ticket_expired(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_phone_ticket_expired", value),
  )
}

/// Sets the `error_reset_code_or_ticket` text. Default (`en`): "The verification code is wrong or can no longer be used (expired or too many attempts). If it is wrong, enter it again; if it cannot be used, request a new reset."
pub fn with_error_reset_code_or_ticket(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_reset_code_or_ticket", value),
  )
}

/// Sets the `error_reset_ticket_expired` text. Default (`en`): "This request can no longer be used (expired or already used). Request a new reset."
pub fn with_error_reset_ticket_expired(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_reset_ticket_expired", value),
  )
}

/// Sets the `error_invalid_argument` text. Default (`en`): "Check your input."
pub fn with_error_invalid_argument(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_invalid_argument", value),
  )
}

/// Sets the `error_email_taken_prefix` text. Default (`en`): "This email address is already registered. "
pub fn with_error_email_taken_prefix(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_email_taken_prefix", value),
  )
}

/// Sets the `error_email_taken_link` text. Default (`en`): "Please sign in."
pub fn with_error_email_taken_link(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_email_taken_link", value),
  )
}

/// Sets the `error_too_many_codes_bound` text. Default (`en`): "Please try signing in again later."
pub fn with_error_too_many_codes_bound(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_too_many_codes_bound", value),
  )
}

/// Sets the `error_too_many_codes_prefix` text. Default (`en`): "The limit for sending verification codes was reached. Try again later, or "
pub fn with_error_too_many_codes_prefix(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_too_many_codes_prefix", value),
  )
}

/// Sets the `error_too_many_codes_link` text. Default (`en`): "continue with a password reset."
pub fn with_error_too_many_codes_link(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_too_many_codes_link", value),
  )
}

/// Sets the `error_phone_too_many_codes` text. Default (`en`): "The limit for sending verification codes was reached. Try again later."
pub fn with_error_phone_too_many_codes(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_phone_too_many_codes", value),
  )
}

/// Sets the `error_too_many_requests` text. Default (`en`): "Please wait a while and try again."
pub fn with_error_too_many_requests(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_too_many_requests", value),
  )
}

/// Sets the `error_invalid_credentials` text. Default (`en`): "The email address or password is wrong."
pub fn with_error_invalid_credentials(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_invalid_credentials", value),
  )
}

/// Sets the `error_forbidden` text. Default (`en`): "You need to sign in for this action."
pub fn with_error_forbidden(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "error_forbidden", value))
}

/// Sets the `error_invalid_code` text. Default (`en`): "The verification code is wrong."
pub fn with_error_invalid_code(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_invalid_code", value),
  )
}

/// Sets the `error_not_found` text. Default (`en`): "This link is not valid."
pub fn with_error_not_found(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "error_not_found", value))
}

/// Sets the `error_phone_taken` text. Default (`en`): "This phone number cannot be used."
pub fn with_error_phone_taken(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_phone_taken", value),
  )
}

/// Sets the `error_account_disabled` text. Default (`en`): "This account cannot be used."
pub fn with_error_account_disabled(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_account_disabled", value),
  )
}

/// Sets the `error_upstream_retry` text. Default (`en`): "Please sign in again."
pub fn with_error_upstream_retry(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_upstream_retry", value),
  )
}

/// Sets the `error_upstream_failed` text. Default (`en`): "Sign-in failed. Please try again."
pub fn with_error_upstream_failed(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_upstream_failed", value),
  )
}

/// Sets the `error_identity_taken` text. Default (`en`): "This account is already linked to someone else."
pub fn with_error_identity_taken(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_identity_taken", value),
  )
}

/// Sets the `error_last_credential` text. Default (`en`): "The last sign-in method cannot be removed."
pub fn with_error_last_credential(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_last_credential", value),
  )
}

/// Sets the `error_password_changed_pending` text. Default (`en`): "Your password was changed. Revoking earlier sign-ins will take effect shortly."
pub fn with_error_password_changed_pending(
  texts: Texts,
  value: String,
) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_password_changed_pending", value),
  )
}

/// Sets the `error_unavailable_title` text. Default (`en`): "Temporarily unavailable"
pub fn with_error_unavailable_title(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_unavailable_title", value),
  )
}

/// Sets the `error_unavailable` text. Default (`en`): "This cannot be processed right now. Please try again later."
pub fn with_error_unavailable(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "error_unavailable", value),
  )
}

/// Sets the `code_mail_subject` text. Default (`en`): "Your {brand} verification code"
pub fn with_code_mail_subject(texts: Texts, value: String) -> Texts {
  Texts(
    ..texts,
    strings: dict.insert(texts.strings, "code_mail_subject", value),
  )
}

/// Sets the `code_mail_body` text. Default (`en`): "Verification code: {code} The code is valid for 15 minutes. If you did not request it, you can ignore this email."
pub fn with_code_mail_body(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "code_mail_body", value))
}

/// Sets the `mail_stop_footer` text. Default (`en`): "Stop these notifications:"
pub fn with_mail_stop_footer(texts: Texts, value: String) -> Texts {
  Texts(..texts, strings: dict.insert(texts.strings, "mail_stop_footer", value))
}
