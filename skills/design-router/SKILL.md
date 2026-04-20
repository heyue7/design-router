---
name: design-router
description: Use when work involves UI, pages, layouts, visual style, landing pages, marketing pages, dashboards, homepages, forms, component structure, visual benchmarking, or choosing a single primary design reference from existing HTML files, explicit links, or local DESIGN.md sources.
---

# Design Router

## Overview

Choose one primary design reference source for the current task and return the original path or URL so downstream design work stays anchored to that source.

## When to Use

Use when:
- the task involves UI, pages, layouts, visual direction, or component structure
- the conversation already includes a UI reference `.html` file
- the conversation includes an explicit benchmark link, brand site, or product reference
- the task needs one primary design reference instead of a blended style

Do not use when:
- the task is backend-only or non-visual
- the user already explicitly chose a final design source and no routing is needed

## Priority Order

Always choose exactly one primary source in this order:
1. UI reference HTML file already present in context
2. Explicit benchmark or reference link already present in context
3. Local `.sff/designs/*/DESIGN.md` semantic match
4. Local `.sff/designs/apple/DESIGN.md` fallback with low confidence

Rules:
- If an explicit UI reference `.html` file exists, return that file path directly.
- If an explicit benchmark link exists, return that link directly, even if it is not represented by a local slug.
- If the conversation already names a benchmark site or product, that explicit benchmark outranks approximate local matches.
- Only search local `.sff/designs/*/DESIGN.md` when neither HTML nor explicit links are available.
- When searching local design references, return exactly one strongest match.
- If no local match is clear, return `.sff/designs/apple/DESIGN.md` as a low-confidence fallback.

## Output Contract

Return a lightweight result with:
- `reference_type`: `html` | `link` | `design_md` | `fallback_design_md`
- `reference_path_or_url`: the single chosen file path or URL
- `confidence`: `high` | `medium` | `low`
- `match_basis`: `explicit_ui_reference` | `explicit_benchmark_link` | `semantic_match` | `apple_fallback`
- `guidance`: 1-2 short sentences telling downstream work to read this source first and design from it

Guidance should follow this pattern:
- Read and use this reference as the primary basis for the current design.
- Unless the user explicitly asks otherwise, do not mix in other design references or design languages.

## Local Library

Local design references live under `.sff/designs/<slug>/DESIGN.md`.

If the needed local reference is missing, ask the user to run `.sff/designs/install_designs.sh`.
Do not auto-run the installer from this skill.
