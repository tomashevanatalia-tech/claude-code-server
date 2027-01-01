#!/usr/bin/env bats

# GitHub blocks pull_request_target on public repositories by default, so such a
# workflow fails at startup on every closed pull request.
@test "no workflow uses the pull_request_target trigger" {
  ! grep -rn "pull_request_target" .github/workflows
}
