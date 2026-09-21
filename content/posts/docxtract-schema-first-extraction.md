---
title: "Docxtract: schema-first extraction from documents with LLMs"
date: 2026-09-21
draft: true
description: "Why Docxtract makes you define the schema first, and how it handles documents larger than a context window."
tags: ["docxtract", "llm", "django", "celery"]
---

Asking an LLM "what are the fields in this document?" gives you different
answers every time. [Docxtract](/projects/docxtract/) inverts that: you define
the output shape first, and the model fills it in.

## The schema is the product

A schema is built in a visual editor. Each field has a name, a type and a
description, and the description is what guides the model. Objects and arrays
nest, and all JSON Schema types are supported. The result is JSON that downstream
code can rely on, instead of prose it has to parse.

If you do not know the schema yet, upload a document and use **Suggest Schema**:
the model proposes one, and you edit it.

## Larger than the context window

Documents over 50K characters are split into overlapping chunks and processed
iteratively, so extraction does not fail on long inputs. The overlap exists so a
value that straddles a chunk boundary is still seen whole in at least one chunk.

## Jobs, not requests

Extraction can be slow and providers fail, so nothing runs inside a web request.
Each extraction is a Celery job with automatic retries and exponential backoff,
and the UI tracks status in real time. Batch mode runs many documents against
one schema.

## Provider per schema

Pydantic AI sits between the app and the model, so the provider is a property of
the schema: OpenAI, Anthropic or Google, and an OpenAI-compatible base URL if you
host your own model.

## Shape

Django with Inertia.js on the server, React and shadcn/ui on the client. Inertia
gives a SPA feel without building a separate API. Postgres is both database and
job broker's home, and everything runs from one `docker compose up`.

The code is at [github.com/mohammadmaso/Docxtract](https://github.com/mohammadmaso/Docxtract).
