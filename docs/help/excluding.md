# Excluding visits

**Site settings → Shields** rejects incoming traffic before it is recorded. Rules do not
change past data.

| Shield | Rejects | Limit |
|---|---|---|
| IP addresses | Visits from the address | 30 |
| Countries | Visits from the country | 30 |
| Pages | Events on matching [paths](top-pages.md#block-traffic-from-specific-pages-or-sections) | 30 |
| Hostnames | Everything not on the allowed list | 10 |

To exclude only your own browser, use the [opt-out flag](excluding-localstorage.md).

## Exclude visits by country

Add the country under **Shields → Countries**.

## Exclude visits by hostname

Under **Shields → Hostnames**, list the hostnames to **accept**. All hostnames are recorded until
you add the first rule; after that, only listed ones.
