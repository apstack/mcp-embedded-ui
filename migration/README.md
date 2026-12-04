# SDK monorepo migration

[`sources.tsv`](sources.tsv) records the original `main` tip of each SDK and
its rewritten counterpart. The `main` ancestry of each SDK was imported with
`git filter-repo --to-subdirectory-filter <language>` and merged into the
monorepo. Original commit IDs and historical release tags remain in the old
repositories; they were not copied into the monorepo's tag namespace.

To land the migration, use a merge commit (not squash or rebase), so the
imported commits remain reachable from `main`. No package is released by
this migration. Before archiving the old repositories, verify the registry
publishing permissions from the new repository and add migration links to
the old repositories.
