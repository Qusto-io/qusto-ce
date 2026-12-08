# Deleting a site

**Site settings → Danger zone → Delete site** removes the site and its settings at once and stops
collecting visits for it. A daily job (03:00 UTC) then erases its stored statistics, so they are
gone within a day. It cannot be undone. Remove the snippet from your pages afterwards.

Backups of your databases made earlier keep the data until you remove them. The job does not run if
scheduled jobs are switched off (`DISABLE_CRON`).
