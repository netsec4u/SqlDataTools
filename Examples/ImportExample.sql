USE [master]
GO

CREATE DATABASE [IMDB2]
COLLATE Latin1_General_100_CI_AS_SC_UTF8
GO

USE [IMDB2]
GO


CREATE TABLE [dbo].[Ratings](
	[TConst] [varchar](10) NOT NULL,
	[AverageRating] [decimal](9, 4) NOT NULL,
	[NumberOfVotes] [int] NOT NULL
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Principals](
	[TConst] [varchar](10) NOT NULL,
	[Ordering] [tinyint] NOT NULL,
	[NConst] [varchar](10) NOT NULL,
	[Category] [varchar](50) NOT NULL,
	[Job] [varchar](384) NULL,
	[Characters] [varchar](512) NULL
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Episodes](
	[TConst] [varchar](10) NOT NULL,
	[ParentTConst] [varchar](10) NOT NULL,
	[SeasonNumber] [smallint] NULL,
	[EpisodeNumber] [smallint] NULL
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Crew](
	[TConst] [varchar](10) NOT NULL,
	[Directors] [varchar](6000) NULL,
	[Writers] [varchar](max) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[TitleBasics](
	[TConst] [varchar](10) NOT NULL,
	[TitleType] [varchar](16) NOT NULL,
	[PrimaryTitle] [varchar](512) NOT NULL,
	[OriginalTitle] [varchar](512) NOT NULL,
	[IsAdult] [bit] NOT NULL,
	[StartYear] [smallint] NULL,
	[EndYear] [smallint] NULL,
	[RuntimeMinutes] [int] NULL,
	[Genres] [varchar](32) NULL
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[NameBasics](
	[NConst] [varchar](10) NOT NULL,
	[PrimaryName] [varchar](128) NOT NULL,
	[BirthYear] [smallint] NULL,
	[DeathYear] [smallint] NULL,
	[PrimaryProfession] [varchar](128) NULL,
	[KnownForTitles] [varchar](64) NULL
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[TitleAKAs](
	[TConst] [varchar](10) NOT NULL,
	[Ordering] [tinyint] NOT NULL,
	[Title] [varchar](1024) NOT NULL,
	[Region] [varchar](5) NULL,
	[Language] [varchar](5) NULL,
	[Types] [varchar](32) NULL,
	[Attributes] [varchar](64) NULL,
	[IsOriginalTitle] [bit] NOT NULL
) ON [PRIMARY]
GO
