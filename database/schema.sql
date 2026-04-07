-- Tevox Automotive AI Content Generator
-- PostgreSQL Schema
-- Compatible with Neon, Railway, or any PostgreSQL host

-- Enable UUID generation
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ─────────────────────────────────────────────
-- 1. products
-- ─────────────────────────────────────────────
CREATE TABLE products (
  id           UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
  sku          TEXT        NOT NULL UNIQUE,  -- TVX-{MODEL}-{TYPE}-{NUMBER}
  name         TEXT        NOT NULL,
  model        TEXT        NOT NULL,         -- e.g. IM6, ATTO3, MG4
  type_code    TEXT        NOT NULL,         -- FL | RD | SS | SP
  material     TEXT        NOT NULL,
  weight_kg    NUMERIC(5,2) NOT NULL,
  price_thb    NUMERIC(10,2) NOT NULL,
  description  TEXT,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ─────────────────────────────────────────────
-- 2. brand_rules
-- ─────────────────────────────────────────────
CREATE TABLE brand_rules (
  id           SERIAL      PRIMARY KEY,
  category     TEXT        NOT NULL,   -- 'tone' | 'banned_word' | 'platform_format' | 'general'
  platform     TEXT,                   -- 'tiktok' | 'facebook' | 'line' | 'instagram' | NULL (global)
  rule_text    TEXT        NOT NULL,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ─────────────────────────────────────────────
-- 3. sessions
-- ─────────────────────────────────────────────
CREATE TABLE sessions (
  id             UUID        PRIMARY KEY,   -- UUID v4 generated client-side
  created_at     TIMESTAMPTZ NOT NULL DEFAULT now(),
  last_active_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ─────────────────────────────────────────────
-- 4. content_drafts
-- ─────────────────────────────────────────────
CREATE TABLE content_drafts (
  id               UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
  session_id       UUID        NOT NULL REFERENCES sessions(id),
  product_id       UUID        NOT NULL REFERENCES products(id),
  tiktok           TEXT,
  facebook         TEXT,
  line             TEXT,
  instagram        TEXT,
  compliance_score INTEGER     CHECK (compliance_score BETWEEN 0 AND 100),
  flagged_issues   JSONB       NOT NULL DEFAULT '[]',
  status           TEXT        NOT NULL DEFAULT 'pending'
                               CHECK (status IN ('pending', 'approved', 'rejected')),
  created_at       TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at       TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ─────────────────────────────────────────────
-- 5. content_log
-- ─────────────────────────────────────────────
CREATE TABLE content_log (
  id           SERIAL      PRIMARY KEY,
  draft_id     UUID        NOT NULL REFERENCES content_drafts(id),
  action       TEXT        NOT NULL CHECK (action IN ('approve', 'reject', 'edit_and_resubmit')),
  notes        TEXT,
  performed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ─────────────────────────────────────────────
-- Indexes
-- ─────────────────────────────────────────────
CREATE INDEX idx_content_drafts_session  ON content_drafts(session_id);
CREATE INDEX idx_content_drafts_product  ON content_drafts(product_id);
CREATE INDEX idx_content_drafts_status   ON content_drafts(status);
CREATE INDEX idx_content_log_draft       ON content_log(draft_id);
CREATE INDEX idx_brand_rules_category    ON brand_rules(category);
CREATE INDEX idx_brand_rules_platform    ON brand_rules(platform);
