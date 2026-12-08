# term.nancynesia.com

Live demo site for [NancyTerm](https://github.com/Yamastio/hugo-theme-nancyterm),
by [Yamastio](https://nancynesia.com/).

## Local preview

Requires Hugo 0.165.0 or newer.

```bash
git submodule update --init --recursive
hugo server
```

## Cloudflare Pages

Create a separate Pages project connected to **this site's repository**:

| Setting | Value |
| --- | --- |
| Project name | `nancyterm-demo` |
| Production branch | `main` |
| Root directory | Repository root (leave blank) |
| Framework preset | Hugo |
| Build command | `bash scripts/build.sh` |
| Output directory | `public` |
| Environment variable | `HUGO_VERSION=0.165.0` |

Set the Hugo version for production and preview environments. The build initializes
the public theme submodule at its committed revision. Production uses
`https://term.nancynesia.com/`; branch previews use Cloudflare's deployment URL.

After a successful deployment, open **Custom domains**, add `term.nancynesia.com`,
and follow Cloudflare's DNS setup. Wait for the custom domain and HTTPS to become
active. Verify homepage, direct article URLs, search, and reading mode.

Pushes to this site's `main` trigger deployment. Changes in the separate theme
repository do not deploy automatically: update its pinned submodule and push:

```bash
git submodule update --remote themes/nancyterm
git add themes/nancyterm
git commit -m "chore: update NancyTerm theme"
git push
```

## Content

- `hugo.toml`: production URL, menu, and demo identity.
- `content/`: demo articles, installation, and profile pages.
- `themes/nancyterm/`: theme submodule; apply site customizations outside it.
- `scripts/build.sh`: Cloudflare/local production build.

Generated `public/` and Hugo lock files are excluded from Git.
