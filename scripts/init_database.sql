/*
======================================
CREATE Database and Schemas
======================================
Objective:
  This file create a new database "datawarehouse' after checking if it already exisists.
  If it exist, it is dropped and recreated. Also, the cript set up 3 schemas: bronze, silver, gold within the database

CAUTION:
  Running this script will drop the entire "Datawarehouse' database if it ecisits.
  Then, all the data in the daabase will be permanently deleted. Proceed with caution
  and ensure you have proper backups before running this script.

*/









USE master;


IF EXISTS(SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
  ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE DataWarehouse;
END;
GO




--creating DataWarehouse database
CREATE DATABASE DataWarehouse;
USE DataWarehouse;


CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
