---
title: "Hello, and how this site is wired"
date: 2026-09-20
draft: false
description: "Why this site has no theme, no webfonts and one YAML file that is the CV."
tags: ["meta", "hugo"]
math: true
---

I have wanted a single place for the technical half of my life for a while: a CV
that is always current, and somewhere to write down the things I only half
understand until I have written them down. This is that place.

The constraint I set was that the repository itself should be readable. Not
minimal as an aesthetic pose — minimal in the sense that if I open it in two
years, nothing in it will have rotted and I will still know where everything is.

## One file is the CV

The part I am happiest with is that my CV exists exactly once, in
`data/cv.yaml`:

```yaml
cv:
  name: Mohammad Masoudi
  sections:
    experience:
      - company: Mohaymen ICT Group
        position: Data Engineer
        start_date: 2023-06
        end_date: present
```

[RenderCV](https://docs.rendercv.com) compiles that through Typst into
[`/cv.pdf`](/cv.pdf). Hugo reads the *same file* through `site.Data.cv` and
renders [`/cv/`](/cv/) from it. The template does not know what a "section" is;
it looks at which keys an entry has and picks a shape:

```go-html-template
{{- if .company -}}      {{/* experience */}}
{{- else if .institution -}}  {{/* education */}}
{{- else if .label -}}   {{/* skills, one line each */}}
{{- end -}}
```

So adding a *publications* section to the YAML needs no template change, and the
web CV and the PDF cannot drift apart, because there is nothing to keep in sync.

The one thing that caught me out: RenderCV resolves the output paths in
`settings.render_command` relative to **the YAML file's own directory**, not the
working directory. `pdf_path: static/cv.pdf` quietly produced `data/static/cv.pdf`.
It wants `../static/cv.pdf`.

## Almost no JavaScript

There is one script on this site, about forty lines, and it only loads on
[/search/](/search/). Everything else is markup.

That includes maths. Hugo has KaTeX compiled into the binary, so `transform.ToMath`
renders at build time and ships MathML — the inequality below cost zero bytes of
JavaScript and zero bytes of CSS:

$$ \text{throughput} \le \frac{1}{\max_i\, s_i} $$

Diagrams are the honest exception. Mermaid genuinely cannot be rendered ahead of
time, so a render hook sets a flag on the page and the library is loaded *only* on
pages that actually contain a diagram:

```mermaid
flowchart LR
  A[data/cv.yaml] --> B[RenderCV → Typst]
  A --> C[Hugo → layouts/cv.html]
  B --> D[/cv.pdf/]
  C --> E[/cv//]
```

## No theme, no fonts

There is no theme and no git submodule — seven layout files and one stylesheet.
There are no webfonts either: the site asks for `ui-monospace` and then whatever
your machine already has. It looks very slightly different on every OS, which I
have decided to enjoy rather than fix.

Colours come from two custom-property blocks, one of them behind
`prefers-color-scheme: dark`. There is no theme toggle, because your operating
system already has one and it knows your preference better than a button on my
website does.

---

What goes here from now on: things I hit at work that took more than an afternoon
to understand. Shorter things go in [/til/](/til/). More personal notes stay in my
[garden](https://mohammadmaso.ir), which is a different kind of place.
