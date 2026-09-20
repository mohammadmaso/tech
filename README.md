# tech.mohammadmaso.ir

My CV and technical writing. Hugo, no theme, no `node_modules`, one stylesheet.

Personal notes live separately, in a digital garden at [mohammadmaso.ir](https://mohammadmaso.ir).

---

## The one thing worth knowing

`data/cv.yaml` is the **only** place my CV exists.

```
                    ┌─ RenderCV → Typst ──→ static/cv.pdf ──→ /cv.pdf
data/cv.yaml ───────┤
                    └─ Hugo → layouts/cv.html ────────────→ /cv/
```

Edit that file and both outputs change. `layouts/cv.html` infers each entry's
type from the keys it has (`company` → experience, `institution` → education,
`label` → a one-line skill row, and so on), so adding a new section to the YAML
needs no template change. Section order comes from `params.cvSectionOrder` in
`hugo.toml`, because Go maps do not preserve YAML key order.

> **Gotcha:** RenderCV resolves the paths in `settings.render_command` relative to
> the directory containing the YAML file, not the working directory. Hence
> `pdf_path: ../static/cv.pdf`.

## Setup

```sh
# Hugo — must be the *extended* build, and should match the version in
# .github/workflows/deploy.yml
curl -sfL -O https://github.com/gohugoio/hugo/releases/download/v0.166.0/hugo_extended_0.166.0_linux-amd64.tar.gz
mkdir -p ~/.local/hugo && tar -C ~/.local/hugo -xf hugo_extended_0.166.0_linux-amd64.tar.gz
ln -sf ~/.local/hugo/hugo ~/.local/bin/hugo

# RenderCV
uv tool install 'rendercv[full]'

# just (optional, but every command below assumes it)
# https://github.com/casey/just/releases
```

## Daily use

```sh
just serve                  # http://localhost:1313, drafts included
just new-post "some title"  # content/posts/some-title.md
just new-til  "some title"  # content/til/some-title.md
just cv                     # re-render static/cv.pdf
just check                  # build exactly as CI does; warnings are errors
```

`content/` is also an Obsidian vault — open that folder directly. It is configured
for standard Markdown links rather than wikilinks, so what Obsidian writes is what
Hugo reads.

## Layout

```
data/cv.yaml          the CV, and the only copy of it
content/              posts, til, projects, and the standalone pages
layouts/              7 templates; _partials/cv/ renders the CV entries
assets/css/main.css   the entire design system (~300 lines)
assets/css/chroma.css generated — regenerate with `just chroma`
assets/js/search.js   the site's only first-party JavaScript
.github/workflows/    deploy (push to main) and check (pull requests)
```

## Deployment

Pushing to `main` runs `.github/workflows/deploy.yml`: it renders the CV PDF,
builds the site, and publishes to GitHub Pages. The PDF on the site is therefore
never older than the YAML that produced it.

**One-time repo setup**

Already done for this repo: Pages source is **GitHub Actions** and the custom
domain is set to `tech.mohammadmaso.ir`. **Enforce HTTPS** can be ticked once the
DNS record below exists and the certificate has been issued.

**DNS** — a single record at whichever registrar or DNS provider hosts
`mohammadmaso.ir`:

| Type    | Name   | Value                     |
| ------- | ------ | ------------------------- |
| `CNAME` | `tech` | `mohammadmaso.github.io.` |

- The domain is already registered against the repo (Settings → Pages → Custom
  domain). Note that with an **Actions-based** deploy a `CNAME` file in the
  artifact is ignored — the repo setting is the only source of truth, which is why
  this repo does not carry one. GitHub writes the `CNAME` into the published site
  itself.
- **On Cloudflare:** set the record to **DNS only (grey cloud)** until GitHub has
  finished issuing the Let's Encrypt certificate. Proxying it first makes
  certificate provisioning fail, and the failure is not obvious.
- Verify with `dig +short tech.mohammadmaso.ir` — it should return
  `mohammadmaso.github.io`. Until that record exists the site is unreachable even
  though the deploy is green.
- Once the certificate is issued, turn on **Enforce HTTPS**.

## Optional extras, currently off

Both emit nothing at all until configured, so the site ships with zero
third-party requests.

- **Analytics** — create a site at [goatcounter.com](https://www.goatcounter.com),
  then set `params.goatcounter` in `hugo.toml` to your site code. No cookies, so
  no consent banner. Only loads in production builds.
- **Comments** — enable Discussions on this repo, install the
  [giscus](https://giscus.app) app, then fill `params.giscus.repoId` and
  `categoryId`. Comments appear on posts and TILs only.

## Notes on the build

- **Maths** renders to MathML at build time via Hugo's embedded KaTeX
  (`layouts/_markup/render-passthrough.html`). No stylesheet, no script.
- **Mermaid** cannot be rendered ahead of time. A render hook flags the page and
  the library is loaded from a CDN *only* on pages that contain a diagram.
- **Dark mode** is `prefers-color-scheme` only — no toggle, no JS, no flash.
- `enableGitInfo` is on, so pages carry a real last-modified date from git. CI
  checks out with `fetch-depth: 0` for that reason.

## Licence

Code (layouts, CSS, config): MIT. Prose in `content/` and `data/cv.yaml`:
CC BY 4.0.
