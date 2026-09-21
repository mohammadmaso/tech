---
title: "OCR and form detection when you cannot use real data"
date: 2026-09-21
draft: true
description: "Building document AI for MCI's document management system entirely on synthetic data."
tags: ["ocr", "synthetic-data", "document-ai"]
---

<!-- DRAFT: the constraint and approach are from my brief; add form types, generation method, models and measured accuracy. -->

For MCI's document management system (DMS) I built OCR and automatic form
detection trained on fully synthetic data. The reason is the usual one for
telecom documents: they contain personal information, so real scans are not
something you can hand to a training pipeline.

## Synthetic data is a generator, not a dataset

The useful mental model is a program that renders a form with random field values,
then degrades it the way real scans are degraded: skew, blur, noise, compression,
stamps and handwriting-like overlays. Because you render it, you know every
field's true position and text, so labels are perfect and free.

## The risk is the gap

Models trained on clean renders fail on real scans. Most of the work is closing
that gap by widening the degradation, and by evaluating on the most realistic
held-out material you are allowed to use, not on more synthetic data.

I will add the form types, the generator design and the accuracy figures.
