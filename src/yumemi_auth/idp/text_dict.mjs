// yumemi_auth/idp ── Text dictionary of the IdP screens and emails, resolved at run time.
// `resolveTexts(baseLocale, overrides)` merges the built-in `ja` or `en` dictionary with the
// differences an app declared with `yumemi_auth/text`. The generator only writes the overrides,
// so a wording change in this package needs neither a new `yumemi` nor a new generator release.

/** Keys renamed in 0.1.0 (old key -> current key). Old keys are still accepted as overrides. */
export const LEGACY_ALIASES = {
  viewer_sign_in_lead: 'redirect_sign_in_lead',
  viewer_bad_entry_message: 'redirect_bad_entry_message',
  access_refused_title: 'relay_refused_title',
  access_bad_entry_message: 'relay_bad_entry_message',
  recaptcha_legal_html: 'challenge_legal_html',
};

/** Keys whose value is a string that the dictionary always fills in. */
export const STRING_KEYS = ["sign_up_title", "sign_up_submit", "sign_up_to_sign_in", "sign_in_title", "sign_in_submit", "sign_in_to_sign_up", "sign_in_to_reset", "sign_in_with_google", "sign_in_with_github", "sign_out_title", "sign_out_submit", "verify_title", "verify_lead", "verify_submit", "resend_submit", "reset_request_title", "reset_request_lead", "reset_request_submit", "reset_code_title", "reset_code_lead", "reset_code_submit", "reset_code_to_request", "reset_password_title", "reset_password_submit", "change_password_title", "change_password_submit", "change_password_done", "back_to_sign_in", "back_to_app", "phone_title", "phone_lead", "phone_submit", "phone_sms_note", "phone_verify_lead", "phone_verify_submit", "phone_back_to_input", "challenge_legal_html", "mail_stop_title", "mail_stop_lead", "mail_stop_submit", "mail_stop_done", "link_title", "link_google_submit", "link_github_submit", "unlink_google_submit", "unlink_github_submit", "link_fresh_required_title", "link_fresh_required_message", "link_retry_title", "link_retry_message", "consent_title", "consent_lead", "consent_subject_label", "consent_choose_below", "consent_default_can", "consent_loopback_warning", "consent_revoke_note", "consent_unfamiliar_note", "consent_allow_one", "consent_allow_as", "consent_deny", "consent_refused_title", "consent_no_subject_message", "consent_bad_client_message", "consent_switch_account", "relay_refused_title", "relay_bad_entry_message", "redirect_bad_entry_message", "email_label", "password_label", "new_password_label", "old_password_label", "password_hint", "code_label", "phone_label", "sending_title", "sending_sms_note", "notice_password_reset", "notice_code_resent", "notice_linked", "notice_unlinked", "error_human_check", "error_phone_format", "error_email_format", "error_password_length", "error_password_weak", "error_code_format", "error_ticket_expired", "error_phone_ticket_expired", "error_reset_code_or_ticket", "error_reset_ticket_expired", "error_invalid_argument", "error_email_taken_prefix", "error_email_taken_link", "error_too_many_codes_bound", "error_too_many_codes_prefix", "error_too_many_codes_link", "error_phone_too_many_codes", "error_too_many_requests", "error_invalid_credentials", "error_forbidden", "error_invalid_code", "error_not_found", "error_phone_taken", "error_account_disabled", "error_upstream_retry", "error_upstream_failed", "error_identity_taken", "error_last_credential", "error_password_changed_pending", "error_unavailable_title", "error_unavailable", "code_mail_subject", "code_mail_body", "mail_stop_footer"];
/** Keys whose value is an optional string (null when unset). */
export const OPTIONAL_KEYS = ["sign_in_lead", "redirect_sign_in_lead", "footer_note"];
/** Keys whose value is a list of pairs, exposed to the screens as a plain object. */
export const PAIR_KEYS = ["entry_labels", "entry_capabilities", "subject_labels"];

