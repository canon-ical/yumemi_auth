//// Sessions, browsers, standard HTML screens and sweeps.
//// Each section runs in a child `node` process and returns an empty string when it passes.

@external(javascript, "./yumemi_auth_f6_check.mjs", "run_section")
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
