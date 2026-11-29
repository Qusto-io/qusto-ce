# Adding Qusto to your site

Any site that lets you add code to `<head>` can use the [tracking script](tracking-script.md).

| Platform | Where the snippet goes |
|---|---|
| Plain HTML | In the `<head>` of every page |
| WordPress | The theme's header file, or a plugin that inserts header code |
| Google Tag Manager | A **Custom HTML** tag triggered on all pages |
| Hosted site builders | The "custom code" or "head code" setting |
| JavaScript applications | The snippet in the HTML shell, or the [NPM package](../../tracker/npm_package/README.md) |

Plugins and templates published by Plausible Analytics are configured for Plausible's service.
Use the snippet from your own instance instead.

Single-page applications are covered: navigation through the History API is counted. For
`#`-based routes, see [hash-based routing](hash-based-routing.md).
