---
title: "Install NancyTerm"
description: "Install NancyTerm using Hugo Modules or Git submodules."
---

Requires **Hugo 0.165.0+**. Choose one installation method.

## Hugo Modules

With Go 1.22+ installed:

```bash
hugo new site my-site
cd my-site
hugo mod init example.org/my-site
```

Add to `hugo.toml`:

```toml
[module]
  [[module.imports]]
    path = "github.com/Yamastio/hugo-theme-nancyterm"
```

Fetch the first release:

```bash
hugo mod get github.com/Yamastio/hugo-theme-nancyterm@v0.1.0
hugo server
```

## Git submodule

```bash
hugo new site my-site
cd my-site
git init
git submodule add https://github.com/Yamastio/hugo-theme-nancyterm.git themes/nancyterm
```

Set `theme = "nancyterm"` in your site's `hugo.toml`.

## Configure your site

For either method, add these settings:

```toml
[markup.highlight]
  noClasses = false

[outputs]
  home = ["HTML", "RSS", "JSON"]
```

Create your posts in `content/posts/`, projects in `content/projects/`, and profile
pages at `content/about.md` and `content/contact.md`.

[Read the full installation guide →](https://github.com/Yamastio/hugo-theme-nancyterm/blob/main/docs/getting-started.md)

NancyTerm is distributed under the **MIT License**.
