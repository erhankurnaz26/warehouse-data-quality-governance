USE warehouse_data_quality;

CREATE VIEW vw_data_quality_summary AS
SELECT
    r.rule_code,
    r.rule_name,
    r.rule_category,
    r.severity,
    res.execution_date,
    res.total_records,
    res.affected_records,
    res.result_status,
    res.quality_score,
    res.result_details
FROM data_quality_rules r
INNER JOIN data_quality_results res
    ON r.rule_id = res.rule_id;
    
    SELECT * FROM vw_data_quality_summary;
    
    
    
    