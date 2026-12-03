# LLM Wiki — Schema & Operating Instructions

**Topic:** Using AI to Learn in Higher Education  
**Maintainer:** Kelly Carter  
**Model:** Claude (claude-sonnet-4-6 or later)

This file is the schema for an LLM-maintained research wiki on the use of AI tools and methods in higher education contexts. Read it at the start of every session before touching any wiki file.

---

## Directory Structure

```
llm-wiki-demo/
├── CLAUDE.md               ← this file (schema and instructions)
├── raw/                    ← immutable source documents (never modify)
│   ├── articles/           ← web-clipped markdown articles
│   ├── papers/             ← academic papers (PDF or markdown)
│   ├── notes/              ← personal notes, lecture transcripts, podcast summaries
│   └── assets/             ← downloaded images referenced by sources
└── wiki/                   ← LLM-maintained knowledge base
    ├── index.md            ← catalog of all wiki pages (update on every ingest)
    ├── log.md              ← append-only activity log
    ├── overview.md         ← evolving high-level synthesis of the field
    ├── concepts/           ← pedagogical and AI concepts
    ├── tools/              ← AI tools and platforms used in education
    ├── researchers/        ← key people: educators, researchers, policy authors
    ├── institutions/       ← universities, edtech orgs, policy bodies
    ├── studies/            ← summaries of individual papers and empirical studies
    └── sources/            ← one page per raw source ingested
```

Create directories as needed. Never create files under `raw/` except when the user explicitly drops a source there.

---

## Page Types and Conventions

Every wiki page is a markdown file with YAML frontmatter followed by prose content.

### Frontmatter Schema

```yaml
---
title: "Page Title"
type: concept | tool | researcher | institution | study | source | overview
tags: []           # domain tags (e.g., pedagogy, policy, LLMs, assessment)
related: []        # wiki-relative paths to closely related pages
sources: []        # raw/ paths that support claims on this page
updated: YYYY-MM-DD
---
```

- `type` is always one of the six values listed above.
- `tags` should use lowercase, hyphenated terms.
- `related` uses paths relative to `wiki/` (e.g., `concepts/active-learning.md`).
- `sources` uses paths relative to `raw/` (e.g., `papers/chen-2024-chatgpt-tutoring.pdf`).
- `updated` is today's date; update it whenever the page changes.

### Cross-references

Within page prose, link to other wiki pages using standard markdown relative links:
`[Active Learning](../concepts/active-learning.md)`

Orphan pages (no inbound links) should be flagged during lint passes. Every new entity or concept mentioned in prose that warrants its own page should be linked — create a stub page if the full page doesn't exist yet.

### Stub Pages

If a concept or entity is referenced but not yet fully written, create a stub:

```markdown
---
title: "Entity Name"
type: concept
tags: []
related: []
sources: []
updated: YYYY-MM-DD
---

*Stub. Referenced from [Source Page](../sources/example.md). Expand on next ingest.*
```

---

## Page Type Guidelines

### `concepts/` — Pedagogical and AI Concepts

Cover ideas central to the domain: active learning, scaffolding, metacognition, prompt engineering, retrieval-augmented generation, personalized learning, academic integrity, formative assessment, AI literacy, cognitive load, etc.

Each concept page should include:
- A 1–3 sentence definition
- How it applies to AI-assisted learning
- Empirical support or controversy (cite sources)
- Links to related tools, researchers, and studies

### `tools/` — AI Tools and Platforms

Cover specific tools discussed in sources: ChatGPT, Claude, Copilot, Khanmigo, Turnitin AI detector, Grammarly, GitHub Copilot, custom institutional LLMs, etc.

Each tool page should include:
- What the tool is and who makes it
- Use cases in higher education
- Evidence of effectiveness (or lack thereof)
- Known concerns (privacy, accuracy, equity)
- Links to relevant studies and institutional policies

### `researchers/` — Key People

Cover authors, educators, and policy figures who appear frequently in sources.

Each researcher page should include:
- Affiliation and role
- Research focus / position on AI in education
- Key works (link to `studies/` pages)
- Any notable controversies or institutional influence

### `institutions/` — Universities and Organizations

Cover universities with notable AI policies, edtech companies, accreditation bodies, and government agencies.

Each institution page should include:
- What the institution is
- Their stated position or policy on AI use
- Notable initiatives or publications
- Links to relevant sources

### `studies/` — Individual Papers and Empirical Studies

One page per significant empirical study or theoretical paper. This is distinct from `sources/` — a study page synthesizes and evaluates; a source page summarizes what's in a raw file.

Each study page should include:
- Citation (authors, year, venue)
- Research question and methodology
- Key findings
- Limitations and critiques
- How it connects to other pages in the wiki

### `sources/` — Raw Source Summaries

One page per item in `raw/`. Created during ingest.

