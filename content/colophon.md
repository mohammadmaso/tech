---
title: colophon
date: 2026-09-20
description: How this site is built.
---

This site is deliberately small.

**Generator.** [Hugo](https://gohugo.io), no theme and no submodules — around
seven layout files and one stylesheet, all in
[the repo](https://github.com/mohammadmaso/tech). There is no `node_modules`
directory anywhere in it.

**Type.** Whatever monospace font your system already has: `ui-monospace`, then
SF Mono, Menlo, JetBrains Mono, Consolas. No webfonts are downloaded, so there is
nothing to wait for and nothing to lay out twice.

**Colour.** Near-black on near-white, inverted by `prefers-color-scheme`. One
accent — amber — for links and inline code, and nothing else. There is no theme
toggle because the operating system already has one.

**The CV.** [`data/cv.yaml`](https://github.com/mohammadmaso/tech/blob/main/data/cv.yaml)
is the only place my CV exists. [RenderCV](https://docs.rendercv.com) compiles it
through Typst into [the PDF](/cv.pdf), and `layouts/cv.html` renders the same file
into [the web version](/cv/). Editing one line updates both; they cannot drift.

**JavaScript.** One file, about forty lines, loaded only on [/search/](/search/).
Maths is rendered to MathML at build time, so equations ship as markup rather than
as a library. Mermaid is the single exception: diagrams need a client-side
renderer, so pages that contain one — and only those pages — load it from a CDN.

**Hosting.** GitHub Pages, built by GitHub Actions on every push to `main`. The
workflow renders the CV PDF first, then builds the site, so the PDF on the site is
never older than the YAML that produced it.

**Writing.** Markdown in `content/`, which doubles as an Obsidian vault.

My longer-form and more personal notes live separately, in a digital garden at
[mohammadmaso.ir](https://mohammadmaso.ir).
