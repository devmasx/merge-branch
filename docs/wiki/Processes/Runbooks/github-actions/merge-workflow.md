---
type: runbook
tags: [operations, delivery]
summary: Checks for workflow triggers, tokens, branch references and merge outcomes.
---

# Troubleshoot a merge workflow

1. **Check the action ref and when it fails.** If the action exits during startup with `Could not locate Gemfile`, compare the ref against the fix in [the Bundler incident](../../../History/incidents/bundler-startup.md). Check the [repository note](../../../Knowledge/Repositories/merge-branch.md) for what was present at intake.
2. **Check the event and the inputs.** `type: now` runs without a label condition. Labeled mode needs the labeled PR event and a matching `label_name`. A PR event's `github.ref` can be a PR merge ref. Inspect the event payload when choosing between source and target branch names. [Issue #11](https://github.com/devmasx/merge-branch/issues/11) (2020-12-14), [issue #7](https://github.com/devmasx/merge-branch/issues/7) (2020-08-20), and [PR #21](https://github.com/devmasx/merge-branch/pull/21) (2026-12-11) document these cases.
3. **Check the token and target branch.** For a 403, verify the token context and the job's `contents: write` permission. Check whether a fork PR or repository policy limits write access. For a 404, verify the exact target branch name and that the token can access it. For a 409, compare the branches for conflicts and check the target branch's protection rules. [Issues #19](https://github.com/devmasx/merge-branch/issues/19) (2021-10-20), [#26](https://github.com/devmasx/merge-branch/issues/26) (2021-12-10), [#30](https://github.com/devmasx/merge-branch/issues/30) (2022-02-24), [#34](https://github.com/devmasx/merge-branch/issues/34) (2022-09-02), and [PR #41](https://github.com/devmasx/merge-branch/pull/41) (2026-10-18) provide the reported symptoms and permission examples.
4. **Check related workflow runs.** If a merge succeeded but a push-triggered workflow did not run, verify the token that performed the merge and GitHub's rules for triggering workflows from automation. [Issue #12](https://github.com/devmasx/merge-branch/issues/12) (2021-04-27) discusses this restriction. The report in [issue #42](https://github.com/devmasx/merge-branch/issues/42) (2025-02-03) resolved after a token change, with the cause left unconfirmed.
