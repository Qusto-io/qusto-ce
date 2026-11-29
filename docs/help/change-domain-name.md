# Changing a site's domain

Use **Site settings → General → Change domain**. Your past statistics are kept.

## Domain change checklist

1. Change the domain in the app.
2. Update your site's snippet: copy it again from the installation page.
3. If you use the [NPM package](../../tracker/npm_package/README.md), change `domain`.
4. Update API calls that name the old domain.

Events for the old domain are accepted only for a transition period of 72 hours.
