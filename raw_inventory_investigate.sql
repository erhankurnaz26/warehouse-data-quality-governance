DELIMITER //

CREATE PROCEDURE sp_get_data_quality_summary()
BEGIN
    SELECT *
    FROM vw_data_quality_summary;
END //

DELIMITER ;

CALL sp_get_data_quality_summary();