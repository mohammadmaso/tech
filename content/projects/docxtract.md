---
title: "Docxtract"
date: 2026-02-09
blurb: "self-hosted LLM extraction of structured data from documents"
repo: "https://github.com/mohammadmaso/Docxtract"
tags: ["python", "django", "llm", "celery"]
---

Docxtract turns unstructured documents into clean JSON. You define an extraction schema in a visual builder (nested objects and arrays included), upload documents, and an LLM pulls out exactly those fields.

Large documents over 50K characters are split into overlapping chunks and processed iteratively, so context windows are not a limit. Jobs run through Celery with retries and exponential backoff. Django and Pydantic AI on the back end, React with Inertia.js on the front, and OpenAI, Anthropic or Google models per schema.
