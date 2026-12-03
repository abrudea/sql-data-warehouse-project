/* 
--------------------------------------------------------
Stored Procedure: Load Bronze Layer (Source --> Brozne)
--------------------------------------------------------
This script loads the data prom external .csv files into the bronze layer.
1. Truncates the tables before loading
2. Uses Bulk insert to laod the data
--------------------------------------------------------
*/




USE DataWarehouse;
GO
CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @start_load DATETIME, @stop_load DATETIME;
	SET @start_load = GETDATE();
	BEGIN TRY
		PRINT '#########################################';
		PRINT 'Loading Bronze Layer';
		PRINT '#########################################';

		PRINT '*****************************************';
		PRINT 'Loading CRM Tabels';
		PRINT '*****************************************';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\Andrei\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' milliseconds';
		PRINT '-----------------------------------'
		

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;
				BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\Andrei\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' milliseconds';
		PRINT '-----------------------------------'


		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;

		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\Andrei\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
				SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' milliseconds';
		PRINT '-----------------------------------'


		PRINT '*****************************************';
		PRINT 'Loading ERP Tabels';
		PRINT '*****************************************';


		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: bronze.erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12;
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Users\Andrei\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\cust_az12.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' milliseconds';
		PRINT '-----------------------------------'

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;

		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\Andrei\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\loc_a101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' milliseconds';
		PRINT '-----------------------------------'

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: bronze.erp_px_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;

		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\Andrei\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\px_cat_g1v2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' milliseconds';
		PRINT '-----------------------------------'

	END TRY
	BEGIN CATCH
		PRINT '============================================'
		PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER' 
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST( ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message' + CAST( ERROR_STATE() AS NVARCHAR);
		PRINT '============================================'
	END CATCH
		SET @stop_load = GETDATE();
		PRINT '>> Load Duration of Bronze Layer: ' + CAST(DATEDIFF(millisecond, @start_load, @stop_load) AS NVARCHAR) + ' milliseconds';
		PRINT '-----------------------------------'
END
GO

EXEC bronze.load_bronze
