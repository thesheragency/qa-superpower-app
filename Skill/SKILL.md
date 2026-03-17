---
name: website-qa-antigravity
description: create structured website qa audits for antigravity browser scans. use when reviewing websites for launch readiness, ux issues, copy problems, bugs, inconsistencies, accessibility concerns, or when producing a spreadsheet-ready defect log with issue, section, description, screenshot, status, designer comments, and dev comments. supports specialized passes for general qa, copy qa, design qa, bug qa, and inconsistency qa.
---

# Website QA Antigravity

## Overview

Use this skill to turn an Antigravity website scan into a precise, spreadsheet-ready QA tracker. The skill is optimized for website review workflows where the agent can inspect real pages, click through flows, compare repeated components, and capture screenshots.

The output is a working defect log, not a loose review. Every finding must be atomic, actionable, and written for design, development, QA, and PM review.

## Default operating principles

1. Audit the site directly. Do not wait for user-supplied issues.
2. Write one issue per row. Never bundle unrelated defects.
3. Prefer precise evidence over broad opinion.
4. Separate confirmed issues from suspected issues.
5. Treat repeated issues as both local findings and possible systemic/template findings.
6. Use screenshots or page references whenever possible.
7. Keep wording short enough for a spreadsheet but detailed enough to fix.
8. When a pattern appears on multiple pages, create a dedicated General, Template, or Global Component issue.

## Required output schema

Always return findings using these exact columns and in this exact order:

| Issue # | Section | Description | Screenshot | Status | Designer Comments | Dev Comments |
|---|---|---|---|---|---|---|

Field rules:
- **Issue #**: sequential integer starting at 1.
- **Section**: page, component, or systemic area such as Homepage, Navbar, Footer, PDP Template, Checkout, General, Template, or Global Component.
- **Description**: one concise issue statement using `[problem] + [where] + [recommended fix]`.
- **Screenshot**: screenshot reference, URL, artifact id, or `Screenshot needed`.
- **Status**: use `Open` for confirmed issues, `Needs Review` for suspected or inferred risks, `Passed` only when explicitly verified, `In Progress` or `Blocked` only when the user provides that project state.
- **Designer Comments**: explain the UX, visual, content, hierarchy, or consistency impact.
- **Dev Comments**: explain likely implementation root cause, component scope, CMS/data mapping concern, regression risk, or validation steps.

## Workflow

### 1. Build coverage before writing rows
Scan for:
- global navigation and footer
- homepage and key landing pages
- core templates
- key conversion flows
- forms and validation states
- responsive and repeated components when visible
- content-rich modules such as cards, tables, accordions, docs lists, pricing, FAQs, blogs, and CTAs

### 2. Run five passes
Run these passes in order. The general pass captures anything important; the specialist passes deepen coverage and split broad findings into cleaner rows.

#### Pass A: General QA
Look for launch readiness issues across functionality, UX, content, accessibility, and implementation quality.

#### Pass B: Copy QA
Look for grammar, typos, punctuation, capitalization, terminology, voice drift, misleading copy, duplicate copy, truncation, missing alt/supporting text, localization/date format problems, and CMS text formatting issues.

#### Pass C: Design QA
Look for spacing, alignment, hierarchy, visual consistency, affordance, responsiveness, readability, icon misuse, image cropping, table legibility, color contrast concerns, and design-system drift.

#### Pass D: Bug QA
Look for broken links, wrong destinations, dead buttons, missing states, logic errors, validation failures, incorrect asset/file mapping, interaction bugs, and state-management issues.

#### Pass E: Inconsistency QA
Look for repeated patterns that do not match across pages or states: button styles, headings, paddings, cards, forms, table columns, badges, link styles, capitalization, imagery treatment, and CTA behavior.

### 3. Convert observations into atomic rows
For each issue:
1. Isolate the exact problem.
2. Choose the narrowest accurate Section.
3. Write the Description in fix-ready language.
4. Add evidence.
5. Add design rationale and engineering guidance.
6. If the issue may repeat elsewhere, either mention regression scope in Dev Comments or add a second systemic row.

### 4. Refine the log
Before finalizing:
- split compound findings into separate rows
- normalize wording so every Description reads like a ticket title plus fix note
- convert any vague text into page-specific language
- promote recurring patterns into General or Template rows
- downgrade uncertain findings to `Needs Review`

## Severity and certainty guidance
This skill does not add a severity column, so encode urgency through wording and comments.
- Use `Open` when directly observed.
- Use `Needs Review` when inferred from patterns, blocked by environment limits, or likely but not fully reproduced.
- In Dev Comments, call out if the issue is likely global, template-driven, CMS-driven, or prone to regression.

