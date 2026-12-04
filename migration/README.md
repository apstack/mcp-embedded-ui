# SDK monorepo migration

[`sources.tsv`](sources.tsv) records the original `main` tip of each SDK and
its rewritten counterpart. The `main` ancestry of each SDK was imported with
`git filter-repo --to-subdirectory-filter <language>` and merged into the
monorepo. Original commit IDs and historical release tags remain in the old
repositories; they were not copied into the monorepo's tag namespace.

To land the migration, use a merge commit (not squash or rebase), so the
imported commits remain reachable from `main`. The release workflow is manual:
from the merged release commit, build from `python/`, `typescript/`, and `rust/`
and publish to PyPI, npm, and crates.io respectively. Verify that all three
registries show the intended versions before announcing the coordinated release.
Before archiving the old repositories, add migration links there.
