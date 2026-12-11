# Merge Branch

This repository publishes a Ruby-based Docker GitHub Action. The default branch is `master`. Workflows that reference `devmasx/merge-branch@master` pick up changes to that branch directly. Tagged releases use the code at their tag.

## Working on the action

- Start with [action.yml](action.yml) for public inputs and [README.md](README.md) for workflow examples. The entry point is [lib/index.rb](lib/index.rb). Input validation and label matching live in [lib/services/merge_branch_service.rb](lib/services/merge_branch_service.rb).
- Preserve input names, aliases, defaults, and observable behavior unless the task calls for a change. Check the README and existing workflows when changing the public interface.
- For runtime changes, run `sh script/test.sh`, the same command CI uses. It builds the images, runs RSpec, and runs Docker smoke tests from `/github/workspace`. The current smoke tests stop before calling GitHub's API. See the [test guide](.claude/skills/run-tests/SKILL.md) and [release guide](.claude/skills/release-version/SKILL.md).

## Project wiki

- Start at the [wiki index](docs/wiki/index.md) and use the [classification guide](docs/wiki/labels.md). The root [marker](.wiki.json) lets the local docs-ingestion MCP discover `docs/wiki` from the checkout.
- For ingestion, pass the checkout's absolute path as `cwd` and confirm that the MCP selects this project wiki. Read the index and existing topic notes before writing. Use `wiki_ingest` with the selected root and the current revision when updating a note.
- Cite source URLs and dates. Keep reports and requests distinct from verified behavior. For GitHub intake, check issue and PR states, the target branch, and relevant release tags before treating a change as available to users.
- Update the existing topic note and source record when new evidence arrives. Use GitHub item numbers to match entries, and keep the index linked to current notes. Commit the Markdown and project marker in Git. Keep local MCP indexes and caches out of commits.
