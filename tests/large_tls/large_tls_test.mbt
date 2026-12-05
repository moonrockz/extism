///|
test "Deadline in a program with 512 KiB of thread-local storage: the watchdog starts and stops a loop" {
  assert_eq(@large_tls.touch(512 * 1024 - 1), 1)
  assert_eq(@engine.Engine::default().bounds().interruption, Enforced)
  let engine = @engine.Engine::default()
  let instance = engine
    .compile(@large_tls.spin_module())
    .instantiate(@engine.Imports::new())
  let deadline = @engine.Deadline::parse(100)
  // The largest budget is a backstop: when the deadline does not stop the loop, the call ends with
  // BudgetExhausted after some seconds and the test fails, instead of a run that never ends.
  let backstop = @engine.Budget::parse(2147483647L)
  let start = @env.now()
  let error = try instance.call("spin", [], deadline~, budget=backstop) catch {
    error => error
  } noraise {
    _ => fail("the call must stop")
  }
  let elapsed = @env.now() - start
  assert_true(error is Interrupted)
  assert_true(elapsed >= 90UL && elapsed < 1000UL)
  assert_eq(@engine.live_watchdogs(), 0)
}
