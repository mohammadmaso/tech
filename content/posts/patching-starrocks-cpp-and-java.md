---
title: "Patching StarRocks in C++ and Java"
date: 2026-09-21
draft: true
description: "Lessons from researching StarRocks in depth and fixing bugs in both its backend and frontend."
tags: ["starrocks", "cpp", "java", "olap"]
---

<!-- DRAFT: architecture facts are public; add the specific bugs, root causes and upstream PR links before publishing. -->

While building fraud and revenue-assurance analytics at Mohaymen, I spent a long
time researching [StarRocks](https://www.starrocks.io) and eventually patched it
myself. My fork is at [github.com/mohammadmaso/starrocks](https://github.com/mohammadmaso/starrocks).

## Why you end up reading both halves

StarRocks is split in two. The **frontend (FE)** is Java: it parses and plans
queries and keeps cluster metadata. The **backend (BE)** is C++: it stores tablets
and runs the vectorised execution. A bug's symptom usually appears in one half
while its cause sits in the other, so debugging means being comfortable in both.

## What a fix looks like in each

- **Java side.** Tablet health checking and exception handling in the FE, where
  the work is careful control flow and not breaking cluster-wide behaviour.
- **C++ side.** Memory, lifetimes and execution details, where the tools are the
  debugger, core dumps and reading the query profile.

I will add each bug: the symptom, how I traced it, the fix, and whether it went
upstream.
