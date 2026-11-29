# Troubleshooting the installation

## How to manually check your integration

1. Open your site in a normal browser window (not an automated one, and not `localhost`).
2. Open the developer tools, **Network** tab, and reload.
3. Look for the script request (`/js/….js`) and then a request to `/api/event`.
4. A `202` response to `/api/event` means the event was accepted. Check the dashboard.

| What you see | Likely cause |
|---|---|
| No script request | The snippet is not on this page |
| Script loads, no `/api/event` | `qusto.init()` is missing, or an old `plausible.init()` snippet is in use |
| Console says the event was ignored | Localhost, an automated browser, or your own [opt-out flag](excluding-localstorage.md) |
| Request blocked | A content blocker or a [content security policy](#does-your-site-use-a-content-security-policy-csp) |
| Accepted but not shown | A [shield rule](excluding.md) matches, or the domain differs from the site's domain |

## Have you cleared the cache of your site?

Caching plugins and CDNs may still serve pages without the snippet. Clear them and reload.

## Does your site use a content security policy (CSP)?

Allow your instance in `script-src` and `connect-src`. The inline part of the snippet also
needs a nonce or hash.

```
script-src https://YOUR-INSTANCE 'sha256-…';
connect-src https://YOUR-INSTANCE;
```
