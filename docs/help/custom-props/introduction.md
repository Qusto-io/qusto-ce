# Custom properties

Properties add detail to events and page views.

```js
qusto('Signup', { props: { plan: 'team' } })
qusto.init({ customProperties: { author: 'jane' } })
```

Allow the property names in **Site settings → Custom properties** to filter and break down by
them.

Limits: 30 properties per event, 300 allowed property names per site, names up to 300 bytes,
values up to 2000 bytes. Do not send personal data in properties.
