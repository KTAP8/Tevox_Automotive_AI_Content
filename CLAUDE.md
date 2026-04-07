# Tevox Automotive — AI Content Generator

## Project Overview

An AI-driven content generation system for **Tevox Automotive**, a Bangkok-based performance EV aftermarket parts brand. The system automates creation of platform-specific marketing content (TikTok, Facebook, LINE OA, Instagram) while enforcing strict brand voice guidelines.

This is a school project (Chula International School of Engineering, April 2026).

---

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend | React + Vite (JSX) |
| Workflow / Backend | n8n (self-hosted or cloud) |
| AI Model | OpenAI GPT-4o or Claude Sonnet (via n8n AI Agent node) |
| Vector Store (RAG) | Pinecone / Qdrant / Supabase pgvector |
| Database | PostgreSQL |
| Hosting | Railway / Render / Vercel |

---

## Project File Structure

```
tevox-content-generator/
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   │   ├── ContentForm.jsx
│   │   │   ├── ContentPreview.jsx
│   │   │   ├── PlatformCard.jsx
│   │   │   ├── ActionBar.jsx
│   │   │   └── StatusIndicator.jsx
│   │   ├── hooks/
│   │   │   └── useContentGenerator.js
│   │   ├── styles/
│   │   │   └── tevox-theme.css
│   │   ├── App.jsx
│   │   └── main.jsx
│   ├── package.json
│   └── vite.config.js
├── database/
│   ├── schema.sql
│   ├── seed_products.sql
│   ├── seed_brand_rules.sql
│   └── seed_sample_content.sql
├── n8n/
│   ├── workflow_1_content_agent.json
│   ├── workflow_2_approval.json
│   └── workflow_3_compliance.json
├── docs/
│   ├── brand_document.pdf
│   ├── architecture_diagram.png
│   └── screenshots/
├── rag/
│   ├── chunks/
│   └── embed_brand_doc.py
└── README.md
```

---

## Brand Design Tokens

Always use these values — never invent new colors or fonts.

```css
/* Colors */
--color-bg:          #1A1A1A;  /* Carbon Black — page background */
--color-surface:     #2E2E2E;  /* Graphite — cards, inputs */
--color-accent:      #D10721;  /* Tevox Red — primary CTA */
--color-text:        #F5F5F5;  /* Cold White — primary text */
--color-text-muted:  #888888;  /* Exhaust Gray — hints, secondary */
--color-hover:       #FF3A5C;  /* Hot Red — CTA hover state */
--color-border:      #DDDDDD;  /* Border Gray */

/* Typography */
--font-display:  'Rajdhani', 700;
--font-heading:  'Rajdhani', 600;
--font-body:     'Barlow', 300;
--font-mono:     'IBM Plex Mono'; /* SKUs, specs, technical data */

/* Shape */
--radius-card:   8px;
--radius-input:  4px;
```

---

## Database Schema (PostgreSQL)

Five tables: `products`, `brand_rules`, `content_drafts`, `content_log`, `sessions`.

Key relationships:
- `content_drafts.product_id` → `products.id`
- `content_log.draft_id` → `content_drafts.id`

Never modify column names or foreign key relationships without updating both the schema SQL files and the n8n workflow queries.

---

## n8n Workflow Rules

### Workflow 1 — Content Generation Agent
- Node order: Webhook → Edit Fields → AI Agent → Edit Fields → Respond to Webhook
- AI Agent has **two tools**: `lookup_product` (PostgreSQL) and `get_brand_rules` (Vector Store RAG)
- Memory: Window Buffer Memory, 10-message window, keyed on `session_id`
- Temperature: **0.7** — do not raise above 0.8
- Always return JSON with keys: `session_id`, `tiktok`, `facebook`, `line`, `instagram`, `compliance_score`, `flagged_issues`

### Workflow 2 — Approval and Logging
- Switch node must handle three routes: `approve`, `reject`, `edit_and_resubmit`
- On approve: write to `content_drafts` (status = 'approved') AND `content_log`

### Workflow 3 — Compliance Checker (optional bonus)
- Separate AI Agent with a compliance-only system prompt
- Must return `compliance_score` (0–100) and `flagged_issues` array
- Runs before content reaches the frontend

---

## AI Agent Rules

### System Prompt Requirements
The AI Agent system prompt must enforce all of the following:

**Tone:**
- Direct, technical, honest
- No hype language
- First-person founder voice

**Banned words (never appear in generated content):**
- revolutionary
- game-changing
- world-class
- premium
- exclusive

**Platform formats:**
| Platform | Rules |
|---|---|
| TikTok | Script format, 30–60 seconds, hook in first 3 seconds, Thai-first |
| Facebook | Community-style, peer-to-peer, spec-first, 2–3 paragraphs |
| LINE OA | Max 3 sentences, one clear action, one link or DM CTA |
| Instagram | Caption with specs, before/after framing, 3–5 relevant hashtags |

**Always include** real product specs (SKU, material, weight, price_thb) when a product is referenced.

**Always call** `get_brand_rules` tool before generating content.

---

## API Endpoints

| Endpoint | Method | URL Pattern |
|---|---|---|
| Generate content | POST | `/webhook/tevox-generate` |
| Approve content | POST | `/webhook/tevox-approve` |

Store webhook base URL in an environment variable (`VITE_N8N_BASE_URL`). Never hardcode URLs.

---

## Frontend Rules

- **Mobile-first** — founder reviews on phone; design for 320px first
- Minimum touch target: **44px** on all interactive elements
- Layout breakpoints: 320px (mobile), 768px (tablet), 1024px+ (desktop)
- Preview cards: 2×2 grid on desktop, stacked on mobile
- Status states: `'idle'` | `'generating'` | `'ready'` | `'approved'`
- Never show raw JSON to the user — always render structured card UI
- Product selector dropdown must be populated from the database, not hardcoded

---

## Code Conventions

- Use JSX functional components with hooks — no class components
- Keep API logic inside `hooks/useContentGenerator.js`, not in components
- Use `session_id` as UUID v4, generated client-side on each new request
- All monetary values are in **Thai Baht (THB)** — format as `฿X,XXX`
- SKU format: `TVX-{MODEL}-{TYPE}-{NUMBER}` (e.g., `TVX-IM6-FL-001`)
- Part type codes: `FL` = Front Lip, `RD` = Rear Diffuser, `SS` = Side Skirt, `SP` = Spoiler

---

## What NOT to Do

- Do not add components, endpoints, or database columns not in the spec
- Do not use any color values outside the brand token list
- Do not generate content without first retrieving brand rules via RAG
- Do not commit secrets (API keys, DB passwords) — use `.env` files
- Do not hardcode n8n webhook URLs in frontend source
- Do not skip the compliance score in Workflow 1's response shape
