//// The pieces that are new in the split: the text dictionary resolved at run time, the standard
//// theme and its CSP hash computed at run time, and the signed-redirect path.

@external(javascript, "./yumemi_auth_runtime_check.mjs", "run")
fn run_checks() -> String

pub fn runtime_checks_test() {
  assert run_checks() == ""
}
