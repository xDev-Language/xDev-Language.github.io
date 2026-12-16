# xDev Documentation

This repository contains the [xDev language documentation website](https://xdev-language.github.io/).

The site reads documentation blocks and examples from `content/`. It also lists the programs in `examples/` and `tests/`.

Use Node.js 22 or later. Start the local preview from the repository root.

```sh
node assets/build-doc.cjs 3912
```

Open [the local preview](http://127.0.0.1:3912/). Refresh the page to see changes. To export the static site, run the following command.

```sh
node assets/build-doc.cjs --out .site
```

`--out` defaults to `.site/`. Use an empty directory for a fresh export. The generator needs no packages.

Keep published reference addresses in the `redirects` map when moving or removing an entry. Use its new address as the target, or `null` to send readers to the category list.
