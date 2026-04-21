---
name: design-router
description: Use when work involves UI, pages, layouts, visual style, landing pages, marketing pages, dashboards, homepages, forms, component structure, visual benchmarking, or choosing a single primary design reference from existing HTML bundles, HTML files, explicit links, or local DESIGN.md sources.
---

# Design Router

## Overview

Choose one primary design reference source for the current task and return the original path, path list, or URL so downstream design work stays anchored to that source.

## When to Use

Use when:
- the task involves UI, pages, layouts, visual direction, or component structure
- the conversation already includes a UI reference HTML bundle or a UI reference `.html` file
- the conversation includes an explicit benchmark link, brand site, or product reference
- the task needs one primary design reference instead of a blended style

Do not use when:
- the task is backend-only or non-visual
- the user already explicitly chose a final design source and no routing is needed

## Priority Order

Always choose exactly one primary source in this order:
1. UI reference HTML bundle already present in context
2. Single UI reference HTML file already present in context
3. Explicit benchmark or reference link already present in context
4. Local `.sff/designs/*/DESIGN.md` semantic match
5. Local `.sff/designs/apple/DESIGN.md` fallback with low confidence

Rules:
- If an explicit UI reference exists as a related group of `.html` files, return that HTML bundle directly.
- If an explicit UI reference exists as a single `.html` file, return that file path directly.
- If an explicit benchmark link exists, return that link directly, even if it is not represented by a local slug.
- If the conversation already names a benchmark site or product, that explicit benchmark outranks approximate local matches.
- Only search local `.sff/designs/*/DESIGN.md` when neither HTML bundle, single HTML, nor explicit links are available.
- When searching local design references, return exactly one strongest match.
- If no local match is clear, return `.sff/designs/apple/DESIGN.md` as a low-confidence fallback.
- HTML bundle detection requires grouping evidence such as an explicit folder or page-set description, a same-folder page set, or clearly related page names like homepage, product, and cart.
- Do not infer an HTML bundle from unrelated or ambiguous `.html` files.

## HTML Bundle Semantics

`html_bundle` is distinct from `DESIGN.md`.

- `html_bundle` is a related set of HTML pages that together form a page system or landing-page foundation for downstream UI work.
- `DESIGN.md` is a design-language reference that guides style, component feel, and visual judgment.
- `html_bundle` is page-level and concrete.
- `DESIGN.md` is language-level and abstract.

When `html_bundle` is selected, downstream work should treat the group as a connected page system rather than collapsing it into a single-page reference.

## Output Contract

Return a lightweight result with:
- `reference_type`: `html_bundle` | `html` | `link` | `design_md` | `fallback_design_md`
- `reference_path_or_url`: the single chosen file path or URL for non-bundle results
- `reference_paths`: the chosen path list when `reference_type` is `html_bundle`
- `confidence`: `high` | `medium` | `low`
- `match_basis`: `explicit_html_bundle` | `explicit_ui_reference` | `explicit_benchmark_link` | `semantic_match` | `apple_fallback`
- `guidance`: 1-2 short sentences telling downstream work to read this source first and design from it

Guidance should follow these patterns:

When `html_bundle` is selected:
- Read this HTML bundle as the primary UI foundation for the current work.
- Treat these files as a connected page system; do not reduce them to a single-page style reference unless the user explicitly asks.

When `html` is selected:
- Read and use this HTML reference as the primary basis for the current design.
- Unless the user explicitly asks otherwise, do not mix in other design references or design languages.

When `design_md` or `fallback_design_md` is selected:
- Read this DESIGN.md as the primary design-language reference for the current work.
- Use it to guide visual and structural decisions unless the user explicitly provides a stronger page-level reference.

## Local Library

Local design references live under `.sff/designs/<slug>/DESIGN.md`.

If the needed local reference is missing, ask the user to run `.sff/designs/install_designs.sh`.
Do not auto-run the installer from this skill.