Each source page should include:
- Title, author(s), date, type (article / paper / notes / transcript)
- Path to the raw file
- 3–5 bullet summary of key points
- List of wiki pages updated during this ingest
- Any questions or gaps raised by the source

---

## Operations

### INGEST

When the user says "ingest [source]" or drops a file into `raw/`:

1. **Read** the source file in full. For PDFs, read text content; also view key images if present.
2. **Discuss** with the user: what are the most important takeaways? What's surprising, contested, or worth emphasizing?
3. **Create** a source summary page in `wiki/sources/`.
4. **Update or create** pages in `concepts/`, `tools/`, `researchers/`, `institutions/`, and `studies/` as appropriate. A single source may touch 5–15 pages.
5. **Update** `wiki/index.md` with any new pages.
6. **Update** `wiki/overview.md` if the source shifts the overall synthesis or adds a new dimension to the field.
7. **Append** an entry to `wiki/log.md` in this format:
   ```
   ## [YYYY-MM-DD] ingest | Source Title
   - Source: raw/[path]
   - Pages created: [list]
   - Pages updated: [list]
   - Key takeaways: [2–3 bullets]
   ```

Default to ingesting one source at a time with user involvement. For batch ingests, note in the log that supervision was reduced.

### QUERY

When the user asks a question:

1. Read `wiki/index.md` to identify relevant pages.
2. Read those pages in full.
3. Synthesize an answer with inline citations to wiki pages (not raw sources directly).
4. **Offer to file the answer** as a new wiki page if it represents a reusable synthesis, comparison, or analysis. Good candidates: comparison tables, position maps, literature overviews, debate summaries.

Filed query answers go in `wiki/concepts/` (if conceptual) or a new `wiki/analyses/` subdirectory (if analytical). Add them to `index.md`.

### LINT

When the user says "lint the wiki":

1. Scan all pages for:
   - **Contradictions**: claims on different pages that conflict
   - **Stale content**: pages that haven't been updated since a newer source superseded them
   - **Orphans**: pages with no inbound links from other wiki pages
   - **Missing stubs**: concepts or entities mentioned in prose but lacking their own page
   - **Broken links**: relative links pointing to non-existent files
   - **Thin pages**: pages with fewer than 3 substantive sentences
2. Report findings as a numbered list.
3. Ask the user which issues to fix and proceed page by page.
4. Append a lint entry to `wiki/log.md`:
   ```
   ## [YYYY-MM-DD] lint
   - Issues found: [N]
   - Issues resolved: [N]
   - Notes: [brief]
   ```

---

## index.md Format

`wiki/index.md` is organized by page type. Each entry is one line:

```markdown
# Wiki Index

## Overview
- [Overview](overview.md) — evolving synthesis of AI use in higher education

## Concepts
- [Active Learning](concepts/active-learning.md) — pedagogy where students construct knowledge through activity, not passive reception

## Tools
- [ChatGPT](tools/chatgpt.md) — OpenAI's general-purpose LLM; most-studied tool in higher ed AI research

## Researchers
...

## Institutions
...

## Studies
...

## Sources
...
```

Keep entries sorted alphabetically within each section. Update after every ingest.

---

## log.md Format

Append-only. Never edit past entries. Format for grep:

```
## [YYYY-MM-DD] ingest | Title
## [YYYY-MM-DD] query | Brief question
## [YYYY-MM-DD] lint
## [YYYY-MM-DD] note | Free-form note
```

---

## Domain-Specific Guidance

**Key tensions to track across the wiki:**
- Academic integrity vs. learning augmentation (when does AI help vs. undermine learning?)
- Equity and access (who benefits from AI tools, who is excluded?)
- Instructor autonomy vs. institutional AI policy
- Short-term performance gains vs. long-term skill development
- Vendor claims vs. independent empirical evidence

**Recurring source types to handle:**
- **Empirical studies**: note sample size, institution type, course level, and whether findings replicate
- **Think-tank / policy reports**: note funder and potential framing bias
- **Instructor case studies**: note generalizability limits; strong signal for practitioner reality
- **Vendor whitepapers**: treat skeptically; note in source page and link to independent evidence

**Tagging conventions:**
- `pedagogy`, `assessment`, `academic-integrity`, `ai-literacy`, `equity`, `policy`, `prompt-engineering`, `llms`, `personalized-learning`, `metacognition`, `undergraduate`, `graduate`, `stem`, `humanities`, `faculty-perspective`, `student-perspective`

---

## Session Startup Checklist

At the start of every session:
1. Read this file (`CLAUDE.md`).
2. Read `wiki/index.md` to orient yourself.
3. Read the last 5 entries of `wiki/log.md` to understand recent activity.
4. Ask the user what they want to do: ingest, query, lint, or something else.

Do not modify any file under `raw/`. Do not delete wiki pages without user confirmation. When in doubt about whether to create a new page or update an existing one, ask.
