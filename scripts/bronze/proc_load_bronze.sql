-- execute the stored procedure, in our implementation it only truncates and
-- prepares the six Bronze tables. 

-- The CSV imports must still be executed separately using LOAD DATA LOCAL INFILE.

-- RUN by using command :
CALL bronze.load_bronze();
-------------------------------------------


-- Stored Procedure

/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This script prepares and loads data into the Bronze layer from CSV files.

    MySQL implementation:
    1. Stored procedure truncates the Bronze tables.
    2. LOAD DATA LOCAL INFILE loads the CSV files outside the procedure.
    3. Displays loading messages and execution durations.
    4. Displays row counts after loading.

IMPORTANT:
    MySQL does not permit LOAD DATA INFILE inside stored procedures.
    Therefore, the six LOAD DATA statements must remain outside the procedure.

===============================================================================
*/

-- =========================================================
-- STEP 1: ENABLE LOCAL INFILE
-- =========================================================

SET GLOBAL local_infile = 1;

SHOW GLOBAL VARIABLES LIKE 'local_infile';


-- =========================================================
-- STEP 2: CREATE STORED PROCEDURE
-- =========================================================

DROP PROCEDURE IF EXISTS bronze.load_bronze;

DELIMITER //

CREATE PROCEDURE bronze.load_bronze()
BEGIN

    DECLARE v_start_time DATETIME(6);
    DECLARE v_end_time DATETIME(6);
    DECLARE v_error_message TEXT;

    -- Error handler
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_error_message = MESSAGE_TEXT;

        SELECT
            'ERROR OCCURRED DURING BRONZE TABLE PREPARATION' AS Message,
            v_error_message AS Error_Message;
    END;

    SET v_start_time = NOW(6);

    SELECT '============================================' AS Message;
    SELECT 'Preparing Bronze Layer' AS Message;
    SELECT '============================================' AS Message;

    -- -----------------------------------------------------
    -- CRM TABLES
    -- -----------------------------------------------------

    SELECT '--------------------------------------------' AS Message;
    SELECT 'Preparing CRM Tables' AS Message;
    SELECT '--------------------------------------------' AS Message;

    SELECT 'Truncating: bronze.crm_cust_info' AS Message;
    TRUNCATE TABLE bronze.crm_cust_info;

    SELECT 'Truncating: bronze.crm_prd_info' AS Message;
    TRUNCATE TABLE bronze.crm_prd_info;

    SELECT 'Truncating: bronze.crm_sales_details' AS Message;
    TRUNCATE TABLE bronze.crm_sales_details;


    -- -----------------------------------------------------
    -- ERP TABLES
    -- -----------------------------------------------------

    SELECT '--------------------------------------------' AS Message;
    SELECT 'Preparing ERP Tables' AS Message;
    SELECT '--------------------------------------------' AS Message;

    SELECT 'Truncating: bronze.erp_loc_a101' AS Message;
    TRUNCATE TABLE bronze.erp_loc_a101;

    SELECT 'Truncating: bronze.erp_cust_az12' AS Message;
    TRUNCATE TABLE bronze.erp_cust_az12;

    SELECT 'Truncating: bronze.erp_px_cat_g1v2' AS Message;
    TRUNCATE TABLE bronze.erp_px_cat_g1v2;


    SET v_end_time = NOW(6);

    SELECT
        'Bronze tables prepared successfully' AS Message,
        ROUND(
            TIMESTAMPDIFF(MICROSECOND, v_start_time, v_end_time) / 1000000,
            3
        ) AS Preparation_Duration_Seconds;

END //

DELIMITER ;


-- =========================================================
-- STEP 3: EXECUTE STORED PROCEDURE
-- =========================================================

CALL bronze.load_bronze();


-- =========================================================
-- STEP 4: LOAD CRM CSV FILES
-- =========================================================

SELECT '============================================' AS Message;
SELECT 'Loading CRM Tables' AS Message;
SELECT '============================================' AS Message;


-- CRM Customer Information

SET @start_time = NOW(6);

LOAD DATA LOCAL INFILE
'/Users/pushpaneupane/Desktop/sql-data-warehouse-project/source_crm/cust_info.csv'
INTO TABLE bronze.crm_cust_info
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT
    'crm_cust_info loaded' AS Message,
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3)
    AS Load_Duration_Seconds;


-- CRM Product Information

SET @start_time = NOW(6);

LOAD DATA LOCAL INFILE
'/Users/pushpaneupane/Desktop/sql-data-warehouse-project/source_crm/prd_info.csv'
INTO TABLE bronze.crm_prd_info
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT
    'crm_prd_info loaded' AS Message,
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3)
    AS Load_Duration_Seconds;


-- CRM Sales Details

SET @start_time = NOW(6);

LOAD DATA LOCAL INFILE
'/Users/pushpaneupane/Desktop/sql-data-warehouse-project/source_crm/sales_details.csv'
INTO TABLE bronze.crm_sales_details
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT
    'crm_sales_details loaded' AS Message,
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3)
    AS Load_Duration_Seconds;


-- =========================================================
-- STEP 5: LOAD ERP CSV FILES
-- =========================================================

SELECT '============================================' AS Message;
SELECT 'Loading ERP Tables' AS Message;
SELECT '============================================' AS Message;


-- ERP Location Information

SET @start_time = NOW(6);

LOAD DATA LOCAL INFILE
'/Users/pushpaneupane/Desktop/sql-data-warehouse-project/source_erp/LOC_A101.csv'
INTO TABLE bronze.erp_loc_a101
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT
    'erp_loc_a101 loaded' AS Message,
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3)
    AS Load_Duration_Seconds;


-- ERP Customer Information

SET @start_time = NOW(6);

LOAD DATA LOCAL INFILE
'/Users/pushpaneupane/Desktop/sql-data-warehouse-project/source_erp/CUST_AZ12.csv'
INTO TABLE bronze.erp_cust_az12
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT
    'erp_cust_az12 loaded' AS Message,
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3)
    AS Load_Duration_Seconds;


-- ERP Product Category Information

SET @start_time = NOW(6);

LOAD DATA LOCAL INFILE
'/Users/pushpaneupane/Desktop/sql-data-warehouse-project/source_erp/PX_CAT_G1V2.csv'
INTO TABLE bronze.erp_px_cat_g1v2
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT
    'erp_px_cat_g1v2 loaded' AS Message,
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3)
    AS Load_Duration_Seconds;


-- =========================================================
-- STEP 6: VERIFY LOADED DATA
-- =========================================================

SELECT '============================================' AS Message;
SELECT 'Bronze Layer Loading Completed' AS Message;
SELECT '============================================' AS Message;

SELECT 'CRM Customer Information' AS Table_Name, COUNT(*) AS Total_Records
FROM bronze.crm_cust_info

UNION ALL

SELECT 'CRM Product Information', COUNT(*)
FROM bronze.crm_prd_info

UNION ALL

SELECT 'CRM Sales Details', COUNT(*)
FROM bronze.crm_sales_details

UNION ALL

SELECT 'ERP Location Information', COUNT(*)
FROM bronze.erp_loc_a101

UNION ALL

SELECT 'ERP Customer Information', COUNT(*)
FROM bronze.erp_cust_az12

UNION ALL

SELECT 'ERP Product Category Information', COUNT(*)
FROM bronze.erp_px_cat_g1v2;


-- --------------------------------------------------------------------------------
-- READ the tabular data
SELECT * FROM bronze.crm_cust_info;

-- Count the rows inside this table
SELECT COUNT(*) as total_records FROM bronze.crm_cust_info;
-- --------------------------------------------------------------------










