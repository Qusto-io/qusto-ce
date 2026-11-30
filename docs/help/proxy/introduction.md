# Serving the script through your own domain

Some content blockers block analytics requests to other hosts. You can forward two paths from
your own domain to your instance:

| Your path | Forward to |
|---|---|
| A script path of your choice | `https://YOUR-INSTANCE/js/SCRIPT-ID.js` |
| An event path of your choice | `https://YOUR-INSTANCE/api/event` |

Then load the script from your path and point it at your event path:

```js
qusto.init({ endpoint: '/stats/event' })
```

The proxy must pass the visitor's IP address in `X-Forwarded-For` and keep the `User-Agent`
header. Without them, visitors are counted wrongly and locations are lost. Check that your
use of a proxy fits the consent rules that apply to your visitors.
