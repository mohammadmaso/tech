// Import the rendercv function and all the refactored components
#import "@preview/rendercv:0.1.0": *

// Apply the rendercv template with custom configuration
#show: rendercv.with(
  name: "Mohammad Masoudi",
  footer: context { [#emph[Mohammad Masoudi -- #str(here().page())\/#str(counter(page).final().first())]] },
  top-note: [ #emph[Last updated in Sept 2026] ],
  locale-catalog-language: "en",
  page-size: "us-letter",
  page-top-margin: 0.7in,
  page-bottom-margin: 0.7in,
  page-left-margin: 0.7in,
  page-right-margin: 0.7in,
  page-show-footer: true,
  page-show-top-note: true,
  colors-body: rgb(0, 0, 0),
  colors-name: rgb(0, 79, 144),
  colors-headline: rgb(0, 79, 144),
  colors-connections: rgb(0, 79, 144),
  colors-section-titles: rgb(0, 79, 144),
  colors-links: rgb(0, 79, 144),
  colors-footer: rgb(128, 128, 128),
  colors-top-note: rgb(128, 128, 128),
  typography-line-spacing: 0.6em,
  typography-alignment: "justified",
  typography-date-and-location-column-alignment: right,
  typography-font-family-body: "Raleway",
  typography-font-family-name: "Raleway",
  typography-font-family-headline: "Raleway",
  typography-font-family-connections: "Raleway",
  typography-font-family-section-titles: "Raleway",
  typography-font-size-body: 10pt,
  typography-font-size-name: 30pt,
  typography-font-size-headline: 10pt,
  typography-font-size-connections: 10pt,
  typography-font-size-section-titles: 1.4em,
  typography-small-caps-name: false,
  typography-small-caps-headline: false,
  typography-small-caps-connections: false,
  typography-small-caps-section-titles: false,
  typography-bold-name: false,
  typography-bold-headline: false,
  typography-bold-connections: false,
  typography-bold-section-titles: false,
  links-underline: false,
  links-show-external-link-icon: false,
  header-alignment: left,
  header-photo-width: 3.5cm,
  header-space-below-name: 0.7cm,
  header-space-below-headline: 0.7cm,
  header-space-below-connections: 0.7cm,
  header-connections-hyperlink: true,
  header-connections-show-icons: true,
  header-connections-display-urls-instead-of-usernames: false,
  header-connections-separator: "",
  header-connections-space-between-connections: 0.5cm,
  section-titles-type: "with_full_line",
  section-titles-line-thickness: 0.5pt,
  section-titles-space-above: 0.5cm,
  section-titles-space-below: 0.3cm,
  sections-allow-page-break: true,
  sections-space-between-text-based-entries: 0.3em,
  sections-space-between-regular-entries: 1.2em,
  entries-date-and-location-width: 4.15cm,
  entries-side-space: 0.2cm,
  entries-space-between-columns: 0.1cm,
  entries-allow-page-break: false,
  entries-short-second-row: false,
  entries-summary-space-left: 0cm,
  entries-summary-space-above: 0.12cm,
  entries-highlights-bullet:  "•" ,
  entries-highlights-nested-bullet:  "•" ,
  entries-highlights-space-left: 0cm,
  entries-highlights-space-above: 0.12cm,
  entries-highlights-space-between-items: 0.12cm,
  entries-highlights-space-between-bullet-and-text: 0.5em,
  date: datetime(
    year: 2026,
    month: 9,
    day: 21,
  ),
)


= Mohammad Masoudi

  #headline([Data Engineer & AI Engineer])

#connections(
  [#connection-with-icon("location-dot")[Tehran, Iran]],
  [#link("mailto:mohammadmasoudie@gmail.com", icon: false, if-underline: false, if-color: false)[#connection-with-icon("envelope")[mohammadmasoudie\@gmail.com]]],
  [#link("tel:+98-920-224-2821", icon: false, if-underline: false, if-color: false)[#connection-with-icon("phone")[0920 224 2821]]],
  [#link("https://tech.mohammadmaso.ir/", icon: false, if-underline: false, if-color: false)[#connection-with-icon("link")[tech.mohammadmaso.ir]]],
  [#link("https://github.com/mohammadmaso", icon: false, if-underline: false, if-color: false)[#connection-with-icon("github")[mohammadmaso]]],
  [#link("https://linkedin.com/in/mohammadmaso", icon: false, if-underline: false, if-color: false)[#connection-with-icon("linkedin")[mohammadmaso]]],
)


== Summary

Data and AI engineer at Mohaymen ICT Group, building telecom-scale data platforms (30B records\/day for MCI), StarRocks internals and document-AI systems. Patches StarRocks in both C++ and Java, and open-sources the tools he builds.

== Experience

#regular-entry(
  [
    #strong[AI Engineer], Mohaymen ICT Group -- Tehran, Iran

  ],
  [
    Sept 2025 – present

  ],
  main-column-second-row: [
    - Designed and built an asynchronous, microservice-based execution engine that loads files with deduplication and completeness checks, schedules analytical batch processes, and runs queries in dependency order.

    - Built OCR and automatic form detection for MCI's document management system (DMS), trained entirely on fully synthetic data.

    - Contributed Persian (fa-IR) localisation and RTL support to the WeKnora RAG platform for Mohaymen's internal knowledge system.

  ],
)

#regular-entry(
  [
    #strong[Data Engineer], Mohaymen ICT Group -- Tehran, Iran

  ],
  [
    Mar 2024 – Sept 2025

  ],
  main-column-second-row: [
    - Built fraud management and revenue assurance pipelines for MCI, handling 30B records per day.

    - Researched StarRocks in depth and patched bugs in both its C++ backend and Java frontend.

    - Designed encryption at rest for all PII records in TPS, covering 200B+ records per day.

    - Delivered data projects for MTN and FMRA.

    - Created a training-journey framework to onboard new hires into the data engineering team.

  ],
)

#regular-entry(
  [
    #strong[Course Instructor], Amirkabir University of Technology -- Tehran, Iran

  ],
  [
    Aug 2023 – present

  ],
  main-column-second-row: [
    #summary[Teaches data science concepts in management.]

  ],
)

#regular-entry(
  [
    #strong[Software Engineer], Aban Pooyesh Maham -- Tehran, Iran

  ],
  [
    Apr 2020 – Sept 2022

  ],
  main-column-second-row: [
  ],
)

#regular-entry(
  [
    #strong[Co-Founder], Tripper -- Tehran, Iran

  ],
  [
    Jan 2019 – Oct 2022

  ],
  main-column-second-row: [
    #summary[Tourism start-up (closed in 2022), a comprehensive tourism solution including a social network where travellers share their trips and follow each other.]

  ],
)

== Education

#education-entry(
  [
    #strong[Amirkabir University of Technology], M.Sc in Business Administration (Innovation Management) -- Tehran, Iran

  ],
  [
    Sept 2022 – present

  ],
  main-column-second-row: [
    - CGPA: 4

  ],
)

#education-entry(
  [
    #strong[K. N. Toosi University of Technology], B.Sc in Computer Engineering -- Tehran, Iran

  ],
  [
    Sept 2017 – June 2021

  ],
  main-column-second-row: [
    - CGPA: 3.1

  ],
)

