---
type: reference
tags: [architecture, delivery]
summary: Current action inputs, runtime and release references at the first GitHub intake.
---

# Merge Branch

Verified against [master at 5a451c1](https://github.com/devmasx/merge-branch/tree/5a451c10db58a8b0e0bb44dabdcb198eb5840e84) on 2026-12-11. The [action manifest](../../../../action.yml), [entry point](../../../../lib/index.rb), and [README](../../../../README.md) document the implementation and workflow examples.

- The action runs Ruby in Docker and uses Octokit to compare and merge branches. `labeled` (the default) checks that the PR event and label match. `now` runs without that check. Support for other events and custom API endpoints landed in [#1](https://github.com/devmasx/merge-branch/pull/1) (2019-11-27) and [#15](https://github.com/devmasx/merge-branch/pull/15) (2021-08-29).
- Merge source precedence is nonempty `head_to_merge`, then `from_branch`, then `GITHUB_SHA`. The empty-string fix landed in [#9](https://github.com/devmasx/merge-branch/pull/9) on 2020-11-02. The action now rejects empty `target_branch` and requires a nonempty `label_name` in labeled mode after [#21](https://github.com/devmasx/merge-branch/pull/21) merged on 2026-12-11.
- The optional `message` input landed in [#20](https://github.com/devmasx/merge-branch/pull/20) on 2021-10-29. With `disable_fastforwards: true`, the action skips an `identical` API comparison, as implemented in [#28](https://github.com/devmasx/merge-branch/pull/28) on 2022-10-20. The option does not perform a fast-forward merge.
- GitHub listed [1.4.0](https://github.com/devmasx/merge-branch/releases/tag/1.4.0), published 2021-08-29, as the latest release at intake. The local `1.4.0` and `v1.4.0` tags resolve to commit `854d3ac`. Later changes such as #20, #28, #46 and #21 are present on the inspected `master` revision.

See [workflow troubleshooting](../../Processes/Runbooks/github-actions/merge-workflow.md), the [Bundler incident](../../History/incidents/bundler-startup.md), and the [GitHub history](../../History/Records/github-issues-and-pull-requests.md).
