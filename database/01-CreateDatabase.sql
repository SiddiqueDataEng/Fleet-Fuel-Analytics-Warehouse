/*
 * Fleet Fuel Analytics Warehouse
 * Project #39 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSIS
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'FleetDW')
BEGIN
    ALTER DATABASE FleetDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE FleetDW;
END
GO

CREATE DATABASE FleetDW
ON PRIMARY
(
    NAME = 'FleetDW_Data',
    FILENAME = 'C:\SQLData\FleetDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'FleetDW_Log',
    FILENAME = 'C:\SQLData\FleetDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE FleetDW SET RECOVERY SIMPLE;
ALTER DATABASE FleetDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE FleetDW;
GO

PRINT 'Database FleetDW created successfully';
PRINT 'Project: Fleet Fuel Analytics Warehouse';
PRINT 'Description: Fuel consumption and efficiency monitoring';
GO
