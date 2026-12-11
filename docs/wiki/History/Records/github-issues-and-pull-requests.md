---
type: record
tags: [delivery, documentation]
summary: Initial GitHub intake for devmasx/merge-branch covering 24 issues and 22 pull requests.
---

# GitHub issues and pull requests

Snapshot taken on 2026-12-11 for [devmasx/merge-branch](https://github.com/devmasx/merge-branch). The first intake covers 24 issues (14 open) and 22 pull requests (16 merged, 5 closed without merge, 1 open). Dates and states are from GitHub. Each row links to its source, including the discussion.

For the current implementation, start at the [repository note](../../Knowledge/Repositories/merge-branch.md). The [Bundler incident](../incidents/bundler-startup.md) and [merge feedback opportunity](../../Opportunities/merge-outcomes.md) bring together related entries.

## Issues

| GitHub | State | Opened | Closed | What it records |
| --- | --- | --- | --- | --- |
| [#47](https://github.com/devmasx/merge-branch/issues/47) | open | 2026-12-10 | — | Reported the Bundler startup failure after #44, with cause and reproduction context. |
| [#45](https://github.com/devmasx/merge-branch/issues/45) | open | 2026-12-08 | — | Reported the same missing Gemfile error immediately after #44. |
| [#42](https://github.com/devmasx/merge-branch/issues/42) | closed | 2025-02-03 | 2025-02-03 | Reported a missing target-branch workflow run. The reporter later saw it trigger after a token change, with causality uncertain. |
| [#37](https://github.com/devmasx/merge-branch/issues/37) | open | 2023-01-27 | — | Requested branch replacement instead of merging. |
| [#36](https://github.com/devmasx/merge-branch/issues/36) | open | 2022-11-17 | — | Requested action outputs for success, conflicts and skips. |
| [#34](https://github.com/devmasx/merge-branch/issues/34) | open | 2022-09-02 | — | Reported an API 403. The issue led to the token permissions examples in PR #41. |
| [#33](https://github.com/devmasx/merge-branch/issues/33) | closed | 2022-08-24 | 2022-09-06 | Requested clearer feedback when a merge is skipped. |
| [#32](https://github.com/devmasx/merge-branch/issues/32) | open | 2022-03-09 | — | Asked to preserve the original author and commit message on the target branch. |
| [#30](https://github.com/devmasx/merge-branch/issues/30) | open | 2022-02-24 | — | Reported API 409 merge conflicts. One reporter confirmed conflicting files by comparing the same branches in a PR. |
| [#27](https://github.com/devmasx/merge-branch/issues/27) | closed | 2021-12-22 | 2021-12-23 | Asked about deleting merged branches. The issue points to GitHub settings as an option. |
| [#26](https://github.com/devmasx/merge-branch/issues/26) | closed | 2021-12-10 | 2021-12-15 | Asked how branch protection applies to automated merges. |
| [#25](https://github.com/devmasx/merge-branch/issues/25) | open | 2021-11-22 | — | Requested automatic conflict resolution and discussed exposing a conflict outcome. |
| [#24](https://github.com/devmasx/merge-branch/issues/24) | open | 2021-11-14 | — | Requested fast-forward or merge-commit avoidance. PR #28 handles identical content only. |
| [#23](https://github.com/devmasx/merge-branch/issues/23) | open | 2021-11-02 | — | Reported an empty merge message after the optional `message` input landed. |
| [#19](https://github.com/devmasx/merge-branch/issues/19) | open | 2021-10-20 | — | Reported API 403 with labeled PRs from forks. |
| [#18](https://github.com/devmasx/merge-branch/issues/18) | closed | 2021-10-14 | 2021-10-29 | Requested a configurable merge message, implemented in PR #20. |
| [#16](https://github.com/devmasx/merge-branch/issues/16) | closed | 2021-09-09 | 2022-11-21 | Reported an unavailable `1.4.0` ref. A later comment confirmed `v1.4.0` worked. |
| [#13](https://github.com/devmasx/merge-branch/issues/13) | open | 2021-05-11 | — | Reported unexpected merge conflicts when maintaining a preview branch. PR #22 added logging. |
| [#12](https://github.com/devmasx/merge-branch/issues/12) | open | 2021-04-27 | — | Asked about using another token to trigger downstream workflows. |
| [#11](https://github.com/devmasx/merge-branch/issues/11) | open | 2020-12-14 | — | Investigated labeled-event filters and the distinction between the PR merge ref and its head branch. |
| [#7](https://github.com/devmasx/merge-branch/issues/7) | closed | 2020-08-20 | 2020-08-20 | Reported API 404 for the target branch. Comments describe different outcomes depending on the ref and permissions. |
| [#6](https://github.com/devmasx/merge-branch/issues/6) | closed | 2020-07-22 | 2020-11-02 | Reported API 500 with empty merge source inputs. The maintainer pointed to PR #9 as the fix. |
| [#3](https://github.com/devmasx/merge-branch/issues/3) | closed | 2020-06-08 | 2020-10-04 | Asked how the event's `GITHUB_SHA` is used and how to override the source branch. |
| [#2](https://github.com/devmasx/merge-branch/issues/2) | closed | 2019-12-10 | 2020-03-15 | Asked how to merge pushes from release branches into `master`. |

## Pull requests

| GitHub | State | Opened | Closed | What it records |
| --- | --- | --- | --- | --- |
| [#46](https://github.com/devmasx/merge-branch/pull/46) | merged | 2026-12-08 | 2026-12-10 | Set an absolute Bundler Gemfile path and made Docker smoke tests run from the Actions workspace. |
| [#44](https://github.com/devmasx/merge-branch/pull/44) | merged | 2026-12-07 | 2026-12-07 | Updated Ruby, Bundler and Octokit, split Docker stages, and introduced the `bundle exec` startup later fixed by #46. |
| [#43](https://github.com/devmasx/merge-branch/pull/43) | merged | 2026-10-18 | 2026-10-18 | Added the CI test script, corrected validation specs and documented test and release workflows. |
| [#41](https://github.com/devmasx/merge-branch/pull/41) | merged | 2024-12-03 | 2026-10-18 | Documented `contents: write` in workflow examples. |
| [#40](https://github.com/devmasx/merge-branch/pull/40) | closed | 2024-09-10 | 2024-09-10 | Test PR with no description. Closed without merging. |
| [#39](https://github.com/devmasx/merge-branch/pull/39) | closed | 2024-09-10 | 2024-09-10 | Experiment with using the action in its own repository. Closed without merging. |
| [#38](https://github.com/devmasx/merge-branch/pull/38) | merged | 2023-02-16 | 2023-03-17 | Updated token examples and documented a custom merge message. |
| [#31](https://github.com/devmasx/merge-branch/pull/31) | closed | 2022-02-28 | 2022-08-02 | Proposed regex matching for target branches and reporting merge outcomes. Closed without merging. |
| [#29](https://github.com/devmasx/merge-branch/pull/29) | closed | 2022-02-14 | 2022-02-14 | Proposed regex matching for `target_branch`. Closed without merging. |
| [#28](https://github.com/devmasx/merge-branch/pull/28) | merged | 2022-01-26 | 2022-10-20 | Added `disable_fastforwards` to skip comparisons whose status is `identical`. |
| [#22](https://github.com/devmasx/merge-branch/pull/22) | merged | 2021-10-31 | 2021-10-31 | Added logs to aid merge diagnosis after issue #13. |
| [#21](https://github.com/devmasx/merge-branch/pull/21) | merged | 2021-10-29 | 2026-12-11 | Added explicit validation for empty target branches and missing labels in labeled mode. |
| [#20](https://github.com/devmasx/merge-branch/pull/20) | merged | 2021-10-28 | 2021-10-29 | Added the optional `message` input in response to issue #18. |
| [#17](https://github.com/devmasx/merge-branch/pull/17) | merged | 2021-09-11 | 2021-10-21 | Changed documentation examples to use `master`. |
| [#15](https://github.com/devmasx/merge-branch/pull/15) | merged | 2021-07-15 | 2021-08-29 | Added support for the runner-provided GitHub API endpoint for GitHub Enterprise. |
| [#14](https://github.com/devmasx/merge-branch/pull/14) | merged | 2021-07-13 | 2021-08-29 | Updated Addressable from 2.7.0 to 2.8.0. |
| [#10](https://github.com/devmasx/merge-branch/pull/10) | open | 2020-12-05 | — | Proposed a `merged-label` mode for labeling PRs after a merge. Open at the snapshot. |
| [#9](https://github.com/devmasx/merge-branch/pull/9) | merged | 2020-11-02 | 2020-11-02 | Fixed source input fallback when GitHub supplies empty strings. |
| [#8](https://github.com/devmasx/merge-branch/pull/8) | closed | 2020-10-02 | 2020-11-02 | Updated the README wording for the merge source input. |
| [#5](https://github.com/devmasx/merge-branch/pull/5) | merged | 2020-07-22 | 2020-07-22 | Added support for supplying the GitHub token as an action input. |
| [#4](https://github.com/devmasx/merge-branch/pull/4) | merged | 2020-07-17 | 2020-07-22 | Added an optional source branch override. |
| [#1](https://github.com/devmasx/merge-branch/pull/1) | merged | 2019-11-27 | 2019-11-27 | Added support for running a merge on events other than labeled PRs. |