const DICTIONARIES = {
  ja: {
    lang: "ja",
    sign_up_title: "\u30a2\u30ab\u30a6\u30f3\u30c8\u3092\u4f5c\u308b",
    sign_up_submit: "\u30a2\u30ab\u30a6\u30f3\u30c8\u3092\u4f5c\u308b",
    sign_up_to_sign_in: "\u3059\u3067\u306b\u30a2\u30ab\u30a6\u30f3\u30c8\u304c\u3042\u308b\u65b9\u306f\u30b5\u30a4\u30f3\u30a4\u30f3",
    sign_in_title: "\u30b5\u30a4\u30f3\u30a4\u30f3",
    sign_in_submit: "\u30b5\u30a4\u30f3\u30a4\u30f3",
    sign_in_to_sign_up: "\u30a2\u30ab\u30a6\u30f3\u30c8\u3092\u4f5c\u308b",
    sign_in_to_reset: "\u30d1\u30b9\u30ef\u30fc\u30c9\u3092\u5fd8\u308c\u305f",
    sign_in_with_google: "Google \u3067\u30b5\u30a4\u30f3\u30a4\u30f3",
    sign_in_with_github: "GitHub \u3067\u30b5\u30a4\u30f3\u30a4\u30f3",
    sign_out_title: "\u30b5\u30a4\u30f3\u30a2\u30a6\u30c8",
    sign_out_submit: "\u30b5\u30a4\u30f3\u30a2\u30a6\u30c8\u3059\u308b",
    verify_title: "\u30e1\u30fc\u30eb\u30a2\u30c9\u30ec\u30b9\u306e\u78ba\u8a8d",
    verify_lead: "\u30e1\u30fc\u30eb\u30a2\u30c9\u30ec\u30b9\u306b 6 \u6841\u306e\u78ba\u8a8d\u30b3\u30fc\u30c9\u3092\u9001\u308a\u307e\u3057\u305f\u3002\u5c4a\u3044\u305f\u30b3\u30fc\u30c9\u3092\u5165\u308c\u3066\u304f\u3060\u3055\u3044\u3002\u30b3\u30fc\u30c9\u306f 15 \u5206\u306e\u3042\u3044\u3060\u6709\u52b9\u3067\u3059\u3002",
    verify_submit: "\u78ba\u8a8d\u3059\u308b",
    resend_submit: "\u78ba\u8a8d\u30b3\u30fc\u30c9\u3092\u9001\u308a\u76f4\u3059",
    reset_request_title: "\u30d1\u30b9\u30ef\u30fc\u30c9\u306e\u518d\u8a2d\u5b9a\u3092\u7533\u3057\u8fbc\u3080",
    reset_request_lead: "\u767b\u9332\u306e\u30e1\u30fc\u30eb\u30a2\u30c9\u30ec\u30b9\u306b 6 \u6841\u306e\u78ba\u8a8d\u30b3\u30fc\u30c9\u3092\u9001\u308a\u307e\u3059\u3002",
    reset_request_submit: "\u78ba\u8a8d\u30b3\u30fc\u30c9\u3092\u9001\u308b",
    reset_code_title: "\u30d1\u30b9\u30ef\u30fc\u30c9\u306e\u518d\u8a2d\u5b9a",
    reset_code_lead: "\u767b\u9332\u306e\u3042\u308b\u30e1\u30fc\u30eb\u30a2\u30c9\u30ec\u30b9\u306b 6 \u6841\u306e\u78ba\u8a8d\u30b3\u30fc\u30c9\u3092\u9001\u308a\u307e\u3057\u305f\u3002\u5c4a\u3044\u305f\u30b3\u30fc\u30c9\u3092\u5165\u308c\u3066\u304f\u3060\u3055\u3044\u3002\u30b3\u30fc\u30c9\u306f 15 \u5206\u306e\u3042\u3044\u3060\u6709\u52b9\u3067\u3059\u3002",
    reset_code_submit: "\u78ba\u8a8d\u3059\u308b",
    reset_code_to_request: "\u518d\u8a2d\u5b9a\u3092\u7533\u3057\u8fbc\u307f\u76f4\u3059",
    reset_password_title: "\u65b0\u3057\u3044\u30d1\u30b9\u30ef\u30fc\u30c9\u3092\u6c7a\u3081\u3066\u304f\u3060\u3055\u3044",
    reset_password_submit: "\u30d1\u30b9\u30ef\u30fc\u30c9\u3092\u6c7a\u3081\u308b",
    change_password_title: "\u30d1\u30b9\u30ef\u30fc\u30c9\u3092\u5909\u3048\u308b",
    change_password_submit: "\u30d1\u30b9\u30ef\u30fc\u30c9\u3092\u5909\u3048\u308b",
    change_password_done: "\u30d1\u30b9\u30ef\u30fc\u30c9\u3092\u5909\u66f4\u3057\u307e\u3057\u305f\u3002",
    back_to_sign_in: "\u30b5\u30a4\u30f3\u30a4\u30f3\u3078\u623b\u308b",
    back_to_app: "\u5143\u306e\u753b\u9762\u3078\u623b\u308b",
    phone_title: "\u96fb\u8a71\u756a\u53f7\u306e\u78ba\u8a8d",
    phone_lead: "SMS \u3067\u78ba\u8a8d\u30b3\u30fc\u30c9\u3092\u9001\u308a\u307e\u3059\u3002\u643a\u5e2f\u96fb\u8a71\u306e\u756a\u53f7\u3092\u5165\u308c\u3066\u304f\u3060\u3055\u3044\u3002",
    phone_submit: "\u78ba\u8a8d\u30b3\u30fc\u30c9\u3092\u9001\u308b",
    phone_sms_note: "\u78ba\u8a8d\u30b3\u30fc\u30c9\u3092 SMS \u3067\u304a\u9001\u308a\u3057\u307e\u3059\u3002SMS \u306e\u53d7\u4fe1\u6599\u306f\u3054\u5951\u7d04\u306e\u5185\u5bb9\u306b\u3088\u308a\u307e\u3059\u3002",
    phone_verify_lead: "SMS \u3067 6 \u6841\u306e\u78ba\u8a8d\u30b3\u30fc\u30c9\u3092\u9001\u308a\u307e\u3057\u305f\u3002\u5c4a\u3044\u305f\u30b3\u30fc\u30c9\u3092\u5165\u308c\u3066\u304f\u3060\u3055\u3044\u3002\u30b3\u30fc\u30c9\u306f 15 \u5206\u306e\u3042\u3044\u3060\u6709\u52b9\u3067\u3059\u3002",
    phone_verify_submit: "\u78ba\u8a8d\u3059\u308b",
    phone_back_to_input: "\u96fb\u8a71\u756a\u53f7\u3092\u5165\u308c\u76f4\u3059",
    challenge_legal_html: "\u3053\u306e\u30da\u30fc\u30b8\u306f reCAPTCHA \u306b\u3088\u3063\u3066\u4fdd\u8b77\u3055\u308c\u3066\u304a\u308a\u3001Google \u306e<a href=\"https://policies.google.com/privacy\">\u30d7\u30e9\u30a4\u30d0\u30b7\u30fc\u30dd\u30ea\u30b7\u30fc</a>\u3068<a href=\"https://policies.google.com/terms\">\u5229\u7528\u898f\u7d04</a>\u304c\u9069\u7528\u3055\u308c\u307e\u3059\u3002",
    mail_stop_title: "\u304a\u77e5\u3089\u305b\u306e\u30e1\u30fc\u30eb\u3092\u6b62\u3081\u308b",
    mail_stop_lead: "{brand} \u304b\u3089\u306e\u304a\u77e5\u3089\u305b\u306e\u30e1\u30fc\u30eb\u3092\u6b62\u3081\u307e\u3059\u3002\u78ba\u8a8d\u30b3\u30fc\u30c9\u3068\u91cd\u8981\u306a\u901a\u77e5\u306e\u30e1\u30fc\u30eb\u306f\u3001\u6b62\u3081\u305f\u5f8c\u3082\u5c4a\u304d\u307e\u3059\u3002",
    mail_stop_submit: "\u6b62\u3081\u308b",
    mail_stop_done: "\u304a\u77e5\u3089\u305b\u306e\u30e1\u30fc\u30eb\u3092\u6b62\u3081\u307e\u3057\u305f\u3002\u78ba\u8a8d\u30b3\u30fc\u30c9\u3068\u91cd\u8981\u306a\u901a\u77e5\u306e\u30e1\u30fc\u30eb\u306f\u5c4a\u304d\u307e\u3059\u3002",
    link_title: "\u30b5\u30a4\u30f3\u30a4\u30f3\u306e\u624b\u6bb5\u306e\u7ba1\u7406",
    link_google_submit: "Google \u3092\u7d50\u3076",
    link_github_submit: "GitHub \u3092\u7d50\u3076",
    unlink_google_submit: "Google \u3092\u5916\u3059",
    unlink_github_submit: "GitHub \u3092\u5916\u3059",
    link_fresh_required_title: "\u3082\u3046\u4e00\u5ea6\u30b5\u30a4\u30f3\u30a4\u30f3\u3057\u3066\u304f\u3060\u3055\u3044",
    link_fresh_required_message: "\u8eab\u5143\u3092\u7d50\u3076\u524d\u306b\u3001\u4eca\u306e\u30b5\u30a4\u30f3\u30a4\u30f3\u306e\u624b\u6bb5\u3067\u3082\u3046\u4e00\u5ea6\u30b5\u30a4\u30f3\u30a4\u30f3\u3057\u3066\u304f\u3060\u3055\u3044(\u7d50\u3076\u306e\u306f\u30b5\u30a4\u30f3\u30a4\u30f3\u304b\u3089 10 \u5206\u4ee5\u5185\u3060\u3051\u3067\u3059)\u3002",
    link_retry_title: "\u7d50\u3079\u307e\u305b\u3093\u3067\u3057\u305f",
    link_retry_message: "\u7d50\u3076\u306e\u3092\u3084\u308a\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002\u59cb\u3081\u305f\u753b\u9762\u3068\u540c\u3058\u30d6\u30e9\u30a6\u30b6\u3067\u3001\u30b5\u30a4\u30f3\u30a4\u30f3\u3057\u305f\u307e\u307e\u623b\u308b\u5fc5\u8981\u304c\u3042\u308a\u307e\u3059\u3002",
    consent_title: "\u30a2\u30d7\u30ea\u3068 {brand} \u3092\u7e4b\u3050",
    consent_lead: "{client}(\u623b\u308a\u5148 {host})\u304c\u3001{brand} \u306e{entry}\u3092\u3042\u306a\u305f\u306e\u540d\u7fa9\u3067\u4f7f\u3048\u308b\u3088\u3046\u306b\u3057\u307e\u3059\u3002",
    consent_subject_label: "\u540d\u7fa9:",
    consent_choose_below: "\u4e0b\u306e\u30dc\u30bf\u30f3\u3067\u9078\u3073\u307e\u3059",
    consent_default_can: "\u3067\u304d\u308b\u3053\u3068:{entry}\u3067\u3042\u306a\u305f\u304c\u3067\u304d\u308b\u64cd\u4f5c\u3092\u3001\u3053\u306e\u30a2\u30d7\u30ea\u304c\u3042\u306a\u305f\u306b\u4ee3\u308f\u3063\u3066\u3067\u304d\u307e\u3059\u3002\u64cd\u4f5c\u306f\u3042\u306a\u305f\u304c\u884c\u3063\u305f\u3082\u306e\u3068\u3057\u3066\u6271\u308f\u308c\u307e\u3059\u3002",
    consent_loopback_warning: "\u3053\u306e\u30a2\u30d7\u30ea\u306f\u3001\u3042\u306a\u305f\u306e\u624b\u5143\u306e\u30d7\u30ed\u30b0\u30e9\u30e0\u304c\u540d\u4e57\u3063\u3066\u3044\u307e\u3059\u3002\u81ea\u5206\u3067\u8d77\u3053\u3057\u305f\u3082\u306e\u3067\u306a\u3051\u308c\u3070\u8a31\u53ef\u3057\u306a\u3044\u3067\u304f\u3060\u3055\u3044\u3002",
    consent_revoke_note: "\u3084\u3081\u308b\u3068\u304d\u306f\u30a2\u30ab\u30a6\u30f3\u30c8\u306e\u8a2d\u5b9a\u307e\u305f\u306f\u30d1\u30b9\u30ef\u30fc\u30c9\u306e\u5909\u66f4\u3067\u53d6\u308a\u6d88\u305b\u307e\u3059\u3002",
    consent_unfamiliar_note: "\u5fc3\u5f53\u305f\u308a\u306e\u7121\u3044\u753b\u9762\u306a\u3089\u3001\u8a31\u53ef\u305b\u305a\u306b\u9589\u3058\u3066\u304f\u3060\u3055\u3044\u3002",
    consent_allow_one: "\u8a31\u53ef\u3059\u308b",
    consent_allow_as: "{subject} \u3068\u3057\u3066\u8a31\u53ef\u3059\u308b",
    consent_deny: "\u8a31\u53ef\u3057\u306a\u3044",
    consent_refused_title: "\u3053\u306e\u30a2\u30ab\u30a6\u30f3\u30c8\u3067\u306f\u7e4b\u3052\u307e\u305b\u3093",
    consent_no_subject_message: "\u3053\u306e\u30a2\u30ab\u30a6\u30f3\u30c8\u306b\u306f\u3001\u3053\u306e\u9762\u3067\u4f7f\u3048\u308b\u540d\u7fa9\u304c\u3042\u308a\u307e\u305b\u3093\u3002\u5225\u306e\u30a2\u30ab\u30a6\u30f3\u30c8\u3067\u30b5\u30a4\u30f3\u30a4\u30f3\u3057\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    consent_bad_client_message: "\u3053\u306e\u30a2\u30d7\u30ea\u306e\u767b\u9332\u304b\u623b\u308a\u5148\u304c\u78ba\u304b\u3081\u3089\u308c\u307e\u305b\u3093\u3002\u30a2\u30d7\u30ea\u306e\u5074\u3067\u7e4b\u304e\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    consent_switch_account: "\u5225\u306e\u30a2\u30ab\u30a6\u30f3\u30c8\u3067\u30b5\u30a4\u30f3\u30a4\u30f3\u3059\u308b",
    relay_refused_title: "\u30b5\u30a4\u30f3\u30a4\u30f3\u3067\u304d\u307e\u305b\u3093",
    relay_bad_entry_message: "\u3053\u306e\u30b5\u30a4\u30f3\u30a4\u30f3\u3078\u306e\u5165\u308a\u53e3\u304c\u6b63\u3057\u304f\u3042\u308a\u307e\u305b\u3093\u3002\u958b\u3053\u3046\u3068\u3057\u305f\u30b5\u30a4\u30c8\u304b\u3089\u3084\u308a\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    redirect_bad_entry_message: "\u3053\u306e\u753b\u9762\u3078\u306e\u5165\u308a\u53e3\u304c\u6b63\u3057\u304f\u3042\u308a\u307e\u305b\u3093\u3002\u753b\u9762\u306e URL \u304b\u3089\u3084\u308a\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    email_label: "\u30e1\u30fc\u30eb\u30a2\u30c9\u30ec\u30b9",
    password_label: "\u30d1\u30b9\u30ef\u30fc\u30c9",
    new_password_label: "\u65b0\u3057\u3044\u30d1\u30b9\u30ef\u30fc\u30c9",
    old_password_label: "\u73fe\u5728\u306e\u30d1\u30b9\u30ef\u30fc\u30c9",
    password_hint: "\u30d1\u30b9\u30ef\u30fc\u30c9\u306f 6 \u5b57\u4ee5\u4e0a\u3067\u3001\u82f1\u5b57\u3068\u6570\u5b57\u3092\u4e21\u65b9\u542b\u3081\u3066\u304f\u3060\u3055\u3044\u3002",
    code_label: "\u78ba\u8a8d\u30b3\u30fc\u30c9",
    phone_label: "\u643a\u5e2f\u96fb\u8a71\u306e\u756a\u53f7",
    sending_title: "\u9001\u4fe1\u4e2d\u2026",
    sending_sms_note: "SMS \u3092\u9001\u3063\u3066\u3044\u307e\u3059",
    notice_password_reset: "\u30d1\u30b9\u30ef\u30fc\u30c9\u3092\u5909\u66f4\u3057\u307e\u3057\u305f\u3002\u30b5\u30a4\u30f3\u30a4\u30f3\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    notice_code_resent: "\u78ba\u8a8d\u30b3\u30fc\u30c9\u3092\u9001\u308a\u76f4\u3057\u307e\u3057\u305f\u3002",
    notice_linked: "\u30b5\u30a4\u30f3\u30a4\u30f3\u306e\u624b\u6bb5\u3092\u8ffd\u52a0\u3057\u307e\u3057\u305f\u3002",
    notice_unlinked: "\u30b5\u30a4\u30f3\u30a4\u30f3\u306e\u624b\u6bb5\u3092\u5916\u3057\u307e\u3057\u305f\u3002",
    error_human_check: "\u4eba\u306b\u3088\u308b\u64cd\u4f5c\u304b\u306e\u78ba\u8a8d\u3092\u901a\u308a\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u3082\u3046\u4e00\u5ea6\u304a\u8a66\u3057\u304f\u3060\u3055\u3044\u3002",
    error_phone_format: "\u643a\u5e2f\u96fb\u8a71\u306e\u756a\u53f7\u3092\u6b63\u3057\u3044\u5f62\u5f0f\u3067\u5165\u308c\u3066\u304f\u3060\u3055\u3044\u3002",
    error_email_format: "\u30e1\u30fc\u30eb\u30a2\u30c9\u30ec\u30b9\u306e\u5f62\u5f0f\u3092\u78ba\u8a8d\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    error_password_length: "\u30d1\u30b9\u30ef\u30fc\u30c9\u306f1\u301c256\u6587\u5b57\u3067\u3059\u3002",
    error_password_weak: "\u30d1\u30b9\u30ef\u30fc\u30c9\u306f 6 \u5b57\u4ee5\u4e0a\u3067\u3001\u82f1\u5b57\u3068\u6570\u5b57\u3092\u4e21\u65b9\u542b\u3081\u3066\u304f\u3060\u3055\u3044\u3002",
    error_code_format: "\u78ba\u8a8d\u30b3\u30fc\u30c9\u306f 6 \u6841\u306e\u6570\u5b57\u3067\u5165\u308c\u3066\u304f\u3060\u3055\u3044\u3002",
    error_ticket_expired: "\u3053\u306e\u78ba\u8a8d\u30b3\u30fc\u30c9\u306f\u3082\u3046\u4f7f\u3048\u307e\u305b\u3093(\u671f\u9650\u5207\u308c\u30fb\u4f7f\u7528\u6e08\u307f\u30fb\u8a66\u884c\u306e\u4e0a\u9650)\u3002\u30b5\u30a4\u30f3\u30a4\u30f3\u3057\u76f4\u3059\u3068\u65b0\u3057\u3044\u30b3\u30fc\u30c9\u304c\u5c4a\u304d\u307e\u3059\u3002",
    error_phone_ticket_expired: "\u3053\u306e\u78ba\u8a8d\u30b3\u30fc\u30c9\u306f\u3082\u3046\u4f7f\u3048\u307e\u305b\u3093(\u671f\u9650\u5207\u308c\u30fb\u4f7f\u7528\u6e08\u307f\u30fb\u8a66\u884c\u306e\u4e0a\u9650)\u3002\u96fb\u8a71\u756a\u53f7\u3092\u5165\u308c\u76f4\u3059\u3068\u65b0\u3057\u3044\u30b3\u30fc\u30c9\u304c\u5c4a\u304d\u307e\u3059\u3002",
    error_reset_code_or_ticket: "\u78ba\u8a8d\u30b3\u30fc\u30c9\u304c\u9055\u3046\u304b\u3001\u3082\u3046\u4f7f\u3048\u307e\u305b\u3093(\u671f\u9650\u5207\u308c\u30fb\u8a66\u884c\u306e\u4e0a\u9650)\u3002\u9055\u3046\u3068\u304d\u306f\u5165\u308c\u76f4\u3057\u3001\u4f7f\u3048\u306a\u3044\u3068\u304d\u306f\u518d\u8a2d\u5b9a\u3092\u7533\u3057\u8fbc\u307f\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    error_reset_ticket_expired: "\u3053\u306e\u624b\u7d9a\u304d\u306f\u3082\u3046\u4f7f\u3048\u307e\u305b\u3093(\u671f\u9650\u5207\u308c\u30fb\u4f7f\u7528\u6e08\u307f)\u3002\u518d\u8a2d\u5b9a\u3092\u7533\u3057\u8fbc\u307f\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    error_invalid_argument: "\u5165\u529b\u3092\u78ba\u8a8d\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    error_email_taken_prefix: "\u3053\u306e\u30e1\u30fc\u30eb\u30a2\u30c9\u30ec\u30b9\u306f\u3059\u3067\u306b\u767b\u9332\u3055\u308c\u3066\u3044\u307e\u3059\u3002",
    error_email_taken_link: "\u30b5\u30a4\u30f3\u30a4\u30f3\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    error_too_many_codes_bound: "\u3057\u3070\u3089\u304f\u3057\u3066\u304b\u3089\u3001\u3082\u3046\u4e00\u5ea6\u30b5\u30a4\u30f3\u30a4\u30f3\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    error_too_many_codes_prefix: "\u78ba\u8a8d\u30b3\u30fc\u30c9\u306e\u9001\u4fe1\u304c\u4e0a\u9650\u306b\u9054\u3057\u307e\u3057\u305f\u3002\u3057\u3070\u3089\u304f\u3057\u3066\u304b\u3089\u3084\u308a\u76f4\u3059\u304b\u3001",
    error_too_many_codes_link: "\u30d1\u30b9\u30ef\u30fc\u30c9\u306e\u518d\u8a2d\u5b9a\u304b\u3089\u304a\u9032\u307f\u304f\u3060\u3055\u3044\u3002",
    error_phone_too_many_codes: "\u78ba\u8a8d\u30b3\u30fc\u30c9\u306e\u9001\u4fe1\u304c\u4e0a\u9650\u306b\u9054\u3057\u307e\u3057\u305f\u3002\u3057\u3070\u3089\u304f\u3057\u3066\u304b\u3089\u3084\u308a\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    error_too_many_requests: "\u3057\u3070\u3089\u304f\u6642\u9593\u3092\u304a\u3044\u3066\u304a\u8a66\u3057\u304f\u3060\u3055\u3044\u3002",
    error_invalid_credentials: "\u30e1\u30fc\u30eb\u30a2\u30c9\u30ec\u30b9\u307e\u305f\u306f\u30d1\u30b9\u30ef\u30fc\u30c9\u304c\u9055\u3044\u307e\u3059\u3002",
    error_forbidden: "\u3053\u306e\u64cd\u4f5c\u306b\u306f\u30b5\u30a4\u30f3\u30a4\u30f3\u304c\u5fc5\u8981\u3067\u3059\u3002",
    error_invalid_code: "\u78ba\u8a8d\u30b3\u30fc\u30c9\u304c\u9055\u3044\u307e\u3059\u3002",
    error_not_found: "\u3053\u306e\u30ea\u30f3\u30af\u306f\u7121\u52b9\u3067\u3059\u3002",
    error_phone_taken: "\u3053\u306e\u96fb\u8a71\u756a\u53f7\u306f\u4f7f\u3048\u307e\u305b\u3093\u3002",
    error_account_disabled: "\u3053\u306e\u30a2\u30ab\u30a6\u30f3\u30c8\u306f\u4f7f\u3048\u307e\u305b\u3093\u3002",
    error_upstream_retry: "\u30b5\u30a4\u30f3\u30a4\u30f3\u3092\u3084\u308a\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    error_upstream_failed: "\u30b5\u30a4\u30f3\u30a4\u30f3\u3067\u304d\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u3084\u308a\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    error_identity_taken: "\u3053\u306e\u30a2\u30ab\u30a6\u30f3\u30c8\u306f\u3059\u3067\u306b\u5225\u306e\u4eba\u306b\u7d50\u3070\u308c\u3066\u3044\u307e\u3059\u3002",
    error_last_credential: "\u6700\u5f8c\u306e\u30b5\u30a4\u30f3\u30a4\u30f3\u624b\u6bb5\u306f\u5916\u305b\u307e\u305b\u3093\u3002",
    error_password_changed_pending: "\u30d1\u30b9\u30ef\u30fc\u30c9\u306f\u5909\u66f4\u3055\u308c\u307e\u3057\u305f\u3002\u4ee5\u524d\u306e\u30b5\u30a4\u30f3\u30a4\u30f3\u306e\u5931\u52b9\u306f\u5f8c\u307b\u3069\u53cd\u6620\u3055\u308c\u307e\u3059\u3002",
    error_unavailable_title: "\u305f\u3060\u3044\u307e\u51e6\u7406\u3067\u304d\u307e\u305b\u3093",
    error_unavailable: "\u305f\u3060\u3044\u307e\u51e6\u7406\u3067\u304d\u307e\u305b\u3093\u3002\u3057\u3070\u3089\u304f\u3057\u3066\u304b\u3089\u3084\u308a\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    code_mail_subject: "{brand} \u306e\u78ba\u8a8d\u30b3\u30fc\u30c9",
    code_mail_body: "\u78ba\u8a8d\u30b3\u30fc\u30c9:{code}\n15 \u5206\u306e\u3042\u3044\u3060\u6709\u52b9\u3067\u3059\u3002\u5fc3\u5f53\u305f\u308a\u304c\u7121\u3051\u308c\u3070\u3001\u3053\u306e\u30e1\u30fc\u30eb\u306f\u6368\u3066\u3066\u304f\u3060\u3055\u3044\u3002",
    mail_stop_footer: "\u3053\u306e\u304a\u77e5\u3089\u305b\u3092\u6b62\u3081\u308b:",
  },
  en: {
    lang: "en",
    sign_up_title: "Create an account",
    sign_up_submit: "Create account",
    sign_up_to_sign_in: "Already have an account? Sign in",
    sign_in_title: "Sign in",
    sign_in_submit: "Sign in",
    sign_in_to_sign_up: "Create an account",
    sign_in_to_reset: "Forgot your password?",
    sign_in_with_google: "Sign in with Google",
    sign_in_with_github: "Sign in with GitHub",
    sign_out_title: "Sign out",
    sign_out_submit: "Sign out",
    verify_title: "Verify your email address",
    verify_lead: "We sent a 6-digit verification code to your email address. Enter it below. The code is valid for 15 minutes.",
    verify_submit: "Verify",
    resend_submit: "Resend the code",
    reset_request_title: "Request a password reset",
    reset_request_lead: "We will send a 6-digit verification code to your registered email address.",
    reset_request_submit: "Send the code",
    reset_code_title: "Reset your password",
    reset_code_lead: "If the address is registered, we sent a 6-digit verification code to it. Enter it below. The code is valid for 15 minutes.",
    reset_code_submit: "Verify",
    reset_code_to_request: "Request a new reset",
    reset_password_title: "Choose a new password",
    reset_password_submit: "Set password",
    change_password_title: "Change your password",
    change_password_submit: "Change password",
    change_password_done: "Your password has been changed.",
    back_to_sign_in: "Back to sign in",
    back_to_app: "Back to the app",
    phone_title: "Verify your phone number",
    phone_lead: "We will send a verification code by SMS. Enter your mobile phone number.",
    phone_submit: "Send the code",
    phone_sms_note: "We send the verification code by SMS. Message and data rates may apply.",
    phone_verify_lead: "We sent a 6-digit verification code by SMS. Enter it below. The code is valid for 15 minutes.",
    phone_verify_submit: "Verify",
    phone_back_to_input: "Enter the number again",
    challenge_legal_html: "This page is protected by reCAPTCHA, and the Google <a href=\"https://policies.google.com/privacy\">Privacy Policy</a> and <a href=\"https://policies.google.com/terms\">Terms of Service</a> apply.",
    mail_stop_title: "Stop notification emails",
    mail_stop_lead: "This stops notification emails from {brand}. Verification codes and important notices are still delivered.",
    mail_stop_submit: "Stop",
    mail_stop_done: "Notification emails are stopped. Verification codes and important notices are still delivered.",
    link_title: "Manage sign-in methods",
    link_google_submit: "Link Google",
    link_github_submit: "Link GitHub",
    unlink_google_submit: "Unlink Google",
    unlink_github_submit: "Unlink GitHub",
    link_fresh_required_title: "Please sign in again",
    link_fresh_required_message: "Before linking an identity, sign in again with your current method (linking is allowed only within 10 minutes of signing in).",
    link_retry_title: "Could not link",
    link_retry_message: "Please try linking again. You must come back signed in, in the same browser that started the link.",
    consent_title: "Connect an app to {brand}",
    consent_lead: "{client} (redirecting to {host}) will be able to use {entry} of {brand} on your behalf.",
    consent_subject_label: "Acting as:",
    consent_choose_below: "Choose with the buttons below",
    consent_default_can: "Can do: this app can perform, on your behalf, the actions you can perform in {entry}. Those actions are treated as yours.",
    consent_loopback_warning: "This app is a program running on your own device. Do not allow it unless you started it yourself.",
    consent_revoke_note: "You can revoke access later from your account settings or by changing your password.",
    consent_unfamiliar_note: "If you do not recognize this screen, close it without allowing access.",
    consent_allow_one: "Allow",
    consent_allow_as: "Allow as {subject}",
    consent_deny: "Deny",
    consent_refused_title: "This account cannot connect",
    consent_no_subject_message: "This account has no identity that can be used here. Sign in again with another account.",
    consent_bad_client_message: "This app's registration or redirect cannot be verified. Reconnect from the app.",
    consent_switch_account: "Sign in with another account",
    relay_refused_title: "Cannot sign in",
    relay_bad_entry_message: "The entry point to this sign-in is not valid. Start again from the site you were opening.",
    redirect_bad_entry_message: "The entry point to this page is not valid. Start again from the page URL.",
    email_label: "Email address",
    password_label: "Password",
    new_password_label: "New password",
    old_password_label: "Current password",
    password_hint: "Use at least 6 characters, including both letters and digits.",
    code_label: "Verification code",
    phone_label: "Mobile phone number",
    sending_title: "Sending\u2026",
    sending_sms_note: "Sending the SMS",
    notice_password_reset: "Your password has been changed. Please sign in.",
    notice_code_resent: "We sent the verification code again.",
    notice_linked: "A sign-in method was added.",
    notice_unlinked: "A sign-in method was removed.",
    error_human_check: "The human check did not pass. Please try again.",
    error_phone_format: "Enter the mobile phone number in a valid format.",
    error_email_format: "Check the format of the email address.",
    error_password_length: "The password must be 1 to 256 characters.",
    error_password_weak: "Use at least 6 characters, including both letters and digits.",
    error_code_format: "Enter the verification code as 6 digits.",
    error_ticket_expired: "This verification code can no longer be used (expired, already used, or too many attempts). Sign in again to receive a new code.",
    error_phone_ticket_expired: "This verification code can no longer be used (expired, already used, or too many attempts). Enter the phone number again to receive a new code.",
    error_reset_code_or_ticket: "The verification code is wrong or can no longer be used (expired or too many attempts). If it is wrong, enter it again; if it cannot be used, request a new reset.",
    error_reset_ticket_expired: "This request can no longer be used (expired or already used). Request a new reset.",
    error_invalid_argument: "Check your input.",
    error_email_taken_prefix: "This email address is already registered. ",
    error_email_taken_link: "Please sign in.",
    error_too_many_codes_bound: "Please try signing in again later.",
    error_too_many_codes_prefix: "The limit for sending verification codes was reached. Try again later, or ",
    error_too_many_codes_link: "continue with a password reset.",
    error_phone_too_many_codes: "The limit for sending verification codes was reached. Try again later.",
    error_too_many_requests: "Please wait a while and try again.",
    error_invalid_credentials: "The email address or password is wrong.",
    error_forbidden: "You need to sign in for this action.",
    error_invalid_code: "The verification code is wrong.",
    error_not_found: "This link is not valid.",
    error_phone_taken: "This phone number cannot be used.",
    error_account_disabled: "This account cannot be used.",
    error_upstream_retry: "Please sign in again.",
    error_upstream_failed: "Sign-in failed. Please try again.",
    error_identity_taken: "This account is already linked to someone else.",
    error_last_credential: "The last sign-in method cannot be removed.",
    error_password_changed_pending: "Your password was changed. Revoking earlier sign-ins will take effect shortly.",
    error_unavailable_title: "Temporarily unavailable",
    error_unavailable: "This cannot be processed right now. Please try again later.",
    code_mail_subject: "Your {brand} verification code",
    code_mail_body: "Verification code: {code}\nThe code is valid for 15 minutes. If you did not request it, you can ignore this email.",
    mail_stop_footer: "Stop these notifications:",
  },
};

