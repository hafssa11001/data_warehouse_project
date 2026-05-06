
/*
==========================================================================================
Stored Procedure: bronze.load_bronze
==========================================================================================
Purpose:
Cette procédure stockée automatise le chargement des tables du schéma 'bronze' 
à partir de fichiers CSV (CRM et ERP). Elle gère la troncature des tables, 
l’insertion des données via BULK INSERT, et affiche des logs détaillés 
(durée de chargement, messages de progression, erreurs éventuelles).

Usage:
Exécuter la procédure avec : EXEC bronze.load_bronze;
Les messages de suivi apparaîtront dans l’onglet "Messages" de SSMS.

Structure:
- CRM Tables: cust_info, prd_info, sales_details
- ERP Tables: cust_az12, loc_a101, px_cat_g1v2
- Gestion des erreurs via TRY/CATCH avec affichage du message, numéro et ligne.
==========================================================================================
*/


CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;

    BEGIN TRY
        PRINT '==========================================================================================';
        PRINT 'Loading the bronze layer ';
        PRINT '==========================================================================================';

        SET @batch_start_time = GETDATE();

        -- ========================================================================================
        --  CRM TABLES
        -- ========================================================================================
        PRINT '==========================================================================================';
        PRINT 'Loading CRM Tables';
        PRINT '==========================================================================================';

        -- >> bronze.crm_cust_info
        PRINT '-----------------------------------------------------------------------------------------';
        PRINT '>> Loading Table : bronze.crm_cust_info';
        PRINT '-----------------------------------------------------------------------------------------';
        SET @start_time = GETDATE();
        PRINT '   >> Truncating Table : bronze.crm_cust_info ...';
        TRUNCATE TABLE bronze.crm_cust_info;
        PRINT '   >> Inserting Data Into : bronze.crm_cust_info ...';
        BULK INSERT bronze.crm_cust_info
        FROM 'D:\DOCUMENTS\mylearn\A_ORIENTATION\PROJET_DATA-WAREHOUSE\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '   >> Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '   >> -------------------------------------------------------';

        -- >> bronze.crm_prd_info
        PRINT '-----------------------------------------------------------------------------------------';
        PRINT '>> Loading Table : bronze.crm_prd_info';
        PRINT '-----------------------------------------------------------------------------------------';
        SET @start_time = GETDATE();
        PRINT '   >> Truncating Table : bronze.crm_prd_info ...';
        TRUNCATE TABLE bronze.crm_prd_info;
        PRINT '   >> Inserting Data Into : bronze.crm_prd_info ...';
        BULK INSERT bronze.crm_prd_info
        FROM 'D:\DOCUMENTS\mylearn\A_ORIENTATION\PROJET_DATA-WAREHOUSE\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '   >> Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '   >> -------------------------------------------------------';

        -- >> bronze.crm_sales_details
        PRINT '-----------------------------------------------------------------------------------------';
        PRINT '>> Loading Table : bronze.crm_sales_details';
        PRINT '-----------------------------------------------------------------------------------------';
        SET @start_time = GETDATE();
        PRINT '   >> Truncating Table : bronze.crm_sales_details ...';
        TRUNCATE TABLE bronze.crm_sales_details;
        PRINT '   >> Inserting Data Into : bronze.crm_sales_details ...';
        BULK INSERT bronze.crm_sales_details
        FROM 'D:\DOCUMENTS\mylearn\A_ORIENTATION\PROJET_DATA-WAREHOUSE\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '   >> Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '   >> -------------------------------------------------------';

        -- ========================================================================================
        --  ERP TABLES
        -- ========================================================================================
        PRINT '==========================================================================================';
        PRINT 'Loading ERP Tables';
        PRINT '==========================================================================================';

        -- >> bronze.erp_cust_az12
        PRINT '-----------------------------------------------------------------------------------------';
        PRINT '>> Loading Table : bronze.erp_cust_az12';
        PRINT '-----------------------------------------------------------------------------------------';
        SET @start_time = GETDATE();
        PRINT '   >> Truncating Table : bronze.erp_cust_az12 ...';
        TRUNCATE TABLE bronze.erp_cust_az12;
        PRINT '   >> Inserting Data Into : bronze.erp_cust_az12 ...';
        BULK INSERT bronze.erp_cust_az12
        FROM 'D:\DOCUMENTS\mylearn\A_ORIENTATION\PROJET_DATA-WAREHOUSE\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '   >> Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '   >> -------------------------------------------------------';

        -- >> bronze.erp_loc_a101
        PRINT '-----------------------------------------------------------------------------------------';
        PRINT '>> Loading Table : bronze.erp_loc_a101';
        PRINT '-----------------------------------------------------------------------------------------';
        SET @start_time = GETDATE();
        PRINT '   >> Truncating Table : bronze.erp_loc_a101 ...';
        TRUNCATE TABLE bronze.erp_loc_a101;
        PRINT '   >> Inserting Data Into : bronze.erp_loc_a101 ...';
        BULK INSERT bronze.erp_loc_a101
        FROM 'D:\DOCUMENTS\mylearn\A_ORIENTATION\PROJET_DATA-WAREHOUSE\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '   >> Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '   >> -------------------------------------------------------';

        -- >> bronze.erp_px_cat_g1v2
        PRINT '-----------------------------------------------------------------------------------------';
        PRINT '>> Loading Table : bronze.erp_px_cat_g1v2';
        PRINT '-----------------------------------------------------------------------------------------';
        SET @start_time = GETDATE();
        PRINT '   >> Truncating Table : bronze.erp_px_cat_g1v2 ...';
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;
        PRINT '   >> Inserting Data Into : bronze.erp_px_cat_g1v2 ...';
        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'D:\DOCUMENTS\mylearn\A_ORIENTATION\PROJET_DATA-WAREHOUSE\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '   >> Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '   >> -------------------------------------------------------';

        -- ========================================================================================
        SET @batch_end_time = GETDATE();
        PRINT '==========================================================================================';
        PRINT '>> Bronze Layer Load Completed Successfully';
        PRINT '>> Total Batch Duration : ' + CAST(DATEDIFF(second, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
        PRINT '==========================================================================================';

    END TRY
    BEGIN CATCH
        PRINT '==========================================================================================';
        PRINT 'ERROR WHEN LOADING BRONZE LAYER';
        PRINT '   >> Error Message : ' + ERROR_MESSAGE();
        PRINT '   >> Error Number  : ' + CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT '   >> Error Line    : ' + CAST(ERROR_LINE() AS NVARCHAR);
        PRINT '==========================================================================================';
    END CATCH
END
