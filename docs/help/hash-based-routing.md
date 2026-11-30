# Hash-based routing

If your pages are addressed after a `#` (for example `/#/pricing`), turn on
**hashed page paths** in the tracking settings, or pass it in the snippet:

```js
qusto.init({ hashBasedRouting: true })
```

Each hash change is then counted as a page view.
