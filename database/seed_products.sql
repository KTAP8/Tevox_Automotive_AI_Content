-- Tevox Automotive — Product Seed Data
-- SKU format: TVX-{MODEL}-{TYPE}-{NUMBER}
-- Type codes: FL = Front Lip, RD = Rear Diffuser, SS = Side Skirt, SP = Spoiler
-- Prices in Thai Baht (THB)

INSERT INTO products (sku, name, model, type_code, material, weight_kg, price_thb, description) VALUES

-- IM Motors IM6
('TVX-IM6-FL-001', 'IM6 Carbon Front Lip V1', 'IM6', 'FL', '2x2 Twill Carbon Fiber', 1.80, 12900.00,
 'Bolt-on front lip for IM6. Adds 18mm ground clearance reduction. No cutting required. Includes all mounting hardware.'),

('TVX-IM6-RD-001', 'IM6 Carbon Rear Diffuser', 'IM6', 'RD', '2x2 Twill Carbon Fiber', 2.10, 15900.00,
 'Three-fin rear diffuser for IM6. Replaces OEM undertray section. Improves rear aero balance at highway speed.'),

('TVX-IM6-SS-001', 'IM6 Side Skirt Extension Set', 'IM6', 'SS', 'PP + ABS Composite', 2.40, 9900.00,
 'Left + right side skirt extensions for IM6. Adhesive + bolt mount. UV-stable matte black finish.'),

('TVX-IM6-SP-001', 'IM6 Trunk Spoiler', 'IM6', 'SP', 'ABS with Carbon Vinyl', 1.20, 7900.00,
 'Lip-style trunk spoiler for IM6. 3M tape mount. Pre-drilled for optional bolt reinforcement.'),

-- BYD Atto 3
('TVX-ATTO3-FL-001', 'Atto 3 Carbon Front Lip V1', 'ATTO3', 'FL', '2x2 Twill Carbon Fiber', 1.60, 11900.00,
 'Front lip for BYD Atto 3. 15mm ground reduction. Designed around OEM bumper sensors — no sensor relocation needed.'),

('TVX-ATTO3-RD-001', 'Atto 3 Rear Diffuser', 'ATTO3', 'RD', 'Dry Carbon Fiber', 1.90, 14900.00,
 'Single-piece rear diffuser for Atto 3. Clips into existing OEM mounting points. Dry carbon finish.'),

('TVX-ATTO3-SS-001', 'Atto 3 Side Skirt Set', 'ATTO3', 'SS', 'PP Plastic', 2.20, 8500.00,
 'OEM-style side skirt extensions for Atto 3. Gloss black. Includes left and right with 3M adhesive tape pre-applied.'),

-- MG4 Electric
('TVX-MG4-FL-001', 'MG4 Carbon Front Lip V1', 'MG4', 'FL', '2x2 Twill Carbon Fiber', 1.70, 11500.00,
 'Front lip for MG4 EV. Fits 2022–2024 standard bumper. 16mm drop. Bolt-on with supplied M6 hardware.'),

('TVX-MG4-SP-001', 'MG4 Roof Spoiler', 'MG4', 'SP', 'ABS', 0.90, 6900.00,
 'Roof-line spoiler for MG4 hatchback. Matte black. 3M VHB tape mount. No drilling required.'),

-- Neta V
('TVX-NETAV-FL-001', 'Neta V Front Lip', 'NETAV', 'FL', 'PP + Fiberglass', 1.50, 8900.00,
 'Front lip for Neta V. Fiberglass-reinforced PP. Matte black. Designed to clear OEM parking sensors.');
