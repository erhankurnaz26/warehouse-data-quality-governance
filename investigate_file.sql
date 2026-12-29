SELECT
    SKU_ID,
    COUNT(*) AS record_count
FROM raw_inventory
GROUP BY SKU_ID
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS total_records,
    SUM(SKU_ID IS NULL) AS missing_sku,
    SUM(Supplier_ID IS NULL) AS missing_supplier,
    SUM(Warehouse_ID IS NULL) AS missing_warehouse,
    SUM(Category IS NULL) AS missing_category,
    SUM(Expiry_Date IS NULL) AS missing_expiry_date
FROM raw_inventory;

SELECT * FROM raw_inventory;

SELECT
   DISTINCT Supplier_Name 
FROM raw_inventory;

SELECT COUNT(DISTINCT Supplier_ID)
FROM raw_inventory;

SELECT
    Supplier_ID,
    COUNT(DISTINCT Supplier_Name) AS supplier_name_count
FROM raw_inventory
GROUP BY Supplier_ID
HAVING COUNT(DISTINCT Supplier_Name) > 1;

SELECT Supplier_ID , Supplier_Name from raw_inventory
ORDER BY Supplier_ID;

SELECT DISTINCT Warehouse_Location from raw_inventory;

SELECT
    Warehouse_ID,
    COUNT(DISTINCT Warehouse_Location) AS location_count
FROM raw_inventory
GROUP BY Warehouse_ID
HAVING COUNT(DISTINCT Warehouse_Location) > 1;


 SELECT  Supplier_Name, COUNT(DISTINCT SKU_Name) as product
 FROM raw_inventory
 GROUP BY Supplier_Name
 ORDER BY product;
 
 
 SELECT *
FROM raw_inventory
WHERE Expiry_Date < Received_Date;

SELECT *
FROM raw_inventory
WHERE Last_Purchase_Date > Received_Date;

SELECT *
FROM raw_inventory
WHERE Audit_Date < Received_Date;

SELECT
    COUNT(*) AS suspicious_records,
    MIN(DATEDIFF(Received_Date, Audit_Date)) AS min_days_difference,
    MAX(DATEDIFF(Received_Date, Audit_Date)) AS max_days_difference,
    ROUND(AVG(DATEDIFF(Received_Date, Audit_Date)), 2) AS avg_days_difference
FROM raw_inventory
WHERE Audit_Date < Received_Date;


SELECT SKU_ID,SKU_Name,Warehouse_ID,Received_Date,Audit_Date,
DATEDIFF(Received_Date, Audit_Date) AS days_difference FROM raw_inventory
WHERE Audit_Date < Received_Date
ORDER BY days_difference DESC;

-- Audit Date vs Received Date
-- 250 records found where Audit_Date is earlier than Received_Date.
-- This may indicate a date inconsistency.
-- Further investigation is required before making corrections.

SELECT *
FROM raw_inventory
WHERE Quantity_On_Hand < 0
   OR Quantity_Reserved < 0
   OR Quantity_Committed < 0
   OR Damaged_Qty < 0
   OR Returns_Qty < 0;   
   
   -- Quantity Validation
-- No negative values found in inventory quantity fields.
-- All quantity checks passed successfully.



-- Inventory Quantity Consistency
-- Check whether reserved and committed quantities exceed available stock.

SELECT *
FROM raw_inventory
WHERE Quantity_Reserved + Quantity_Committed > Quantity_On_Hand;

SELECT
    Quantity_On_Hand,
    COUNT(*) AS record_count
FROM raw_inventory
GROUP BY Quantity_On_Hand
ORDER BY Quantity_On_Hand;

SELECT
    SKU_ID,
    Quantity_On_Hand,
    Quantity_Reserved,
    Quantity_Committed
FROM raw_inventory
ORDER BY record_id
LIMIT 15;
   
   SELECT
    SKU_ID,
    Quantity_On_Hand,
    Quantity_Reserved,
    Quantity_Committed,
    (Quantity_Reserved + Quantity_Committed) AS total_allocated
FROM raw_inventory
WHERE Quantity_Reserved + Quantity_Committed > Quantity_On_Hand
ORDER BY Quantity_On_Hand;

