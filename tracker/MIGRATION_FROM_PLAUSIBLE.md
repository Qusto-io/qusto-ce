# Moving from Plausible's tracker to Qusto Community Edition

## Script snippet

The script served by a Qusto instance is started through `window.qusto`:

| Plausible                       | Qusto                       |
| ------------------------------- | --------------------------- |
| `plausible.init()`              | `qusto.init()`              |
| `plausible('Signup')`           | `qusto('Signup')`           |
| `localStorage.plausible_ignore` | `localStorage.qusto_ignore` |

Copy the snippet from your instance's installation page. Tagged elements may use either
`plausible-event-name=Signup` or `qusto-event-name=Signup`.

## NPM package

Qusto does not publish its own package. Keep using `@plausible-analytics/tracker` and set
`endpoint` to your instance, `https://<your instance>/api/event`. The published package
defaults to plausible.io and keeps its own `plausible` names.

## Documentation and support

Help pages are in [docs/help](../docs/help/README.md). Report problems in the repository's
[issues](https://github.com/Qusto-io/qusto-ce/issues).

## Attribution

The Qusto tracker is derived from the Plausible Analytics tracker, under the MIT licence. See
[npm_package/LICENSE.md](npm_package/LICENSE.md).
