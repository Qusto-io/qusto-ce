# Moving from the older snippet

Older installs use a single tag with a `data-domain` attribute. It keeps working. The current
snippet is one per site, and its options are set in **Site settings → General → Tracking**.

1. Open **Site settings → General** and use the link to the installation instructions.
2. Replace the old tag with the new two-part [snippet](tracking-script.md).
3. Turn on the options you previously chose through the script file name, such as outbound
   links or file downloads.
4. If you called `plausible('Event')` anywhere, change it to `qusto('Event')`.

## GTM

If the old tag was added through Google Tag Manager, replace it with a **Custom HTML** tag that
contains the new snippet, triggered on all pages. Remove the old tag so visits are not counted
twice.