SELECT
    SKU_ID,
    Quantity_On_Hand,
    Quantity_Reserved,
    Quantity_Committed,
    (Quantity_Reserved + Quantity_Committed) AS total_allocated
FROM raw_inventory
WHERE Quantity_Reserved + Quantity_Committed > Quantity_On_Hand
ORDER BY Quantity_On_Hand;
--- Current status: NEEDS INVESTIGATION


-- Damaged Quantity Validation
-- Check whether damaged quantity exceeds on-hand quantity.

SELECT *
FROM raw_inventory
WHERE Damaged_Qty > Quantity_On_Hand;

-- Damaged Quantity Validation
-- 5 records found where Damaged_Qty exceeds Quantity_On_Hand.
-- Further investigation is required.

SELECT
    SKU_ID,
    Quantity_On_Hand,
    Unit_Cost_USD,
    Total_Inventory_Value_USD,
    (Quantity_On_Hand * Unit_Cost_USD) AS calculated_value
FROM raw_inventory
WHERE ABS(
    Total_Inventory_Value_USD -
    (Quantity_On_Hand * Unit_Cost_USD)
) > 0.01;

SELECT
    SKU_ID,
    Quantity_On_Hand,
    Unit_Cost_USD,
    Last_Purchase_Price_USD,
    Total_Inventory_Value_USD,

    ROUND(Quantity_On_Hand * Unit_Cost_USD, 2)
        AS unit_cost_calculation,

    ROUND(Quantity_On_Hand * Last_Purchase_Price_USD, 2)
        AS purchase_price_calculation

FROM raw_inventory
WHERE SKU_ID = 'SKU0969';

SELECT
    COUNT(*) AS total_records,

    SUM(
        CASE WHEN ABS(
            Total_Inventory_Value_USD -
            (Quantity_On_Hand * Unit_Cost_USD)
        ) <= 0.01 THEN 1 ELSE 0 END
    ) AS unit_cost_matches,

    SUM(
        CASE WHEN ABS(
            Total_Inventory_Value_USD -
            (Quantity_On_Hand * Last_Purchase_Price_USD)
        ) <= 0.01 THEN 1 ELSE 0 END
    ) AS purchase_price_matches

FROM raw_inventory;

SELECT * FROM raw_inventory;

SELECT *
FROM raw_inventory
WHERE Supplier_OnTime_Pct < 0
   OR Supplier_OnTime_Pct > 1
   OR Demand_Forecast_Accuracy_Pct < 0
   OR Demand_Forecast_Accuracy_Pct > 1;

SELECT
    MIN(Supplier_OnTime_Pct) AS min_supplier_pct,
    MAX(Supplier_OnTime_Pct) AS max_supplier_pct,
    MIN(Demand_Forecast_Accuracy_Pct) AS min_forecast_pct,
    MAX(Demand_Forecast_Accuracy_Pct) AS max_forecast_pct
FROM raw_inventory;

-- Percentage Field Validation
-- Supplier_OnTime_Pct and Demand_Forecast_Accuracy_Pct
-- are stored as decimal values between 0 and 1.
-- Supplier_OnTime_Pct range: 0.70 - 0.99
-- Demand_Forecast_Accuracy_Pct range: 0.60 - 0.98
-- Both fields passed the percentage range validation.
-- Note: Multiply by 100 when displaying these values as percentages.


SELECT
    MIN(Audit_Variance_Pct) AS min_audit_variance,
    MAX(Audit_Variance_Pct) AS max_audit_variance
FROM raw_inventory;


SELECT *
FROM raw_inventory
WHERE Audit_Variance_Pct = -0.10;

-- Audit Variance Validation
-- Observed minimum value: -10
-- Observed maximum value: +10
-- Negative values may indicate stock shortages.
-- Positive values may indicate stock surpluses.
-- Values are not classified as errors based on sign alone.
-- Business definition should be confirmed before setting thresholds.

SELECT DISTINCT Inventory_Status
FROM raw_inventory;
-- All observed values are recognised inventory status categories.
-- Result: PASS.

SELECT DISTINCT FIFO_FEFO
FROM raw_inventory;

 FIFO: First In, First Out.
-- FEFO: First Expired, First Out.
-- Both values represent valid inventory rotation methods.
-- Only FIFO and FEFO values were identified.
-- Result: PASS.

DESCRIBE raw_inventory;

