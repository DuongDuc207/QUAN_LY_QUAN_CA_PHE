-- Run as a SQL Server administrator on the instance hosting QuanLyCaPhe.
-- Maps the existing application login without changing its password or data.
USE [QuanLyCaPhe];
GO
SET XACT_ABORT ON;
BEGIN TRANSACTION;

IF SUSER_ID(N'quanlyquancaphe') IS NULL
    THROW 50001, 'SQL login quanlyquancaphe does not exist on this instance.', 1;

IF DATABASE_PRINCIPAL_ID(N'quanlyquancaphe') IS NULL
    CREATE USER [quanlyquancaphe] FOR LOGIN [quanlyquancaphe];
ELSE
    ALTER USER [quanlyquancaphe] WITH LOGIN = [quanlyquancaphe];

GRANT CONNECT TO [quanlyquancaphe];
IF IS_ROLEMEMBER(N'db_datareader', N'quanlyquancaphe') = 0
    ALTER ROLE [db_datareader] ADD MEMBER [quanlyquancaphe];
IF IS_ROLEMEMBER(N'db_datawriter', N'quanlyquancaphe') = 0
    ALTER ROLE [db_datawriter] ADD MEMBER [quanlyquancaphe];

COMMIT TRANSACTION;
GO