export const LOCALES = Object.keys(DICTIONARIES);

const isRecord = (value) => value !== null && typeof value === 'object' && !Array.isArray(value);

function canonicalKey(key) {
  return Object.hasOwn(LEGACY_ALIASES, key) ? LEGACY_ALIASES[key] : key;
}

function toPairObject(key, value) {
  const out = {};
  const entries = Array.isArray(value) ? value : isRecord(value) ? Object.entries(value) : null;
  if (entries === null) throw new Error(`texts.${key} must be a list of pairs or an object`);
  for (const pair of entries) {
    if (!Array.isArray(pair) || pair.length !== 2 || typeof pair[0] !== 'string' || typeof pair[1] !== 'string') {
      throw new Error(`texts.${key} entries must be [string, string] pairs`);
    }
    out[pair[0]] = pair[1];
  }
  return out;
}

function toReasons(value) {
  if (!Array.isArray(value)) throw new Error('texts.reasons must be a list');
  return value.map((item) => {
    const key = item?.key;
    const message = item?.message;
    const hide = item?.hide_links ?? item?.hideLinks ?? [];
    if (typeof key !== 'string' || typeof message !== 'string' || !Array.isArray(hide)) {
      throw new Error('texts.reasons entries need a key, a message and a list hide_links');
    }
    return { key, message, hide_links: hide.map(String) };
  });
}

