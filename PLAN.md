# Tevox AI Content Generator — Build Plan

## Phase 1 — Database

Build the PostgreSQL schema first since everything else depends on it.

1. Write `database/schema.sql` — 5 tables: `products`, `brand_rules`, `content_drafts`, `content_log`, `sessions`
2. Write `database/seed_products.sql` — sample EV parts with real SKUs (`TVX-IM6-FL-001`, etc.), specs, prices in THB
3. Write `database/seed_brand_rules.sql` — tone rules, banned words, platform format rules
4. Write `database/seed_sample_content.sql` — a few example approved drafts for demo

---

## Phase 2 — RAG Setup

5. Write `rag/embed_brand_doc.py` — script to chunk the brand document and embed into the vector store
6. Add brand document to `docs/brand_document.pdf`
7. Choose vector store: **Neon pgvector** recommended (free tier PostgreSQL, supports pgvector, drop-in Supabase replacement)

---

## Phase 3 — n8n Workflows

Build in this order (each depends on the previous):

8. **Workflow 1** (`n8n/workflow_1_content_agent.json`):
   - Node order: Webhook → Edit Fields → AI Agent → Edit Fields → Respond to Webhook
   - AI Agent tools: `lookup_product` (PostgreSQL), `get_brand_rules` (Vector Store)
   - Temperature 0.7, Window Buffer Memory (10 messages, keyed on `session_id`)
   - Response shape: `{ session_id, tiktok, facebook, line, instagram, compliance_score, flagged_issues }`

9. **Workflow 2** (`n8n/workflow_2_approval.json`):
   - Switch node: `approve` / `reject` / `edit_and_resubmit`
   - On approve: write to `content_drafts` (status='approved') + `content_log`

10. **Workflow 3** (`n8n/workflow_3_compliance.json`) *(bonus)*:
    - Separate AI Agent with compliance-only system prompt
    - Returns `compliance_score` (0–100) + `flagged_issues[]`
    - Runs before content reaches the frontend

---

## Phase 4 — Frontend

11. Set up React + Vite project in `frontend/`
12. Write `frontend/src/styles/tevox-theme.css` — all brand tokens (colors, fonts, radii)
13. Build components in this order:
    - `StatusIndicator.jsx` — `idle | generating | ready | approved` states
    - `ContentForm.jsx` — product selector (from DB), campaign brief input
    - `PlatformCard.jsx` — renders one platform's content (TikTok / FB / LINE / IG)
    - `ContentPreview.jsx` — 2×2 grid (desktop) / stacked (mobile) of PlatformCards
    - `ActionBar.jsx` — approve / reject / edit-and-resubmit buttons (44px touch targets)
14. Write `frontend/src/hooks/useContentGenerator.js` — all API calls, UUID v4 session generation, status state machine
15. Wire up `frontend/src/App.jsx` — compose all components

---

## Phase 5 — Deployment & Secrets

16. Set up `.env` with `VITE_N8N_BASE_URL` — never hardcode webhook URLs
17. Deploy PostgreSQL + n8n on **Railway**, frontend on **Vercel**
18. Verify end-to-end: form submit → n8n → AI → preview cards → approve → DB log

---

## Key Constraints

| Rule | Where it applies |
|---|---|
| Temperature ≤ 0.8 | Workflow 1 AI Agent |
| Banned words filter | System prompt + Workflow 3 |
| Mobile-first 320px | All frontend components |
| 44px touch targets | ActionBar, dropdowns |
| THB formatting `฿X,XXX` | ContentForm, PlatformCard |
| No hardcoded URLs | `useContentGenerator.js` |
| `get_brand_rules` always called first | Workflow 1 system prompt |
