/*
===============================================================================
DDL Script: Create Bronze Tables
===============================================================================
Script Purpose:
    This script creates tables in the 'bronze' schema, dropping existing tables
    if they already exist.

    Run this script to re-define the DDL structure of Bronze tables.
===============================================================================
*/

-- Select the DataWarehouse database
CREATE DATABASE IF NOT EXISTS DataWarehouse;
USE DataWarehouse;

-- Create Bronze schema
CREATE SCHEMA IF NOT EXISTS bronze;

-- =========================================================
-- CRM TABLES
-- =========================================================

-- Drop and recreate CRM Customer Information table
DROP TABLE IF EXISTS bronze.crm_cust_info;

CREATE TABLE bronze.crm_cust_info (
    cst_id              INT,
    cst_key             VARCHAR(50),
    cst_firstname       VARCHAR(50),
    cst_lastname        VARCHAR(50),
    cst_marital_status  VARCHAR(50),
    cst_gndr            VARCHAR(50),
    cst_create_date     DATE
) CHARACTER SET utf8mb4;


-- Drop and recreate CRM Product Information table
DROP TABLE IF EXISTS bronze.crm_prd_info;

CREATE TABLE bronze.crm_prd_info (
    prd_id       INT,
    prd_key      VARCHAR(50),
    prd_nm       VARCHAR(50),
    prd_cost     INT,
    prd_line     VARCHAR(50),
    prd_start_dt DATETIME,
    prd_end_dt   DATETIME
) CHARACTER SET utf8mb4;


-- Drop and recreate CRM Sales Details table
DROP TABLE IF EXISTS bronze.crm_sales_details;

CREATE TABLE bronze.crm_sales_details (
    sls_ord_num  VARCHAR(50),
    sls_prd_key  VARCHAR(50),
    sls_cust_id  INT,
    sls_order_dt INT,
    sls_ship_dt  INT,
    sls_due_dt   INT,
    sls_sales    INT,
    sls_quantity INT,
    sls_price    INT
) CHARACTER SET utf8mb4;


-- =========================================================
-- ERP TABLES
-- =========================================================

-- Drop and recreate ERP Location Information table
DROP TABLE IF EXISTS bronze.erp_loc_a101;

CREATE TABLE bronze.erp_loc_a101 (
    cid    VARCHAR(50),
    cntry  VARCHAR(50)
) CHARACTER SET utf8mb4;


-- Drop and recreate ERP Customer Information table
DROP TABLE IF EXISTS bronze.erp_cust_az12;

CREATE TABLE bronze.erp_cust_az12 (
    cid    VARCHAR(50),
    bdate  DATE,
    gen    VARCHAR(50)
) CHARACTER SET utf8mb4;


-- Drop and recreate ERP Product Category Information table
DROP TABLE IF EXISTS bronze.erp_px_cat_g1v2;

CREATE TABLE bronze.erp_px_cat_g1v2 (
    id           VARCHAR(50),
    cat          VARCHAR(50),
    subcat       VARCHAR(50),
    maintenance  VARCHAR(50)
) CHARACTER SET utf8mb4;


-- =========================================================
-- VALIDATION
-- =========================================================

-- Display all tables in the Bronze schema
SHOW TABLES FROM bronze;
