---
title: "EchoWiki: compiling raw notes and voice into a wiki"
date: 2026-09-21
draft: true
description: "An Obsidian plugin that treats notes like source code and an LLM like the compiler."
tags: ["echowiki", "obsidian", "llm", "typescript"]
---

Most note-taking fails at the same point: capture is easy, organisation never
happens. [EchoWiki](/projects/echowiki/) borrows an idea from build systems.
`raw/` is the source, `wiki/` is the compiled output, and an agent is the
compiler.

## The vault layout is the interface

```text
<vault>/
├── raw/    incoming notes and voice transcripts
└── wiki/   summaries, concepts, entities, index, log
```

You drop a `.md` or `.txt` file into `raw/`, or record a voice note from the
ribbon. Compilation writes a summary to `wiki/summaries/`, updates
`wiki/concepts/` and `wiki/entities/`, and refreshes `wiki/index.md` and
`wiki/log.md`. You then browse it with `[[wikilinks]]` and Obsidian's graph view.

## Local-first, no server

The plugin bundles the compiler and the Vercel AI SDK in-process, so there is no
separate service to run. Any OpenAI-compatible endpoint works for text and for
speech-to-text, and the API keys live only in the plugin's local `data.json`.

## Control over what the model touches

Watch mode recompiles when files under `raw/` change. If you would rather not,
"require approval" queues new raw files until you review them. The output
language is a setting (`en`, `fa`, and so on), and a starter `AGENTS.md` in
`wiki/` holds the compiler's instructions, so its behaviour is a file you can
edit.

Source: [github.com/mohammadmaso/echowiki](https://github.com/mohammadmaso/echowiki).
