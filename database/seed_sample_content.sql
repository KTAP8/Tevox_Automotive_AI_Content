-- Tevox Automotive — Sample Content Seed Data
-- Provides example approved drafts for demo and RAG reference
-- Requires schema.sql and seed_products.sql to be run first

-- Create a demo session
INSERT INTO sessions (id) VALUES
  ('00000000-0000-0000-0000-000000000001');

-- ─────────────────────────────────────────────
-- Draft 1: IM6 Front Lip — approved
-- ─────────────────────────────────────────────
WITH product AS (SELECT id FROM products WHERE sku = 'TVX-IM6-FL-001')
INSERT INTO content_drafts (
  id, session_id, product_id,
  tiktok, facebook, line, instagram,
  compliance_score, flagged_issues, status
)
SELECT
  '00000000-0000-0000-0000-000000000010',
  '00000000-0000-0000-0000-000000000001',
  product.id,

  -- TikTok script
  '[Hook] ลิปหน้า IM6 ลดได้ 18mm โดยไม่ต้องตัดบัมเปอร์เลย
[ปัญหา] ส่วนใหญ่ลิปตลาดต้องเจาะหรือตัดเพิ่ม ทำให้หลายคนไม่กล้าติด
[สินค้า] TVX-IM6-FL-001 ทำจาก 2x2 Twill Carbon Fiber หนัก 1.8 กิโล ราคา ฿12,900 มาพร้อม hardware ครบ bolt-on 100%
[CTA] สนใจ DM มาได้เลย หรือกด link ใน bio ดูสเปกเต็มๆ ครับ',

  -- Facebook post
  'ลิปหน้า IM6 ที่ทำมาให้ bolt-on จริงๆ ไม่ต้องตัด ไม่ต้องเจาะ

TVX-IM6-FL-001 | 2x2 Twill Carbon Fiber | 1.8 กก. | ฿12,900
ลด ground clearance 18mm มาพร้อม mounting hardware ครบชุด ติดตั้งได้เองในโรงรถ

ใครเคยติดลิปแล้วต้องเสียเวลาแก้ไขบ้าง? อยากรู้ว่าปัญหาหลักคืออะไรครับ',

  -- LINE OA message
  'ลิปหน้า IM6 (TVX-IM6-FL-001) Carbon Fiber 1.8 กก. ราคา ฿12,900 bolt-on ไม่ต้องตัดบัมเปอร์ สนใจ Reply: TEVOX',

  -- Instagram caption
  'ลิป IM6 ที่ออกแบบมาให้ติดได้จริง ไม่ใช่แค่ดูดี

TVX-IM6-FL-001
วัสดุ: 2x2 Twill Carbon Fiber
น้ำหนัก: 1.8 กก.
ราคา: ฿12,900
ลด ground clearance: 18mm | Bolt-on 100%

#tevoxautomotive #IM6 #carbonfiber #EVthailand #แต่งรถไฟฟ้า',

  92, '[]', 'approved'
FROM product;

-- Log the approval action for Draft 1
INSERT INTO content_log (draft_id, action, notes) VALUES
  ('00000000-0000-0000-0000-000000000010', 'approve', 'Demo seed — used as reference example for RAG.');

-- ─────────────────────────────────────────────
-- Draft 2: Atto 3 Rear Diffuser — approved
-- ─────────────────────────────────────────────
WITH product AS (SELECT id FROM products WHERE sku = 'TVX-ATTO3-RD-001')
INSERT INTO content_drafts (
  id, session_id, product_id,
  tiktok, facebook, line, instagram,
  compliance_score, flagged_issues, status
)
SELECT
  '00000000-0000-0000-0000-000000000011',
  '00000000-0000-0000-0000-000000000001',
  product.id,

  -- TikTok script
  '[Hook] ดิฟฟิวเซอร์ Atto 3 ที่ยึดเข้า OEM mounting point เดิมเลย ไม่ต้องดัดแปลงอะไร
[ปัญหา] ดิฟฟิวเซอร์ทั่วไปมักต้องเจาะจุดยึดเพิ่ม ทำให้ติดตั้งยากและเสี่ยงโครงสร้าง
[สินค้า] TVX-ATTO3-RD-001 Dry Carbon Fiber 1.9 กก. ราคา ฿14,900 clip เข้า OEM point ได้เลย
[CTA] ดูรายละเอียดเพิ่มเติมได้ที่ link ใน bio ครับ',

  -- Facebook post
  'ดิฟฟิวเซอร์ Atto 3 แบบ dry carbon ที่ clip เข้า OEM mounting point เดิมได้เลย

TVX-ATTO3-RD-001 | Dry Carbon Fiber | 1.9 กก. | ฿14,900
ไม่ต้องดัดแปลงจุดยึด ไม่ต้องเจาะเพิ่ม ถอดออกก็ได้ถ้าเปลี่ยนใจ

ใครใช้ Atto 3 อยู่บ้าง เคยลองแต่งด้านล่างแล้วไหมครับ?',

  -- LINE OA message
  'ดิฟฟิวเซอร์ Atto 3 (TVX-ATTO3-RD-001) Dry Carbon 1.9 กก. ฿14,900 clip-on OEM points ไม่ต้องเจาะ สนใจ Reply: TEVOX',

  -- Instagram caption
  'Dry carbon ที่ออกแบบมาให้พอดีกับ Atto 3 ทุกจุด

TVX-ATTO3-RD-001
วัสดุ: Dry Carbon Fiber
น้ำหนัก: 1.9 กก.
ราคา: ฿14,900
ยึดเข้า OEM mounting point | ไม่ต้องดัดแปลง

#tevoxautomotive #BYDAtto3 #drycarbon #EVthailand #แต่งรถไฟฟ้า',

  95, '[]', 'approved'
FROM product;

-- Log the approval action for Draft 2
INSERT INTO content_log (draft_id, action, notes) VALUES
  ('00000000-0000-0000-0000-000000000011', 'approve', 'Demo seed — used as reference example for RAG.');
