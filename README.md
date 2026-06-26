# sg-trigger-test

Minimal Terraform repo to exercise StackGuardian VCS webhook triggers.

Uses only the `null` and `random` providers — plans and applies with **no cloud
credentials**, so a workflow run completes end-to-end and produces plan facts.

## What it's for

- Trigger a `github_webhook` workflow run on push / PR / tag.
- Produce a plan (resources + outputs) to populate the run Summary.

## Trigger scenarios

| Scenario | How | Expected event |
|----------|-----|----------------|
| Push     | commit to `main`            | `ghEventType: push` |
| PR       | open a PR against `main`    | `ghEventType: pull_request` (carries `headSha`) |
| Tag      | `git tag v0.1.0 && git push --tags` | tag creation |
