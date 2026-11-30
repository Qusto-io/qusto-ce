# Stats API

Create a key in **Settings → API keys** and send it as a bearer token.

```bash
curl https://YOUR-INSTANCE/api/v2/query \
  -H "Authorization: Bearer $API_KEY" -H "Content-Type: application/json" \
  -d '{"site_id":"example.com","metrics":["visitors","pageviews"],
       "date_range":"7d","dimensions":["visit:source"]}'
```

The full request format is in the instance's own schema:
`https://YOUR-INSTANCE/api/docs/query/schema.json`.

Request fields: `site_id`, `metrics` and `date_range` are required; `dimensions`, `filters`,
`order_by`, `include` and `pagination` (`limit` up to 10000, `offset`) are optional.

Requests are rate limited per key; a `429` response says which limit was reached.

## Metrics

`visitors`, `visits`, `pageviews`, `views_per_visit`, `bounce_rate`, `visit_duration`, `events`,
`percentage`, `conversion_rate`, `group_conversion_rate`, `time_on_page`, `scroll_depth`.
Revenue metrics need features that Community Edition does not include.

## Properties

Use these as `dimensions` and in filters: `event:name`, `event:page`, `event:hostname`,
`event:goal`, `event:props:<name>`, `visit:source`, `visit:channel`, `visit:referrer`,
`visit:utm_source`, `visit:utm_medium`, `visit:utm_campaign`, `visit:utm_content`,
`visit:utm_term`, `visit:device`, `visit:screen`, `visit:browser`, `visit:browser_version`,
`visit:os`, `visit:os_version`, `visit:country`, `visit:region`, `visit:city`,
`visit:entry_page`, `visit:exit_page`. Time dimensions: `time`, `time:hour`, `time:day`,
`time:week`, `time:month`.

Filters look like `["is", "visit:country", ["EE"]]`. Operators include `is`, `is_not`,
`contains`, `contains_not`, and can be combined with `and`, `or` and `not`.

## Time periods

`date_range` in version 2: `all`, `day`, `24h`, `7d`, `28d`, `30d`, `91d`, `month`, `6mo`,
`12mo`, `year`, or two ISO 8601 dates such as `["2026-01-01", "2026-01-31"]`.

The older version 1 endpoints (`/api/v1/stats/aggregate`, `/breakdown`, `/timeseries`,
`/realtime/visitors`) take `period`: `day`, `7d`, `30d`, `month`, `6mo`, `12mo` or `custom`.
With `custom`, add `date=2026-01-01,2026-01-31`. Breakdown `limit` is 1 to 1000 (default 100).

## Filtering by goals

A filter on `event:goal` only accepts goals configured for the site. Add the
[goal](goal-conversions.md) first, and use its display name.

## Filtering imported stats

Imported history is aggregated, so many filter and property combinations cannot include it. The
response then carries a warning and leaves imported data out.
