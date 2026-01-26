USE EventifyDb;
GO

-- Droppa i rätt ordning p.g.a. FK
DROP VIEW IF EXISTS dbo.vReportTopCustomers;
DROP VIEW IF EXISTS dbo.vPublicCustomers;
GO

DROP TABLE IF EXISTS dbo.EventTags;
DROP TABLE IF EXISTS dbo.Tickets;
DROP TABLE IF EXISTS dbo.Orders;
DROP TABLE IF EXISTS dbo.Tags;
DROP TABLE IF EXISTS dbo.Events;
DROP TABLE IF EXISTS dbo.Venues;
DROP TABLE IF EXISTS dbo.Customers;
GO

-- Role/user/login kan ni lämna kvar, eller ta bort om ni vill:
-- DROP USER IF EXISTS eventify_app_user;
-- (Login droppas i master: DROP LOGIN eventify_app_login;)
-- DROP ROLE IF EXISTS app_reader;