== Projects

#regular-entry(
  [
    #strong[Kherad]

  ],
  [
    July 2026

  ],
  main-column-second-row: [
    #summary[Git-backed, Notion-like wiki for non-technical teams, with merge-request review and AI agents that write first drafts.]

    - TypeScript, Next.js, Fastify. Every save is a real commit.

    - https:\/\/github.com\/mohammadmaso\/kherad

  ],
)

#regular-entry(
  [
    #strong[Docxtract]

  ],
  [
    Feb 2026

  ],
  main-column-second-row: [
    #summary[Self-hosted LLM extraction of structured data from documents, with a visual schema builder.]

    - Django, React, Celery, Pydantic AI. OpenAI, Anthropic and Google models.

    - https:\/\/github.com\/mohammadmaso\/Docxtract

  ],
)

#regular-entry(
  [
    #strong[EchoWiki]

  ],
  [
    July 2026

  ],
  main-column-second-row: [
    #summary[Local-first Obsidian plugin that compiles notes and voice recordings into an interlinked wiki.]

    - TypeScript, Mastra agent.

    - https:\/\/github.com\/mohammadmaso\/echowiki

  ],
)

  #regular-entry(
  [
    #strong[Raheeto]

  ],
  [
  ],
  main-column-second-row: [
    #summary[Free, non-profit Persian learning-roadmap site.]

    - https:\/\/raheeto.ir

  ],
)

  #regular-entry(
  [
    #strong[StarRocks patches]

  ],
  [
  ],
  main-column-second-row: [
    #summary[Bug fixes to the StarRocks analytical database in both its Java frontend and C++ backend.]

    - Applied in production at Mohaymen after in-depth R&D on the engine.

    - https:\/\/github.com\/mohammadmaso\/starrocks

  ],
)

#regular-entry(
  [
    #strong[WeKnora Persian support]

  ],
  [
    Sept 2026

  ],
  main-column-second-row: [
    #summary[Persian (fa-IR) localisation and RTL layout for Tencent's open-source WeKnora RAG platform.]

    - https:\/\/github.com\/mohammadmaso\/WeKnora

  ],
)

#regular-entry(
  [
    #strong[Data Engineering Playbook]

  ],
  [
    Sept 2024

  ],
  main-column-second-row: [
    #summary[Open-source roadmap for learning data engineering.]

    - https:\/\/github.com\/mohammadmaso\/DataEngineeringPlaybook

  ],
)

== Skills

#strong[Languages:] Java, C++, Python, TypeScript, SQL

#strong[Data:] StarRocks (internals and patching)

#strong[AI:] OCR, synthetic data generation, LLM extraction, RAG

#strong[Web:] Django, Celery, Next.js, Fastify, Docker
