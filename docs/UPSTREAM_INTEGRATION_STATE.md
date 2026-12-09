integrated_upstream_tip: 27cbc4419c501aa3e4e41f8ccd267f7dfb263d66
integrated_through_date: 2026-09-24
slice: 4
floor_tag: v3.2.0

# Upstream integration state (DRIFT-01)

Git merge-base with `plausible/analytics` stays at the fork when slice merges are
squash-merged to `main`. The `integrated_upstream_tip` line above records the
**upstream commit whose content is integrated**, so drift can be measured as
commits after that tip (`scripts/ops/upstream-merge.sh status`).

Update the tip and `floor_tag` at the end of each Phase 3 slice PR. `floor_tag` is the
last stable upstream release tag fully integrated; `scripts/ci/check-upstream-security-tags.sh`
only examines tags newer than it (the `FLOOR_TAG` env var overrides it).

| Slice | Upstream tip | PR |
|-------|----------------|-----|
| 1 | `7b18ffcab4` (2026-03-31) | #161 |
| 2 | `5e2f1036da` (2026-06-30) | #163 |
| 3 | `0f362bd84e` (2026-09-21) | #164 |
| 4 | `27cbc4419c` (2026-09-24) | #187 |
