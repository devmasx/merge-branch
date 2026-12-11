---
type: incident
tags: [operations, delivery]
summary: Bundler startup regression introduced by PR #44 and fixed on master by PR #46.
---

# Bundler startup failure

The action exited with `Could not locate Gemfile` before calling GitHub. The affected workflows reported using `devmasx/merge-branch@master`.

- **2026-12-07.** [PR #44](https://github.com/devmasx/merge-branch/pull/44) switched startup to `bundle exec` while upgrading Ruby and dependencies.
- **2026-12-08.** [Issue #45](https://github.com/devmasx/merge-branch/issues/45) reported the startup failure. [PR #46](https://github.com/devmasx/merge-branch/pull/46) documented that Docker actions start in `/github/workspace`, where Bundler could not find the action's Gemfile.
- **2026-12-10.** [PR #46](https://github.com/devmasx/merge-branch/pull/46) merged as `0e7a043`. The runtime sets `BUNDLE_GEMFILE=/action/Gemfile` and the smoke tests run from `/github/workspace`. The [maintainer's verification](https://github.com/devmasx/merge-branch/pull/46#issuecomment-7603686009) reports reproducing the failure and passing four RSpec examples and both smoke tests with the fix. [Issue #47](https://github.com/devmasx/merge-branch/issues/47) separately documented the same symptom.

At the 2026-12-11 snapshot, both issues remained open and the fix was present in the inspected [Dockerfile](../../../../Dockerfile). Reporter confirmation after the merge was pending. See the [GitHub history](../Records/github-issues-and-pull-requests.md).
