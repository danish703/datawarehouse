

CREATE OR ALTER PROCEDURE bronze.load_bronze AS 
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
		SET @batch_start_time = GETDATE();
		PRINT '===========================';
		PRINT 'LOADING BRONZE LAYER';
		PRINT '==========================';

		PRINT'----------------------------------';
		PRINT 'LOADING CRM TABLES';
		PRINT '---------------------------------';
		
		PRINT'>> TRUNCATING TABLES>>';
		TRUNCATE TABLE bronze.crm_cust_info
		PRINT'>> INSERTING RECORDS';
		SET @start_time  = GETDATE();
		BULK INSERT bronze.crm_cust_info
		FROM 'D:\datawarehouse\datasets\source_crm\cust_info.csv'
		WITH (
		 FIRSTROW=2,
		 FIELDTERMINATOR=',',
		 TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load time : '+CAST(DATEDIFF(second,@start_time,@end_time) as nvarchar) + 'seconds';

		print '-----------------------------------------------';
		PRINT'>> TRUNCATING TABLE>>';
		TRUNCATE TABLE bronze.crm_prd_info
		PRINT'>> INSERTING Records >>'
		print '-----------------------------------------------';
		SET @start_time  = GETDATE();
		BULK INSERT bronze.crm_prd_info
		FROM 'D:\datawarehouse\datasets\source_crm\prd_info.csv'
		WITH (
		 FIRSTROW=2,
		 FIELDTERMINATOR=',',
		 TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load time : '+CAST(DATEDIFF(second,@start_time,@end_time) as nvarchar) + 'seconds';

		print '-----------------------------------------------';
		PRINT'>> TRUNCATING TABLES>>';
		TRUNCATE TABLE bronze.crm_sales_details
		PRINT'>> INSERTING Records >>';
		SET @start_time  = GETDATE();
		BULK INSERT bronze.crm_sales_details
		FROM 'D:\datawarehouse\datasets\source_crm\sales_details.csv'
		WITH (
		 FIRSTROW=2,
		 FIELDTERMINATOR=',',
		 TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load time : '+CAST(DATEDIFF(second,@start_time,@end_time) as nvarchar) + 'seconds';

		PRINT'----------------------------------';
		PRINT 'LOADING ERP TABLES';
		PRINT '---------------------------------';
		PRINT'>> TRUNCATING TABLES>>';
		TRUNCATE TABLE bronze.erp_cust_az12;
		PRINT'>> INSERTING Records >>';
		SET @start_time  = GETDATE();
		BULK INSERT bronze.erp_cust_az12
		FROM 'D:\datawarehouse\datasets\source_erp\cust_az12.csv'
		WITH (
		 FIRSTROW=2,
		 FIELDTERMINATOR=',',
		 TABLOCK
		);

		SET @end_time = GETDATE();
		PRINT '>> Load time : '+CAST(DATEDIFF(second,@start_time,@end_time) as nvarchar) + 'seconds';
		print '-----------------------------------------------';
		PRINT'>> TRUNCATING TABLES>>';
		TRUNCATE TABLE bronze.erp_loc_a101;
		SET @start_time  = GETDATE();
		PRINT'>> INSERTING Records >>';
		BULK INSERT bronze.erp_loc_a101
		FROM 'D:\datawarehouse\datasets\source_erp\loc_a101.csv'
		WITH (
		 FIRSTROW=2,
		 FIELDTERMINATOR=',',
		 TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load time : '+CAST(DATEDIFF(second,@start_time,@end_time) as nvarchar) + 'seconds';

		print '-----------------------------------------------';
		PRINT'>> TRUNCATING TABLES>>';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;
		PRINT'>> INSERTING Records >>';
		SET @start_time  = GETDATE();
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'D:\datawarehouse\datasets\source_erp\px_cat_g1v2.csv'
		WITH (
		 FIRSTROW=2,
		 FIELDTERMINATOR=',',
		 TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load time : '+CAST(DATEDIFF(second,@start_time,@end_time) as nvarchar) + 'seconds';
		SET @batch_end_time = GETDATE();

		PRINT '==================================';
		PRINT 'Bronze layer load is complete';
		PRINT '- Total duration'+ CAST (DATEDIFF(SECOND, @batch_start_time,@batch_end_time) as nvarchar);
		PRINT '==================================';
	END TRY
	BEGIN CATCH
	PRINT '==================================';
	PRINT 'error occured during loading bronze layer';
	PRINT'============================================';
	PRINT'Error Message:'+ERROR_MESSAGE();
	PRINT'Error Number:'+CAST(ERROR_NUMBER() AS NVARCHAR);
	PRINT'ERROR STATE:'+CAST(ERROR_STATE() AS NVARCHAR);
	PRINT'===========================';
	END CATCH
END

EXEC bronze.load_bronze;
GO