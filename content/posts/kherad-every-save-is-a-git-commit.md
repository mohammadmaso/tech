---
title: "Kherad: every save is a git commit, and authors never see git"
date: 2026-09-21
draft: true
description: "Designing a Notion-like wiki for non-technical teams on top of a bare git repository, with merge-request review."
tags: ["kherad", "git", "typescript", "wiki"]
---

Git already solves the hard parts of a knowledge base: history, review, rollback,
and merging two people's edits. The catch is that almost nobody who writes
documentation for a company wants to use git. [Kherad](/projects/kherad/) is my
attempt to keep everything git gives you while hiding all of it from the author.

## One branch per user, and Save is the only commit

Every user edits on their own long-lived branch, `user/<id>`. Autosave does not
touch git at all: it writes to a draft row in Postgres, purely for crash
recovery. Only an explicit **Save** produces a commit.

That split matters. If autosave made commits, history would be thousands of
"typed one more character" entries. Keeping it in the database means the git log
contains only things a person decided to keep.

Because each person has their own branch, the usual collision case, two people
editing the same page at once, mostly cannot happen. So Kherad shows a soft
"someone else is editing" banner rather than a hard lock.

## Review is a merge request

Publishing means submitting a merge request. Reviewers get line-based markdown
diffs, inline comments and approve or reject buttons. For the rare real
conflict there is a conflict-marker editor, so a reviewer can resolve it without
leaving the browser.

## One process touches git

The rule I enforced early: page content (markdown and binaries) lives only in a
single bare repository on disk, and only `apps/api` reads or writes it, through
one module in `packages/core`. Everything else (users, sessions, permissions,
bundle metadata) lives in Postgres via Drizzle.

```text
apps/api      Fastify: auth and every write. The only process that touches git.
apps/web      Next.js: SSR wiki rendering, the editor, the admin UI.
apps/ingest   FastAPI + Docling: PDF/Office/OCR/voice to markdown.
packages/core git engine (isomorphic-git), auth, and one checkPermission().
```

Having a single `checkPermission()` shared by the API and the web app means
there is exactly one place where "can this person see this path" is decided.

## Markdown stays the source of truth

The editor is block-based (Lexical), but it round-trips to markdown: headings,
nested lists, GFM tables, code blocks and Mermaid diagrams with a live preview.
Since the stored format is plain markdown, diffs are readable and the content
outlives the application.

## AI writes the first draft

The AI features follow the same review-first philosophy. A specialist agent
interviews the author, researches the existing wiki and produces a markdown draft
to import. Documents and voice recordings can be ingested into editable
markdown. Whatever the AI produces still goes through a merge request, and the
"ask the knowledge base" chat answers only from reviewed content, with cited
sources.

Right-to-left languages are first-class, which for a Persian-speaking team was
not optional.

Kherad is single-tenant by design: an internal tool that I open-sourced, not a
SaaS. The source is at [github.com/mohammadmaso/kherad](https://github.com/mohammadmaso/kherad).
