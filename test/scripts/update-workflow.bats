#!/usr/bin/env bats

@test "update workflow runs only in the upstream repository" {
  # A job-level key (four spaces), not a step condition.
  grep -qx "    if: github.repository == 'coder/code-server'" .github/workflows/update.yaml
}
