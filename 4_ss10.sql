CREATE DATABASE Pharmacy_DB;
USE Pharmacy_DB;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol', 'B001', '2026-06-01', 100),
('Paracetamol', 'B002', '2025-12-01', 150),
('Aspirin', 'B003', '2025-10-10', 200),
('Amoxicillin', 'B004', '2026-01-15', 120),
('Paracetamol Extra', 'B005', '2025-09-01', 90);

SET profiling = 1;

SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';

EXPLAIN SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';

CREATE INDEX idx_drug ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry ON Pharmacy_Inventory(Expiry_Date);

SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';

EXPLAIN SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';

DROP INDEX idx_drug ON Pharmacy_Inventory;
DROP INDEX idx_expiry ON Pharmacy_Inventory;

CREATE INDEX idx_drug_expiry 
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';

EXPLAIN SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';

SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%para%';

EXPLAIN SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%para%';

SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'para%';

EXPLAIN SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'para%';

ALTER TABLE Pharmacy_Inventory ADD FULLTEXT(Drug_Name);

SELECT * 
FROM Pharmacy_Inventory
WHERE MATCH(Drug_Name) AGAINST('para');