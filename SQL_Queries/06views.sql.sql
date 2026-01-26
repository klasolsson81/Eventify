USE EventifyDb;
GO

-- Public view: döljer Email
CREATE OR ALTER VIEW dbo.vPublicCustomers
AS
SELECT CustomerId, FirstName, LastName, CreatedAt
FROM dbo.Customers;
GO

-- Report view: Top customers (köpta biljetter)
CREATE OR ALTER VIEW dbo.vReportTopCustomers
AS
SELECT TOP (10)
       c.CustomerId, c.FirstName, c.LastName,
       COUNT(*) AS TicketsBought
FROM dbo.Tickets t
JOIN dbo.Orders o ON o.OrderId = t.OrderId
JOIN dbo.Customers c ON c.CustomerId = o.CustomerId
WHERE o.Status='PAID' AND t.Status <> 'REFUNDED'
GROUP BY c.CustomerId, c.FirstName, c.LastName
ORDER BY TicketsBought DESC;
GO
