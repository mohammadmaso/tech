# Mohammad Masoudi’s technical portfolio

Edit the CVs as native RenderCV YAML in `data/resumes/`. The full edition feeds both the online CV and its PDF. The shorter editions have their own editorial selection, so update shared facts in all applicable editions. Homepage project summaries live in `data/profile.json`.

| Edition | Editable source | Published PDF |
| --- | --- | --- |
| Full technical CV | [full.yaml](data/resumes/full.yaml) | [cv-full.pdf](static/cv-full.pdf) |
| Two-page CV | [two.yaml](data/resumes/two.yaml) | [cv-two-page.pdf](static/cv-two-page.pdf) |
| One-page CV | [one.yaml](data/resumes/one.yaml) | [cv.pdf](static/cv.pdf) |

The PDF editions share the two-column RenderCV theme in `data/resumes/twocolumn/`. Each edition can start a section or named project in a new column using `design.column_starts`.

Install the pinned renderer with `uv tool install 'rendercv[full]==2.6.0'`. Run `just cv` for all editions, or `rendercv render data/resumes/full.yaml` for the full edition. Commit the regenerated PDFs alongside their YAML.

Use Hugo 0.166.0 with `just build` or `just serve`. GitHub Pages deploys pushes to main.
