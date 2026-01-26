USE EventifyDb;
GO

-- A) Role
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = 'app_reader')
    CREATE ROLE app_reader;
GO

-- Grant SELECT på views (inte tabeller)
GRANT SELECT ON dbo.vPublicCustomers TO app_reader;
GRANT SELECT ON dbo.vReportTopCustomers TO app_reader;
GO

-- B) Skapa login + user (kör bara om ni har rättigheter på servern)
-- Byt lösenord om ni kör detta.
IF NOT EXISTS (SELECT 1 FROM sys.server_principals WHERE name = 'eventify_app_login')
BEGIN
    CREATE LOGIN eventify_app_login
    WITH PASSWORD = 'ChangeMe_12345!',
         CHECK_POLICY = OFF,
         CHECK_EXPIRATION = OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = 'eventify_app_user')
BEGIN
    CREATE USER eventify_app_user FOR LOGIN eventify_app_login;
END
GO

EXEC sp_addrolemember 'app_reader', 'eventify_app_user';
GO
