---
title: "Hugo data files do not keep YAML key order"
date: 2026-09-20
tags: ["hugo", "go"]
---

Ranging over a map parsed from a data file gives you the keys **sorted
alphabetically**, not in the order they appear in the YAML. Go maps have no order,
and Go templates sort map keys to at least make the output deterministic.

That is fine until the map *is* the document structure. My CV sections came out as
education, experience, projects, skills, summary — alphabetical, and wrong.

There is no `ordered map` option. The fix is to state the order somewhere Go can
keep it, i.e. a list:

```toml
[params]
  cvSectionOrder = ['summary', 'experience', 'education', 'projects', 'skills']
```

and then range the list, not the map — appending anything the list forgot so a new
section still renders instead of silently vanishing:

```go-html-template
{{- $ordered := slice -}}
{{- range site.Params.cvSectionOrder -}}
  {{- if (index $sections .) }}{{ $ordered = $ordered | append . }}{{ end -}}
{{- end -}}
{{- range $k, $v := $sections -}}
  {{- if not (in $ordered $k) }}{{ $ordered = $ordered | append $k }}{{ end -}}
{{- end -}}
```

The same trap applies to any YAML map you use for navigation, ordered steps, or
anything else where the file's visual order is meaningful.
