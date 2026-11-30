# Importing CSV files

**Site settings → Imports & exports → Import from CSV**. The files of an
[export](export-stats.md) are already in the right format.

File names are `imported_<table>_<YYYYMMDD>_<YYYYMMDD>.csv` (first and last date; the
`imported_` prefix is optional).

| Table | Columns |
|---|---|
| `visitors` | date, visitors, pageviews, bounces, visits, visit_duration |
| `sources` | date, source, referrer, utm_source, utm_medium, utm_campaign, utm_content, utm_term, pageviews, visitors, visits, visit_duration, bounces |
| `pages` | date, hostname, page, visits, visitors, pageviews, total_scroll_depth, total_scroll_depth_visits, total_time_on_page, total_time_on_page_visits |
| `entry_pages` | date, entry_page, visitors, entrances, visit_duration, bounces, pageviews |
| `exit_pages` | date, exit_page, visitors, visit_duration, exits, bounces, pageviews |
| `custom_events` | date, name, link_url, path, visitors, events |
| `locations` | date, country, region, city, visitors, visits, visit_duration, bounces, pageviews |
| `devices` | date, device, visitors, visits, visit_duration, bounces, pageviews |
| `browsers` | date, browser, browser_version, visitors, visits, visit_duration, bounces, pageviews |
| `operating_systems` | date, operating_system, operating_system_version, visitors, visits, visit_duration, bounces, pageviews |
