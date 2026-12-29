USE warehouse_data_quality;

CREATE TABLE data_quality_results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    rule_id INT NOT NULL,
    execution_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_records INT NOT NULL,
    failed_records INT NOT NULL,
    result_status VARCHAR(20) NOT NULL,
    quality_score DECIMAL(5,2),
    result_details TEXT,

    CONSTRAINT fk_quality_rule
        FOREIGN KEY (rule_id)
        REFERENCES data_quality_rules(rule_id)
);
 
 DESCRIBE data_quality_results;
 
 ALTER TABLE data_quality_results
RENAME COLUMN failed_records TO affected_records;

 DESCRIBE data_quality_results;
 
 USE warehouse_data_quality;

INSERT INTO data_quality_results
(rule_id, total_records, affected_records, result_status, quality_score, result_details)
VALUES

(1, 999, 0, 'PASS', 100.00,
 'No duplicate SKU_ID records found.'),

(2, 999, 0, 'PASS', 100.00,
 'Each Supplier_ID maps to one Supplier_Name.'),

(3, 999, 0, 'PASS', 100.00,
 'Each Warehouse_ID maps to one Warehouse_Location.'),

(4, 999, 0, 'PASS', 100.00,
 'No negative inventory quantities found.'),

(5, 999, 0, 'PASS', 100.00,
 'No expiry dates earlier than received dates.'),

(6, 999, 250, 'INVESTIGATE', NULL,
 '250 records have Audit_Date earlier than Received_Date. Business context requires investigation.'),

(7, 999, 28, 'INVESTIGATE', NULL,
 '28 records have Reserved plus Committed quantities exceeding On Hand. Business definitions require confirmation.'),

(8, 999, 5, 'INVESTIGATE', NULL,
 '5 records have Damaged_Qty greater than Quantity_On_Hand. Further investigation required.'),

(9, 999, 960, 'REMEDIATION REQUIRED', 3.90,
 '960 records have inventory values inconsistent with Quantity_On_Hand multiplied by Unit_Cost_USD.'),

(10, 999, 0, 'PASS', 100.00,
 'Supplier_OnTime_Pct and Demand_Forecast_Accuracy_Pct are within the 0 to 1 range.'),

(11, 999, 0, 'PASS', 100.00,
 'Only recognised Inventory_Status values were identified.'),

(12, 999, 0, 'PASS', 100.00,
 'Only FIFO and FEFO values were identified.');
 
 SELECT
    result_id,
    rule_id,
    total_records,
    affected_records,
    result_status,
    quality_score
FROM data_quality_results
ORDER BY rule_id;


SELECT
    result_status,
    COUNT(*) AS rule_count
FROM data_quality_results
GROUP BY result_status;