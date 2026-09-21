---
title: "Kherad"
date: 2026-07-17
blurb: "git-backed wiki for non-technical teams, with merge-request review"
repo: "https://github.com/mohammadmaso/kherad"
tags: ["typescript", "nextjs", "fastify", "llm"]
---

Kherad is a self-hosted knowledge base for teams that do not use git. Authors get a Notion-style block editor; underneath, every save is a real git commit, every publish goes through a merge-request review, and AI agents write the first draft. It has right-to-left support as a first-class feature, a live link graph, and an "ask the knowledge base" box on the reader.

The stack is a Turborepo monorepo: Next.js 16 for the web app, Fastify for the API, TypeScript in strict mode, deployed as a single Docker Compose instance. It is an internal tool that I open-sourced, so it is single-tenant by design.
