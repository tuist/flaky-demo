# Flaky demo

A small macOS framework with a test that fails on its first attempt and passes on retry. CI runs it with retries and reports the results to the Tuist project [tuist/flaky-demo](https://tuist.dev/tuist/flaky-demo), so Tuist marks the test flaky. An automation then sends a webhook to an Amp thread, which finds the cause and fixes it.

Run the tests locally:

```sh
mise install
tuist test -- -retry-tests-on-failure -test-iterations 3
```
