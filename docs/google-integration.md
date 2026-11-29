# Google integration

Site settings can connect to Google Search Console (search terms) and import
history from Google Analytics. A self-hosted instance needs its own Google OAuth
client for this. The values in `config/.env.*` are development placeholders and do
not work with Google.

1. In the [Google Cloud console](https://console.cloud.google.com/), create or pick
   a project.
2. Enable the **Google Search Console API**. For imports, also enable the
   **Google Analytics Data API** and the **Google Analytics Admin API**.
3. Configure the OAuth consent screen. The application asks for `email` and
   `https://www.googleapis.com/auth/webmasters.readonly` (Search Console), or
   `https://www.googleapis.com/auth/analytics.readonly` (imports).
4. Create an OAuth client of type **Web application**. Set the authorised redirect
   URI to `<BASE_URL>/auth/google/callback`, where `<BASE_URL>` is the address your
   instance is served from.
5. Pass the client's values to the running application as the environment
   variables `GOOGLE_CLIENT_ID` and `GOOGLE_CLIENT_SECRET`, then restart it. With
   Docker, check that both variables reach the application container.
6. Open **Site settings → Integrations** and connect an account that has access to
   the site's Search Console property.
