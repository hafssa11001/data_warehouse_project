/*
==================================================================================================
Script DDL : Création des tables Bronze
==================================================================================================
Objectif du script :
    Ce script crée les tables dans le schéma 'bronze', en supprimant les tables
    existantes si elles sont déjà présentes.
    Exécutez ce script pour redéfinir la structure DDL des tables de la couche Bronze.
==================================================================================================
*/

USE DataWarehouse;
GO

-- 1. NETTOYAGE COMPLET
DROP TABLE IF EXISTS bronze.crm_cust_info;
DROP TABLE IF EXISTS bronze.crm_prd_info;
DROP TABLE IF EXISTS bronze.crm_sales_details;
DROP TABLE IF EXISTS bronze.erp_cust_az12;
DROP TABLE IF EXISTS bronze.erp_loc_a101;
DROP TABLE IF EXISTS bronze.erp_px_cat_g1v2;
GO

-- 2. CRÉATION SOURCE CRM
CREATE TABLE bronze.crm_cust_info (
    cst_id             INT,
    cst_key            NVARCHAR(50),
    cst_firstname      NVARCHAR(50),
    cst_lastname       NVARCHAR(50),
    cst_marital_status NVARCHAR(50),
    cst_gndr           NVARCHAR(50),
    cst_create_date    DATE
);

CREATE TABLE bronze.crm_prd_info (
    prd_id       INT,
    prd_key      NVARCHAR(50),
    prd_nm       VARCHAR(100),
    prd_cost     DECIMAL(18,2), -- Gardé DECIMAL pour la précision
    prd_line     CHAR(2),
    prd_start_dt DATE,          -- Corrigé en DATE
    prd_end_dt   DATE           -- Corrigé en DATE
);

CREATE TABLE bronze.crm_sales_details (
    sls_ord_num  NVARCHAR(50),
    sls_prd_key  NVARCHAR(50),
    sls_cust_id  INT,
    sls_order_dt INT,            -- Format YYYYMMDD
    sls_ship_dt  INT,
    sls_due_dt   INT,
    sls_sales    DECIMAL(18,2),  -- Corrigé INT -> DECIMAL
    sls_quantity INT,
    sls_price    DECIMAL(18,2)   -- Corrigé INT -> DECIMAL
);

-- 3. CRÉATION SOURCE ERP
CREATE TABLE bronze.erp_cust_az12 (
    cid   NVARCHAR(50),
    bdate DATE,
    gen   NVARCHAR(50)
);

CREATE TABLE bronze.erp_loc_a101 (
    cid   NVARCHAR(50),
    cntry NVARCHAR(50)
);

CREATE TABLE bronze.erp_px_cat_g1v2 (
    id          NVARCHAR(50),
    cat         NVARCHAR(50),
    subcat      NVARCHAR(50),
    maintenance NVARCHAR(50)
);
GO
