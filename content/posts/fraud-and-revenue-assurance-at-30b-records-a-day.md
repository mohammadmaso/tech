---
title: "Fraud and revenue assurance at 30 billion records a day"
date: 2026-09-21
draft: true
description: "What changes about data engineering when one telecom operator sends you 30B records daily."
tags: ["data-engineering", "telecom", "fraud"]
---

<!-- DRAFT: general reasoning plus the facts I gave; replace with stack, latencies and real incidents before publishing. -->

My first job at Mohaymen was data engineering for fraud management and revenue
assurance on MCI's data, roughly 30 billion records a day. That is about 350,000
records a second on average, and peaks are well above the average.

## What the two problems need

Fraud management wants to see suspicious behaviour quickly, while it can still be
stopped. Revenue assurance wants to prove that what the network delivered matches
what was billed, which needs completeness more than speed. One dataset, two
opposite demands.

## Principles that matter at this size

- **Count everything at every hop.** At 30B a day, a 0.1% silent loss is 30
  million records. Reconciling counts between stages is what makes revenue
  assurance possible in the first place.
- **Partition by time, and make every stage idempotent.** Reruns and late data are
  routine, so a stage that cannot be replayed safely is a liability.
- **Choose the analytical store for the query shape.** Fraud rules are wide scans
  and aggregations over recent data, which is one reason I ended up researching
  [StarRocks](/posts/patching-starrocks-cpp-and-java/) so deeply.

I will add the concrete stack, the failures and the fixes here.
