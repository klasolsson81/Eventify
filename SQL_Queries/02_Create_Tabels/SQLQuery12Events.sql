USE [EventifyDb]
GO

/****** Object:  Table [dbo].[Events]    Script Date: 2026-01-26 10:43:07 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Events](
	[EventId] [int] IDENTITY(1,1) NOT NULL,
	[VenueId] [int] NOT NULL,
	[Title] [nvarchar](150) NOT NULL,
	[StartTime] [datetime2](0) NOT NULL,
	[BasePrice] [decimal](10, 2) NOT NULL,
	[CreatedAt] [datetime2](0) NOT NULL,
 CONSTRAINT [PK_Events] PRIMARY KEY CLUSTERED 
(
	[EventId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Events] ADD  CONSTRAINT [DF_Events_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO

ALTER TABLE [dbo].[Events]  WITH CHECK ADD  CONSTRAINT [FK_Events_Venues] FOREIGN KEY([VenueId])
REFERENCES [dbo].[Venues] ([VenueId])
GO

ALTER TABLE [dbo].[Events] CHECK CONSTRAINT [FK_Events_Venues]
GO

ALTER TABLE [dbo].[Events]  WITH CHECK ADD  CONSTRAINT [CK_Events_BasePrice] CHECK  (([BasePrice]>=(0)))
GO

ALTER TABLE [dbo].[Events] CHECK CONSTRAINT [CK_Events_BasePrice]
GO


