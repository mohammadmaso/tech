---
title: "Encrypting every PII record at rest at telecom scale"
date: 2026-09-21
draft: true
description: "Design notes on field-level encryption for PII in a system covering 200B+ records a day."
tags: ["security", "encryption", "pii", "telecom"]
---

<!-- DRAFT: general envelope-encryption reasoning; replace with the real design (scheme, KMS, rotation, throughput) from the design documents. -->

I worked on encrypting all PII records at rest in TPS, covering more than 200
billion records a day, which is over two million a second on average. At that rate the
cryptography is the easy part. The hard part
is not adding a network round trip to every record.

## Envelope encryption

Data is encrypted with data keys, and data keys are encrypted by a master key held
in a key management service. Records are encrypted locally, and the KMS is only
called when a data key is created or unwrapped.

## What that rate forces

- **Cache unwrapped data keys** in memory with a short lifetime, so the KMS is off
  the hot path.
- **Hardware-accelerated authenticated encryption** such as AES-GCM, so
  throughput is bounded by memory, not by CPU.
- **Rotation without rewriting everything.** Store a key version with each record,
  and re-wrap data keys rather than re-encrypting data.
- **Searchability.** Encrypted fields cannot be queried directly, so lookups need
  a separate keyed hash or tokenised index.

I will add the actual design decisions and measured throughput.
