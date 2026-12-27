//// The public documentation (the HTML that `gleam docs build` writes) has no Japanese character,
//// has no page for an internal module, and does not link back to hexdocs.pm.

@external(javascript, "./yumemi_auth_docs_test_ffi.mjs", "docs_findings")
fn docs_findings() -> String

pub fn documentation_is_english_test() {
  assert docs_findings() == ""
}
