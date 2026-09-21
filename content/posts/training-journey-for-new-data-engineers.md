---
title: "A training journey for new data engineers"
date: 2026-09-21
draft: true
description: "How I structured onboarding for new hires, built on the Data Engineering Playbook."
tags: ["onboarding", "data-engineering", "teaching"]
---

<!-- DRAFT: add the real stages, assessments, cohort sizes and results. -->

Hiring a data engineer is the cheap part. Turning a new hire into someone who can
own a production pipeline is the expensive part, so at Mohaymen I built a training
journey framework for newcomers.

It grew out of the [Data Engineering Playbook](/projects/dataengineering-playbook/),
an open roadmap of the skills a data engineer needs, also published on
[roadmap.sh](https://roadmap.sh/r/data-engineer-smdnk). The playbook says what to
learn. The journey says in what order, with what exercises, and how you know it
worked.

## Principles

- **Sequence by dependency.** SQL and data modelling before streaming; local
  pipelines before distributed ones.
- **Every stage ends in something built,** not something read.
- **Real systems last.** The final stage is a supervised change to production-like
  code, which is where new hires learn how the team actually works.

I will add the stages, the assessments and how many people have been through it.
