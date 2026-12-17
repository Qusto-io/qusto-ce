# Modifications

Date: 2026-11-11

Qusto Community Edition is derived from Plausible Analytics. The upstream merge-base of this tree is `27cbc4419c`. This file is the dated record that the work has been modified. It is not a generated diff. A later check regenerates it from the merge log of each `v*-ce` tag.

## Changes from upstream

- ClickHouse database renamed from `plausible_events_db` to `qusto`
- JavaScript tracker global: `window.qusto` is primary, and `window.plausible` remains as a compatibility shim
- Custom events: `product_view`, `add_to_cart`, `purchase`
- AI referrer detection for ChatGPT, Perplexity, Claude, Gemini
- Geo-name fields on the public stats API. There is no private bridge between this repository and the managed service
- 2026-12-17: a `ce` instance no longer loads `config/.env.dev`, and refuses to start with an example `SECRET_KEY_BASE` or `TOTP_VAULT_KEY` from this repository
- `POST /api/v1/sites` and `DELETE /api/v1/sites/:domain` write and remove a site row for managed Qusto. The token is `QUSTO_PROVISION_TOKEN`. An empty timezone is stored as `Europe/Berlin`. Create writes `sites` plus `site_memberships` for team 1 and user 1 and does not call `Plausible.Sites.create/3`; delete removes the site as the dashboard does, so its statistics are queued for erasure
- Deleted sites' statistics are erased by a daily job on every install (upstream: weekly, cloud only), including the Qusto tables and materialized views (2026-11-30)
- The reset and delete wording in site settings and help says what is erased and what is only hidden (2026-11-30)

`extra/` is not in this tree. The public history was rewritten in November 2026, so no branch or tag contains it. Those files are Plausible's, and this record does not claim a right to them. No Mix environment compiles them.

All modifications in this repository are under the GNU AGPL v3.0, the same licence as the upstream work.
