USE EventifyDb;
GO

-- 1) JOIN: Lista events + venue
SELECT e.EventId, e.Title, e.StartTime, e.BasePrice, v.Name AS VenueName, v.City
FROM dbo.Events e
JOIN dbo.Venues v ON v.VenueId = e.VenueId
ORDER BY e.StartTime;

-- 2) JOIN: Lista orders + customer
SELECT o.OrderId, o.OrderDate, o.Status, c.FirstName, c.LastName
FROM dbo.Orders o
JOIN dbo.Customers c ON c.CustomerId = o.CustomerId
ORDER BY o.OrderDate DESC;

-- 3) JOIN: Lista tickets + event + order
SELECT t.TicketId, t.Status AS TicketStatus, t.UnitPrice,
       e.Title AS EventTitle,
       o.OrderId, o.Status AS OrderStatus
FROM dbo.Tickets t
JOIN dbo.Events e ON e.EventId = t.EventId
JOIN dbo.Orders o ON o.OrderId = t.OrderId
ORDER BY t.TicketId;

-- 4) JOIN: Events och deras tags (M:N)
SELECT e.Title AS EventTitle, tg.Name AS TagName
FROM dbo.EventTags et
JOIN dbo.Events e ON e.EventId = et.EventId
JOIN dbo.Tags tg ON tg.TagId = et.TagId
ORDER BY e.Title, tg.Name;

-- 5) WHERE + ORDER BY: Alla PAID orders senaste först
SELECT OrderId, CustomerId, OrderDate, Status
FROM dbo.Orders
WHERE Status='PAID'
ORDER BY OrderDate DESC;

-- 6) GROUP BY: Antal biljetter per event (rapport "Summary per kategori")
SELECT e.EventId, e.Title, COUNT(*) AS TicketsSold
FROM dbo.Tickets t
JOIN dbo.Events e ON e.EventId = t.EventId
JOIN dbo.Orders o ON o.OrderId = t.OrderId
WHERE o.Status='PAID' AND t.Status <> 'REFUNDED'
GROUP BY e.EventId, e.Title
ORDER BY TicketsSold DESC;

-- 7) GROUP BY: Top customers (rapport "Top entities")
SELECT TOP (5)
       c.CustomerId, c.FirstName, c.LastName,
       COUNT(*) AS TicketsBought
FROM dbo.Tickets t
JOIN dbo.Orders o ON o.OrderId = t.OrderId
JOIN dbo.Customers c ON c.CustomerId = o.CustomerId
WHERE o.Status='PAID' AND t.Status <> 'REFUNDED'
GROUP BY c.CustomerId, c.FirstName, c.LastName
ORDER BY TicketsBought DESC;

-- 8) "At risk": event med låg försäljning (<=2) men som startar snart (nästa 30 dagar)
SELECT e.EventId, e.Title, e.StartTime,
       COUNT(t.TicketId) AS PaidTickets
FROM dbo.Events e
LEFT JOIN dbo.Tickets t ON t.EventId = e.EventId
LEFT JOIN dbo.Orders o ON o.OrderId = t.OrderId AND o.Status='PAID'
WHERE e.StartTime >= SYSUTCDATETIME()
  AND e.StartTime < DATEADD(day, 30, SYSUTCDATETIME())
GROUP BY e.EventId, e.Title, e.StartTime
HAVING COUNT(t.TicketId) <= 2
ORDER BY e.StartTime;

-- (Bonus) Latest activity feed: senaste 20 biljetter
SELECT TOP (20)
       t.TicketId, t.CreatedAt, t.Status,
       e.Title AS EventTitle,
       o.OrderId,
       c.FirstName, c.LastName
FROM dbo.Tickets t
JOIN dbo.Events e ON e.EventId = t.EventId
JOIN dbo.Orders o ON o.OrderId = t.OrderId
JOIN dbo.Customers c ON c.CustomerId = o.CustomerId
ORDER BY t.CreatedAt DESC;
GO
