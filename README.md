# Mohammad Masoudi’s technical portfolio

The Hugo site and both CV editions use `data/profile.json`, edited from the master résumé. The one-page edition selects three engineering projects. The two-page edition expands project coverage and includes management experience.

Run `just cv` with RenderCV 2.6 installed after editing the profile. Commit both generated PDFs in `static/`. Run `just build` with Hugo 0.166.0 to build the site or `just serve` to preview it. GitHub Pages deploys pushes to main.
