//// SMS phone verification (Firebase) and re-verification.
//// Each section runs in a child `node` process and returns an empty string when it passes.

@external(javascript, "./yumemi_auth_f11_check.mjs", "run_section")
fn run_section(section: String) -> String

pub fn critical_pg_test() {
  assert run_section("critical_pg") == ""
}

pub fn flows_pg_test() {
  assert run_section("flows_pg") == ""
}

pub fn normalize_and_firebase_test() {
  assert run_section("normalize_and_firebase") == ""
}
