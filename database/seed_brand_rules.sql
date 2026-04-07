-- Tevox Automotive — Brand Rules Seed Data
-- Used by the RAG system and n8n get_brand_rules tool
-- Categories: 'tone' | 'banned_word' | 'platform_format' | 'general'

INSERT INTO brand_rules (category, platform, rule_text) VALUES

-- ─────────────────────────────────────────────
-- Tone Rules (global)
-- ─────────────────────────────────────────────
('tone', NULL, 'Write in a direct, technical, and honest tone. No hype. No marketing fluff.'),
('tone', NULL, 'Use first-person founder voice — write as if the brand owner is speaking directly to a fellow EV enthusiast.'),
('tone', NULL, 'Lead with specifications and facts. Let the product speak for itself.'),
('tone', NULL, 'Do not make performance claims that cannot be backed by a specific spec or measurement.'),
('tone', NULL, 'Target audience: EV owners in Thailand who care about fit, finish, and real-world performance gains — not status symbols.'),

-- ─────────────────────────────────────────────
-- Banned Words (global)
-- ─────────────────────────────────────────────
('banned_word', NULL, 'revolutionary'),
('banned_word', NULL, 'game-changing'),
('banned_word', NULL, 'world-class'),
('banned_word', NULL, 'premium'),
('banned_word', NULL, 'exclusive'),
('banned_word', NULL, 'luxury'),
('banned_word', NULL, 'incredible'),
('banned_word', NULL, 'amazing'),
('banned_word', NULL, 'best-in-class'),
('banned_word', NULL, 'next-level'),

-- ─────────────────────────────────────────────
-- General Rules (global)
-- ─────────────────────────────────────────────
('general', NULL, 'Always include the product SKU when referencing a specific part.'),
('general', NULL, 'Always include material, weight (kg), and price (THB) when a product is featured.'),
('general', NULL, 'Format all prices in Thai Baht as ฿X,XXX (e.g., ฿12,900).'),
('general', NULL, 'Never invent specs. Only use data retrieved from the product database.'),
('general', NULL, 'All content must include a compliance_score between 0 and 100 and a flagged_issues array.'),

-- ─────────────────────────────────────────────
-- Platform: TikTok
-- ─────────────────────────────────────────────
('platform_format', 'tiktok', 'Write as a TikTok video script, not a caption.'),
('platform_format', 'tiktok', 'Script must be 30–60 seconds when read aloud at normal pace.'),
('platform_format', 'tiktok', 'Hook must appear in the first 3 seconds. Use a specific fact or question to stop the scroll.'),
('platform_format', 'tiktok', 'Write Thai-first. English technical terms (SKU, material names) are acceptable inline.'),
('platform_format', 'tiktok', 'Structure: [Hook] → [Problem or context] → [Product spec] → [Call to action].'),
('platform_format', 'tiktok', 'End with one clear CTA: link in bio, DM, or comment a keyword.'),

-- ─────────────────────────────────────────────
-- Platform: Facebook
-- ─────────────────────────────────────────────
('platform_format', 'facebook', 'Write in a community-style, peer-to-peer voice — like posting in an EV owners group.'),
('platform_format', 'facebook', 'Lead with specs, not with brand name.'),
('platform_format', 'facebook', 'Length: 2–3 paragraphs. No walls of text.'),
('platform_format', 'facebook', 'Use Thai language. Technical specs in English are acceptable.'),
('platform_format', 'facebook', 'End with a question or an invitation to comment to drive engagement.'),

-- ─────────────────────────────────────────────
-- Platform: LINE OA
-- ─────────────────────────────────────────────
('platform_format', 'line', 'Maximum 3 sentences total.'),
('platform_format', 'line', 'One clear action per message — do not combine multiple CTAs.'),
('platform_format', 'line', 'End with exactly one link or one DM CTA (e.g., "Reply LINE: TEVOX").'),
('platform_format', 'line', 'Write in Thai. Keep it conversational and brief.'),
('platform_format', 'line', 'No hashtags on LINE OA.'),

-- ─────────────────────────────────────────────
-- Platform: Instagram
-- ─────────────────────────────────────────────
('platform_format', 'instagram', 'Write as an Instagram caption, not a script.'),
('platform_format', 'instagram', 'Use a before/after or problem/solution framing.'),
('platform_format', 'instagram', 'Include product specs inline (SKU, material, weight, price).'),
('platform_format', 'instagram', 'End with 3–5 relevant hashtags in Thai and English.'),
('platform_format', 'instagram', 'Keep the body concise — 4–6 lines before the hashtag block.');
