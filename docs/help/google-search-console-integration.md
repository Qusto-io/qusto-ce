# Google Search Console

Shows the search terms that brought visitors.

1. Set up a [Google OAuth client](../google-integration.md) for your instance.
2. Add and verify your site in Google Search Console.
3. In **Site settings → Integrations**, connect your Google account and pick the property.

Google's data arrives with a delay of a few days.

## I don't see Google search query data in my dashboard

Check that the right property is selected, that the date range is not only the last few days,
and that Search Console itself shows data for that range. Google hides rare queries.

## I get the invalid grant error

Google no longer accepts the saved authorisation, for example because access was revoked, the
password changed, or the OAuth app is still in testing mode. Disconnect and connect again.
