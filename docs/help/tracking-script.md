# The tracking script

Each site has its own script, served by your instance. Copy the snippet from
**Site settings → General → Tracking** or from the installation page, and put it in the
`<head>` of every page you want to measure.

```html
<script async src="https://YOUR-INSTANCE/js/SCRIPT-ID.js"></script>
<script>
  window.qusto=window.qusto||function(){(qusto.q=qusto.q||[]).push(arguments)},qusto.init=qusto.init||function(i){qusto.o=i||{}};
  qusto.init()
</script>
```

Both parts are needed: the second one starts the script. Without `qusto.init()` nothing is sent.

> Snippets copied before this was corrected use `window.plausible` and `plausible.init()`.
> The script does not read those names, so such a site records nothing. Replace the snippet.

## Send custom events

```js
qusto('Signup')
qusto('Purchase', { props: { plan: 'yearly' } })
qusto('Autoplay', { interactive: false })
```

`interactive: false` keeps the event from counting against the bounce rate. Add a
[custom event goal](custom-event-goals.md) to see the event in the dashboard.

## Options

Pass options to `qusto.init()`:

| Option | Effect |
|---|---|
| `autoCapturePageviews: false` | Send page views yourself with `qusto('pageview')` |
| `captureOnLocalhost: true` | Also record visits from `localhost`, which are ignored by default |
| `customProperties` | Object, or function of the event name, added to every event |
| `transformRequest` | Function that changes an event before it is sent; return nothing to drop it |
| `logging: false` | Silence the console message for ignored events |

Automated browsers (WebDriver and similar) are ignored, so a headless test visit is not counted.

## NPM

To bundle the tracker with your application, see the
[NPM package notes](../../tracker/npm_package/README.md). Always set `endpoint`.
