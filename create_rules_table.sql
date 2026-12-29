USE warehouse_data_quality;

CREATE TABLE data_quality_rules (
    rule_id INT AUTO_INCREMENT PRIMARY KEY,
    rule_code VARCHAR(20) NOT NULL UNIQUE,
    rule_name VARCHAR(100) NOT NULL,
    rule_category VARCHAR(50) NOT NULL,
    rule_description TEXT,
    severity VARCHAR(20) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DESCRIBE data_quality_rules;

INSERT INTO data_quality_rules
(rule_code, rule_name, rule_category, rule_description, severity)
VALUES
('DQ001', 'Duplicate SKU Check', 'Uniqueness',
 'SKU_ID must be unique.', 'High'),

('DQ002', 'Supplier Consistency', 'Consistency',
 'Each Supplier_ID must map to one Supplier_Name.', 'Medium'),

('DQ003', 'Warehouse Consistency', 'Consistency',
 'Each Warehouse_ID must map to one Warehouse_Location.', 'Medium'),

('DQ004', 'Negative Quantity Check', 'Validity',
 'Inventory quantity fields must not contain negative values.', 'High'),

('DQ005', 'Expiry Date Validation', 'Validity',
 'Expiry_Date must not be earlier than Received_Date.', 'High');
 
 SELECT * FROM data_quality_rules;
 
 INSERT INTO data_quality_rules
(rule_code, rule_name, rule_category, rule_description, severity)
VALUES
('DQ006', 'Audit Date Validation', 'Validity',
 'Audit_Date earlier than Received_Date requires investigation.', 'Medium'),

('DQ007', 'Reserved and Committed Quantity Check', 'Consistency',
 'Reserved and Committed quantities must be reviewed against On Hand quantity and business definitions.', 'High'),

('DQ008', 'Damaged Quantity Check', 'Consistency',
 'Damaged quantity must be reviewed against On Hand quantity.', 'Medium'),

('DQ009', 'Inventory Value Validation', 'Accuracy',
 'Total_Inventory_Value_USD should equal Quantity_On_Hand multiplied by Unit_Cost_USD.', 'Critical'),

('DQ010', 'Percentage Range Validation', 'Validity',
 'Percentage fields must remain within their defined valid ranges.', 'Medium'),

('DQ011', 'Inventory Status Validation', 'Validity',
 'Inventory_Status must contain an approved status value.', 'Low'),

('DQ012', 'FIFO FEFO Validation', 'Validity',
 'FIFO_FEFO must contain an approved inventory rotation method.', 'Low');
 
 SELECT
    rule_code,
    rule_name,
    rule_category,
    severity,
    is_active
FROM data_quality_rules
ORDER BY rule_id;