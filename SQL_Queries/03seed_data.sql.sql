USE EventifyDb;
GO

-- Venues (3)
INSERT INTO dbo.Venues (Name, City, Capacity) VALUES
('Stora Arenan', 'Stockholm', 12000),
('Kulturhuset',  'Göteborg',  1800),
('Parkscenen',   'Malmö',     3500);

-- Events (6)
INSERT INTO dbo.Events (VenueId, Title, StartTime, BasePrice) VALUES
(1, 'Winter Beats Festival', '2026-02-20 19:00:00', 599.00),
(1, 'Standup Night Live',    '2026-02-25 20:00:00', 349.00),
(2, 'Tech Meetup 2026',      '2026-03-05 18:00:00', 149.00),
(2, 'Art & Design Expo',     '2026-03-10 10:00:00', 199.00),
(3, 'Food Truck Party',      '2026-03-15 12:00:00',  99.00),
(3, 'Indie Concert',         '2026-03-22 19:30:00', 429.00);

-- Customers (10) = huvudentitet
INSERT INTO dbo.Customers (FirstName, LastName, Email) VALUES
('Alva','Svensson','alva.svensson@test.se'),
('Noah','Karlsson','noah.karlsson@test.se'),
('Elsa','Andersson','elsa.andersson@test.se'),
('Hugo','Nilsson','hugo.nilsson@test.se'),
('Maja','Eriksson','maja.eriksson@test.se'),
('William','Larsson','william.larsson@test.se'),
('Astrid','Olsson','astrid.olsson@test.se'),
('Lucas','Persson','lucas.persson@test.se'),
('Vera','Gustafsson','vera.gustafsson@test.se'),
('Leo','Johansson','leo.johansson@test.se');

-- Tags (6)
INSERT INTO dbo.Tags (Name) VALUES
('Music'),
('Comedy'),
('Tech'),
('Art'),
('Food'),
('Family');

-- EventTags (M:N) - några kopplingar
INSERT INTO dbo.EventTags (EventId, TagId) VALUES
(1, 1), (1, 6),     -- Winter Beats: Music, Family
(2, 2),             -- Standup: Comedy
(3, 3),             -- Tech Meetup: Tech
(4, 4), (4, 6),     -- Expo: Art, Family
(5, 5), (5, 6),     -- Food: Food, Family
(6, 1);             -- Indie: Music

-- Orders (t.ex. 12 orders)
INSERT INTO dbo.Orders (CustomerId, Status) VALUES
(1,'PAID'),
(2,'PAID'),
(3,'CREATED'),
(4,'PAID'),
(5,'CANCELLED'),
(6,'PAID'),
(7,'PAID'),
(8,'CREATED'),
(9,'PAID'),
(10,'PAID'),
(1,'PAID'),
(2,'PAID');

-- Tickets (minst 25 rader) - UnitPrice kan vara BasePrice eller kampanjpris
-- OrderId antas bli 1..12 i ordningen ovan.
INSERT INTO dbo.Tickets (OrderId, EventId, UnitPrice, Status) VALUES
(1, 1, 599.00, 'VALID'),
(1, 1, 599.00, 'VALID'),
(1, 2, 349.00, 'VALID'),

(2, 3, 149.00, 'VALID'),
(2, 3, 149.00, 'VALID'),

(3, 4, 199.00, 'VALID'),
(3, 5,  99.00, 'VALID'),

(4, 1, 599.00, 'USED'),
(4, 6, 429.00, 'VALID'),

(5, 2, 349.00, 'REFUNDED'),
(5, 2, 349.00, 'REFUNDED'),

(6, 6, 429.00, 'VALID'),
(6, 6, 429.00, 'VALID'),
(6, 6, 429.00, 'VALID'),

(7, 5,  99.00, 'USED'),
(7, 5,  99.00, 'USED'),

(8, 4, 199.00, 'VALID'),

(9, 1, 599.00, 'VALID'),
(9, 3, 149.00, 'VALID'),

(10, 2, 349.00, 'VALID'),
(10, 2, 349.00, 'VALID'),

(11, 5,  99.00, 'VALID'),
(11, 5,  99.00, 'VALID'),
(11, 6, 429.00, 'VALID'),

(12, 3, 149.00, 'VALID'),
(12, 1, 599.00, 'VALID');
GO