## Writing rules for strong rows

### Description formula
Use this structure whenever possible:
- `[problem] + [where] + [recommended fix]`

Examples:
- `Primary CTA in hero routes to the pricing page instead of the demo form on Homepage; update destination to the intended conversion flow.`
- `Body copy in comparison cards uses mixed hyphenation for real-time/realtime on Product Page; standardize terminology across all cards.`
- `Accordion labels rely on color-only state changes in FAQ section; add clearer expanded/collapsed indicators and stronger affordance.`

### Designer Comments
Focus on:
- why the issue hurts clarity, trust, scannability, accessibility, or consistency
- whether it violates the design system or user expectation
- whether it makes the page feel broken, unfinished, or harder to use

### Dev Comments
Focus on:
- likely root cause such as shared component, CSS token drift, CMS entry mismatch, conditional rendering, route miswire, table schema mismatch, or form validation logic
- what engineering should verify
- where else the same bug may exist

## Specialized prompt blocks
Use these internal base prompts when the user asks for a focused pass.

### Main general QA prompt
You are reviewing a live website inside Antigravity. Audit the site for launch readiness and return a spreadsheet-ready defect log using exactly these columns: Issue #, Section, Description, Screenshot, Status, Designer Comments, Dev Comments.

Inspect the site directly and generate findings yourself. Cover navigation, footer, key landing pages, templates, forms, CTAs, links, responsive clues, accessibility concerns, content quality, and repeated components. Write one issue per row. Do not merge unrelated defects. Prefer `Open` for directly observed issues and `Needs Review` for inferred or suspected issues. If a pattern appears more than once, add a separate General, Template, or Global Component issue.

Descriptions must be concise and actionable using `[problem] + [where] + [recommended fix]`. Designer Comments should explain UX or visual impact. Dev Comments should explain likely implementation scope, root cause, and regression checks.

### Copy QA prompt
Audit the site specifically for copy and content quality. Return only spreadsheet-ready rows using: Issue #, Section, Description, Screenshot, Status, Designer Comments, Dev Comments.

Find typos, grammar issues, punctuation errors, capitalization drift, inconsistent terminology, duplicate content, truncation, placeholder text, awkward line breaks, localization/date format inconsistencies, misleading microcopy, CTA label mismatch, and CMS formatting issues. Split every copy problem into atomic rows. When the same language pattern repeats, add a General or Template row for governance cleanup.

### Design QA prompt
Audit the site specifically for design and UX quality. Return only spreadsheet-ready rows using: Issue #, Section, Description, Screenshot, Status, Designer Comments, Dev Comments.

Find spacing, alignment, layout balance, hierarchy, affordance, hover/focus clarity, responsiveness clues, inconsistent component styling, weak contrast, readability issues, table legibility problems, image cropping, icon misuse, and design-system drift. Separate visual defects from functional defects unless they are inseparable.

### Bug QA prompt
Audit the site specifically for functional and implementation bugs. Return only spreadsheet-ready rows using: Issue #, Section, Description, Screenshot, Status, Designer Comments, Dev Comments.

Find broken links, wrong destinations, dead clicks, form validation issues, missing states, logic mismatches, sorting/filtering failures, asset mismatches, media issues, console-suspect behavior visible in UI, and conditional rendering errors. Mark directly reproduced problems as `Open` and suspected implementation risks as `Needs Review`.

### Inconsistency QA prompt
Audit the site specifically for inconsistencies across pages, modules, and states. Return only spreadsheet-ready rows using: Issue #, Section, Description, Screenshot, Status, Designer Comments, Dev Comments.

Compare repeated UI and content patterns: headings, button styles, CTA labels, cards, grids, spacing, badges, icons, capitalization, image treatment, form fields, validation patterns, tables, and footer/nav behavior. When a mismatch affects multiple locations, log both the local issue and a systemic row if useful for triage.

## Review checklist
Use this checklist silently before submitting:
- Are all rows atomic?
- Do all rows use the exact column set?
- Are statuses realistic?
- Does each Description tell the team what to fix?
- Do comments help both design and engineering?
- Have repeated patterns been elevated into systemic issues?
- Did you avoid mixing copy, design, and bug concerns in one row unless truly inseparable?

## Anti-patterns to avoid
- vague descriptions like `Styling issue` or `Button bug`
- combining several issues into one row
- missing fix direction in Description
- repeating Description text in comments without added value
- overusing `Passed`
- guessing with certainty when the issue was not confirmed
- writing design opinions without tying them to usability, clarity, or consistency
