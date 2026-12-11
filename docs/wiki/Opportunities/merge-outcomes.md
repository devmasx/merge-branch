---
type: opportunity
tags: [operations, delivery]
summary: User reports and proposals about distinguishing merge success, conflict and skip outcomes.
---

# Make merge outcomes clear to workflows

A workflow author asked for outputs that distinguish success, conflict and skip in [issue #36](https://github.com/devmasx/merge-branch/issues/36) (2022-11-17). Earlier reports describe silent skips in [#33](https://github.com/devmasx/merge-branch/issues/33) (2022-08-24) and difficulty distinguishing merge conflicts in [#13](https://github.com/devmasx/merge-branch/issues/13) (2021-05-11). A commenter on [#25](https://github.com/devmasx/merge-branch/issues/25) (2022-03-11) wanted a workflow step to react to conflicts.

[PR #22](https://github.com/devmasx/merge-branch/pull/22) added logs on 2021-10-31. [PR #31](https://github.com/devmasx/merge-branch/pull/31) proposed success and failure reporting alongside regex target branches and closed without merging on 2022-08-02. At intake, [action.yml](../../../action.yml) declared no outputs. Whether and how to add them remains open in #36.

See [workflow troubleshooting](../Processes/Runbooks/github-actions/merge-workflow.md) for interpreting the current behavior.

## Proposed workflow contract

Document candidate outcomes for a created merge, an already integrated revision, a label mismatch, an identical comparison skipped by request, and a merge conflict. GitHub distinguishes a created merge (`201`), a revision already merged (`204`), and a conflict (`409`). Today the [entry point](../../../lib/index.rb) emits the same completion log for the first two when the merge call returns successfully. [GitHub merge endpoint](https://docs.github.com/en/rest/branches/branches#merge-a-branch)

Keep the existing inputs and failing exit status for conflicts and API errors. Expose a stable result and the resulting merge SHA when available. Verify the outputs and exit status together so downstream jobs can react consistently to skips and failures. The [environment branch promotion study](environment-branch-promotion.md) describes how the next stage would consume this contract.
