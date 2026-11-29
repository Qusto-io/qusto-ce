# Excluding your own visits

Open your site, open the browser console and run:

```js
localStorage.qusto_ignore = 'true'
```

Visits from that browser on that site are no longer sent. To count them again:

```js
delete localStorage.qusto_ignore
```

The NPM package published by Plausible Analytics reads `localStorage.plausible_ignore` instead.
