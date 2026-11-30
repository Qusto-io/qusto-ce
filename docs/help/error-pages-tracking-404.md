# 404 error pages

Add a goal for the event `404`, then send it from your "not found" page, after the snippet:

```html
<script>qusto('404', { props: { path: document.location.pathname } })</script>
```

Enable the `path` [custom property](custom-props/introduction.md) to see which addresses fail.
