---
title: "An asynchronous execution engine for loading files and running analytics"
date: 2026-09-21
draft: true
description: "A microservice-based engine that loads files, deduplicates them, checks completeness, and runs analytical batches in order."
tags: ["architecture", "microservices", "data-engineering", "scheduling"]
---

<!-- DRAFT: the responsibilities are from my brief; add the concrete design (queue, storage, state machine, failure handling) before publishing. -->

At Mohaymen I designed and built an execution engine: an asynchronous,
microservice-based system that does three jobs. It loads files, deduplicating them
and checking that each load is complete. It schedules analytical batch processes.
And it runs queries in a defined order.

## Why one engine for all three

These jobs depend on each other. A batch must not start until the files it needs
have arrived complete, and a query must not run until the batch it reads from has
finished. Treating them as separate tools means each team re-implements "is my
input ready?". Putting them in one engine makes readiness a first-class concept.

## Design principles

- **Asynchronous by default.** A file load or a query can take minutes, so callers
  submit work and observe its state instead of waiting on a connection.
- **Small services, one responsibility each.** Loading, deduplication, completeness
  checking, scheduling and query running can scale and fail independently.
- **Dependency order, not clock order.** A schedule says what must have finished,
  not only what time it is.
- **Idempotent steps.** A retry after a crash must not load a file twice, which is
  exactly what deduplication guarantees at the file level.

I will add the concrete architecture, the state model and how failures are handled.