/**
 * Builds the `texts` object the IdP screens read.
 * `baseLocale` is `"ja"` or `"en"`. `overrides` maps a text key to the app's value; keys renamed in
 * 0.1.0 are accepted under their old names. An unknown key or a wrongly shaped value throws.
 */
export function resolveTexts(baseLocale, overrides = {}) {
  const base = DICTIONARIES[baseLocale];
  if (base === undefined) {
    throw new Error(`texts: unknown base locale ${JSON.stringify(baseLocale)} (expected one of ${LOCALES.join(', ')})`);
  }
  if (!isRecord(overrides)) throw new Error('texts: overrides must be an object');
  const texts = { lang: baseLocale, ...base };
  for (const key of OPTIONAL_KEYS) texts[key] = null;
  for (const key of PAIR_KEYS) texts[key] = {};
  texts.reasons = [];
  for (const [rawKey, value] of Object.entries(overrides)) {
    const key = canonicalKey(rawKey);
    if (key === 'lang') throw new Error('texts: lang is set by the base locale');
    if (key === 'reasons') texts.reasons = toReasons(value);
    else if (PAIR_KEYS.includes(key)) texts[key] = toPairObject(key, value);
    else if (OPTIONAL_KEYS.includes(key)) {
      if (value !== null && typeof value !== 'string') throw new Error(`texts.${key} must be a string or null`);
      texts[key] = value;
    } else if (STRING_KEYS.includes(key)) {
      if (typeof value !== 'string') throw new Error(`texts.${key} must be a string`);
      texts[key] = value;
    } else {
      throw new Error(`texts: unknown key ${JSON.stringify(rawKey)}`);
    }
  }
  return texts;
}
