# AI QA Superpower: The Autonomous Quality Assurance Process

This document outlines the operational methodology, iterative checking procedures, and the comprehensive feedback loop used by the AI QA Agent to perform enterprise-grade website audits. It is intended to guide the development of the UI/UX for the automated QA application.

## 1. The QA Philosophy & Iterative Process

Quality Assurance is not a single pass; it is a layered, highly iterative process that examines a digital product from multiple perspectives. The AI performs QA by acting as different stakeholders (User, Designer, Developer, Accessibility Auditor) through successive rounds of investigation.

### The Iteration Cycle:
1.  **Macro Pass (The Systemic Layer)**: The agent first scans the global architecture—navigation loops, expected CMS templates, routing, and header/footer integrity. It mapping out the "happy paths" and finding instant breaks (404s, dead `#` links).
2.  **Micro Pass (The Functional Layer)**: The agent interacts with specific components (e.g., adding to cart, opening sidebars, clicking pagination). It looks for broken states, missing feedback loops, and logical traps.
3.  **Fidelity Pass (The Design Layer)**: The live site is aggressively cross-referenced against the "Source of Truth" (Figma PNGs, Style Guides). The AI isolates discrepancies in typography (fonts, line heights), color tokens, spacing margins, and component states (hover, active, disabled).
4.  **Responsive Pass (The Viewport Layer)**: The environment is stres-stested across specific breakpoints defined by the user (e.g., Ultra-wide 3200px, Desktop 1440px, Tablet 768px, Mobile 375px). The agent specifically hunts for unconstrained widths, horizontal scroll violations, and overlapping flexbox elements.
5.  **Motion Pass (The Interaction Layer)**: The agent parses structural handoff documents (DOCX guides) to verify requested micro-animations, parallax effects, state transitions, and intersection observer implementations.
6.  **Accessibility Pass (The Inclusive Layer)**: The agent evaluates WCAG compliance, specifically hunting for contrast ratio failures, missing keyboard focus indicators, and semantic HTML issues.

### The Output Standard:
Every defect found must be actionable. A bug is not simply "broken button." It must include:
*   Precise Location (Viewport, Section, Exact URL)
*   Priority & Severity Matrix
*   Reproduction Steps
*   **Designer Context**: Why this breaks the user experience or brand trust.
*   **Developer Context**: The exact technical fix (e.g., "Add `z-index: 9999` to `.cart-drawer`", "Update linear-gradient CSS var").

---

## 2. App UI: Input Requirements for the AI Agent

To enable the AI to perform at maximum capacity, the UI of the QA Application must collect specific inputs from the user before launching the autonomous agents.

### Mandatory Inputs:
1.  **Target Environment URL**:
    *   The exact live site, staging link, or local host URL to be audited.
    *   *Need:* Password/Authentication credentials (if the environment is gated).
2.  **Visual Source of Truth (Design References)**:
    *   Upload field for High-Fidelity Mockups (PNG/JPG).
    *   Upload field for Design System / Style Guide (Typography, Colors, Components).
3.  **Functional Instructions (Handoff Docs)**:
    *   Upload field for text-based requirements (DOCX, PDF, Markdown).
    *   *Need:* Specific notes on animations, conditional logic, or business rules not evident in the UI.

### Highly Recommended Settings (Toggles/Dropdowns):
4.  **Target Breakpoints to Test**:
    *   Multi-select: Mobile (375px), Tablet (768px), Laptop (1024px), Desktop (1440px), Ultrawide (2560px+).
5.  **Audit Focus Areas (Checkboxes)**:
    *   [ ] Functional/Routing
    *   [ ] Visual/Fidelity Match
    *   [ ] Accessibility (WCAG)
    *   [ ] Performance/Animations
    *   [ ] Copywriting/Placeholder Sweeps
6.  **Export Format Preference**:
    *   Dropdown: XML (Excel), CSV, Markdown, JSON (for API ingestion).

### Contextual Prompts (For the LLM System):
*   **"What is the primary action a user should take on this site?"** (Helps the AI weigh the severity of funnel-blocking bugs).
*   **"Are there any specific components you want heavily scrutinized?"** (e.g., "Focus heavily on the complex Mega Menu").
