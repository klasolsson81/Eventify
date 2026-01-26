USE [EventifyDb]
GO

/****** Object:  Table [dbo].[Venues]    Script Date: 2026-01-26 10:44:52 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Venues](
	[VenueId] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](120) NOT NULL,
	[City] [nvarchar](80) NOT NULL,
	[Capacity] [int] NOT NULL,
	[CreatedAt] [datetime2](0) NOT NULL,
 CONSTRAINT [PK_Venues] PRIMARY KEY CLUSTERED 
(
	[VenueId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Venues] ADD  CONSTRAINT [DF_Venues_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO

ALTER TABLE [dbo].[Venues]  WITH CHECK ADD  CONSTRAINT [CK_Venues_Capacity] CHECK  (([Capacity]>(0)))
GO

ALTER TABLE [dbo].[Venues] CHECK CONSTRAINT [CK_Venues_Capacity]
GO


