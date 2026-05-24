INSERT INTO suppliers (supplier_id, farm_name, region, contact_person, phone)
VALUES
(1, 'Karoo Lamb Estate', 'Northern Cape', 'John Daniels', '0812345678'),
(2, 'Desert Rose Orchards', 'Northern Cape', 'Sarah Jacobs', '0823456789'),
(3, 'Grootfontein Wool', 'Eastern Cape', 'Peter Smith', '0834567890'),
(4, 'Mountain View Vineyards', 'Western Cape', 'Lerato Mokoena', '0845678901'),
(5, 'Valley Olive Farm', 'Western Cape', 'Nomsa Khumalo', '0856789012');

INSERT INTO orders (order_id, supplier_id, order_date, product_name, quantity, total_price)
VALUES
(1, 1, '2025-10-05', 'Organic Lamb', 40, 5200.00),
(2, 2, '2025-10-12', 'Fresh Apples', 80, 8000.00),
(3, 4, '2025-10-15', 'Organic Grapes', 120, 12000.00),
(4, 3, '2025-10-20', 'Wool Bales', 30, 3500.00),
(5, 5, '2025-11-02', 'Olive Oil', 60, 9500.00),
(6, 1, '2025-11-05', 'Organic Lamb', 55, 6400.00),
(7, 2, '2025-11-10', 'Fresh Apples', 70, 7200.00),
(8, 3, '2025-11-15', 'Wool Bales', 85, 8800.00),
(9, 4, '2025-11-20', 'Organic Grapes', 150, 9600.00),
(10, 5, '2025-12-01', 'Olive Oil', 75, 11000.00);

INSERT INTO Sales_Targets (region, quarter, target_amount)
VALUES
('Western Cape', '2025Q4', 50000.00),
('Eastern Cape', '2025Q4', 30000.00),
('Northern Cape', '2025Q4', 40000.00);

INSERT INTO Certifications (certification_id, supplier_id, certification_name, issue_date, expiry_date)
VALUES
(1, 1, 'Organic Farming SA', '2025-01-01', '2027-01-01'),
(2, 2, 'Fresh Produce Export', '2025-02-15', '2027-02-15'),
(3, 3, 'Wool Quality Assurance', '2025-03-10', '2027-03-10');

INSERT INTO Harvest_Log (harvest_id, supplier_id, harvest_date, crop_type, quantity_harvested)
VALUES
(1, 1, '2025-10-01', 'Lamb', 150.00),
(2, 2, '2025-10-05', 'Apples', 500.00),
(3, 3, '2025-10-12', 'Wool', 350.00),
(4, 4, '2025-11-01', 'Grapes', 800.00),
(5, 5, '2025-11-08', 'Olives', 600.00);