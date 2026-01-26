USE EventifyDb;
GO

-- CUSTOMERS CRUD
INSERT INTO dbo.Customers (FirstName, LastName, Email)
VALUES ('Test','Customer','test.customer@test.se');

SELECT * FROM dbo.Customers WHERE Email='test.customer@test.se';

UPDATE dbo.Customers
SET LastName='Customersson'
WHERE Email='test.customer@test.se';

DELETE FROM dbo.Customers
WHERE Email='test.customer@test.se';

-- EVENTS CRUD
INSERT INTO dbo.Events (VenueId, Title, StartTime, BasePrice)
VALUES (1, 'Test Event', '2026-04-01 18:00:00', 250.00);

SELECT * FROM dbo.Events WHERE Title='Test Event';

UPDATE dbo.Events
SET BasePrice = 199.00
WHERE Title='Test Event';

DELETE FROM dbo.Events
WHERE Title='Test Event';

-- ORDERS CRUD
INSERT INTO dbo.Orders (CustomerId, Status) VALUES (1,'CREATED');
SELECT * FROM dbo.Orders WHERE CustomerId=1 ORDER BY OrderId DESC;

UPDATE dbo.Orders SET Status='PAID'
WHERE OrderId = (SELECT MAX(OrderId) FROM dbo.Orders WHERE CustomerId=1);

DELETE FROM dbo.Orders
WHERE OrderId = (SELECT MAX(OrderId) FROM dbo.Orders WHERE CustomerId=1);

-- TICKETS CRUD
INSERT INTO dbo.Orders (CustomerId, Status) VALUES (2,'PAID');
DECLARE @NewOrderId INT = SCOPE_IDENTITY();

INSERT INTO dbo.Tickets (OrderId, EventId, UnitPrice, Status)
VALUES (@NewOrderId, 1, 599.00, 'VALID');

SELECT * FROM dbo.Tickets WHERE OrderId=@NewOrderId;

UPDATE dbo.Tickets SET Status='USED'
WHERE OrderId=@NewOrderId;

DELETE FROM dbo.Tickets WHERE OrderId=@NewOrderId;
DELETE FROM dbo.Orders WHERE OrderId=@NewOrderId;

-- EVENTTAGS (relation) CRUD-ish
-- Koppla event 1 till tag 2 (om inte redan finns)
IF NOT EXISTS (SELECT 1 FROM dbo.EventTags WHERE EventId=1 AND TagId=2)
    INSERT INTO dbo.EventTags (EventId, TagId) VALUES (1,2);

SELECT * FROM dbo.EventTags WHERE EventId=1;

DELETE FROM dbo.EventTags WHERE EventId=1 AND TagId=2;
GO
