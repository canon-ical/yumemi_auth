//// Google OIDC, GitHub, same-email policy and link / unlink.
//// Each section runs in a child `node` process and returns an empty string when it passes.

@external(javascript, "./yumemi_auth_f10_check.mjs", "run_section")
fn run_section(section: String) -> String

pub fn spec_consistency_test() {
  assert run_section("spec_consistency") == ""
}

pub fn critical_detection_test() {
  assert run_section("critical_detection") == ""
}

pub fn functional_completeness_test() {
  assert run_section("functional_completeness") == ""
}
