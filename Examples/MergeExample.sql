USE [master]
GO

CREATE DATABASE [IMDB]
COLLATE Latin1_General_100_CI_AS_SC_UTF8
GO

USE [IMDB]
GO

CREATE TABLE [dbo].[Persons](
	[PersonID] [int] IDENTITY(1,1) NOT NULL,
	[NConst] [varchar](10) NOT NULL,
	[PrimaryName] [varchar](128) NOT NULL,
	[BirthYear] [smallint] NULL,
	[DeathYear] [smallint] NULL,
 CONSTRAINT [PK_Persons] PRIMARY KEY CLUSTERED
(
	[PersonID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [AK_NConst] UNIQUE NONCLUSTERED
(
	[NConst] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[TitleTypes](
	[TitleTypeID] [tinyint] IDENTITY(1,1) NOT NULL,
	[TitleType] [varchar](16) NOT NULL,
 CONSTRAINT [PK_TitleTypes] PRIMARY KEY CLUSTERED
(
	[TitleTypeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Professions](
	[ProfessionID] [tinyint] IDENTITY(1,1) NOT NULL,
	[Profession] [varchar](50) NOT NULL,
 CONSTRAINT [PK_Professions] PRIMARY KEY CLUSTERED
(
	[ProfessionID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[TitleAKAAttributes](
	[TitleAKAAttributes] [int] IDENTITY(1,1) NOT NULL,
	[TitleAKAID] [int] NOT NULL,
	[AttributeID] [tinyint] NOT NULL,
 CONSTRAINT [PK_TitleAKAAttributes] PRIMARY KEY CLUSTERED
(
	[TitleAKAAttributes] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[TitleAKATypes](
	[TitleAKATypeID] [int] IDENTITY(1,1) NOT NULL,
	[TitleAKAID] [int] NOT NULL,
	[TypeID] [tinyint] NOT NULL,
 CONSTRAINT [PK_TitleAKATypes] PRIMARY KEY CLUSTERED
(
	[TitleAKATypeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Attributes](
	[AttributeID] [tinyint] IDENTITY(1,1) NOT NULL,
	[Attribute] [varchar](64) NOT NULL,
 CONSTRAINT [PK_Attributes] PRIMARY KEY CLUSTERED
(
	[AttributeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Types](
	[TypeID] [tinyint] IDENTITY(1,1) NOT NULL,
	[Type] [varchar](50) NOT NULL,
 CONSTRAINT [PK_Types] PRIMARY KEY CLUSTERED
(
	[TypeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[PersonProfessions](
	[PersonProfessionID] [int] IDENTITY(1,1) NOT NULL,
	[PersonID] [int] NOT NULL,
	[ProfessionID] [tinyint] NOT NULL,
 CONSTRAINT [PK_PersonProfessions] PRIMARY KEY CLUSTERED
(
	[PersonProfessionID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[KnownFor](
	[KnownForID] [int] IDENTITY(1,1) NOT NULL,
	[PersonID] [int] NOT NULL,
	[TitleID] [int] NOT NULL,
 CONSTRAINT [PK_KnownFor] PRIMARY KEY CLUSTERED
(
	[KnownForID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Ratings](
	[RatingID] [int] IDENTITY(1,1) NOT NULL,
	[TitleID] [int] NOT NULL,
	[AverageRating] [decimal](9, 4) NOT NULL,
	[NumberOfVotes] [int] NOT NULL,
 CONSTRAINT [PK_Ratings] PRIMARY KEY CLUSTERED
(
	[RatingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [AK_Ratings_TitleID] UNIQUE NONCLUSTERED
(
	[TitleID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Writers](
	[WriterID] [int] NOT NULL,
	[TitleID] [int] NOT NULL,
	[PersonID] [int] NOT NULL
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Directors](
	[DirectorID] [int] IDENTITY(1,1) NOT NULL,
	[TitleID] [int] NOT NULL,
	[PersonID] [int] NOT NULL,
 CONSTRAINT [PK_Directors] PRIMARY KEY CLUSTERED
(
	[DirectorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Categories](
	[CategoryID] [tinyint] IDENTITY(1,1) NOT NULL,
	[Category] [varchar](50) NOT NULL,
 CONSTRAINT [PK_Categories] PRIMARY KEY CLUSTERED
(
	[CategoryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Principals](
	[PrincipalID] [int] IDENTITY(1,1) NOT NULL,
	[TitleID] [int] NOT NULL,
	[Ordering] [tinyint] NOT NULL,
	[PersonID] [int] NOT NULL,
	[CategoryID] [tinyint] NOT NULL,
	[Job] [varchar](320) NULL,
	[Characters] [varchar](512) NULL,
 CONSTRAINT [PK_Principals] PRIMARY KEY CLUSTERED
(
	[PrincipalID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[TitleAKAs](
	[TitleAKAID] [int] IDENTITY(1,1) NOT NULL,
	[TitleID] [int] NOT NULL,
	[Ordering] [tinyint] NOT NULL,
	[Title] [varchar](1024) NOT NULL,
	[Region] [varchar](5) NULL,
	[Language] [varchar](5) NULL,
	[IsOriginalTitle] [bit] NOT NULL,
 CONSTRAINT [PK_TitleAKAs] PRIMARY KEY CLUSTERED
(
	[TitleAKAID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [AK_TitleAKAs] UNIQUE NONCLUSTERED
(
	[TitleID] ASC,
	[Ordering] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Episodes](
	[EpisodeID] [int] IDENTITY(1,1) NOT NULL,
	[TitleID] [int] NOT NULL,
	[Parent_TitleID] [int] NOT NULL,
	[SeasonNumber] [smallint] NULL,
	[EpisodeNumber] [smallint] NULL,
 CONSTRAINT [PK_Episodes] PRIMARY KEY CLUSTERED
(
	[EpisodeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[TitleGenres](
	[TitleGenreID] [int] IDENTITY(1,1) NOT NULL,
	[TitleID] [int] NOT NULL,
	[GenreID] [tinyint] NOT NULL,
 CONSTRAINT [PK_TitleGenres] PRIMARY KEY CLUSTERED
(
	[TitleGenreID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Genres](
	[GenreID] [tinyint] IDENTITY(1,1) NOT NULL,
	[Genre] [varchar](50) NOT NULL,
 CONSTRAINT [PK_Genres] PRIMARY KEY CLUSTERED
(
	[GenreID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Titles](
	[TitleID] [int] IDENTITY(1,1) NOT NULL,
	[TConst] [varchar](10) NOT NULL,
	[TitleTypeID] [tinyint] NOT NULL,
	[PrimaryTitle] [varchar](512) NOT NULL,
	[OriginalTitle] [varchar](512) NOT NULL,
	[IsAdult] [bit] NOT NULL,
	[StartYear] [smallint] NULL,
	[EndYear] [smallint] NULL,
	[Runtime_Minutes] [int] NULL,
 CONSTRAINT [PK_Titles] PRIMARY KEY CLUSTERED
(
	[TitleID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [AK_TConst] UNIQUE NONCLUSTERED
(
	[TConst] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[TitleAKAAttributes]  WITH CHECK ADD  CONSTRAINT [FK_TitleAKAAttributes_Attributes] FOREIGN KEY([AttributeID])
REFERENCES [dbo].[Attributes] ([AttributeID])
GO

ALTER TABLE [dbo].[TitleAKAAttributes] CHECK CONSTRAINT [FK_TitleAKAAttributes_Attributes]
GO

ALTER TABLE [dbo].[TitleAKAAttributes]  WITH CHECK ADD  CONSTRAINT [FK_TitleAKAAttributes_TitleAKAs] FOREIGN KEY([TitleAKAID])
REFERENCES [dbo].[TitleAKAs] ([TitleAKAID])
GO

ALTER TABLE [dbo].[TitleAKAAttributes] CHECK CONSTRAINT [FK_TitleAKAAttributes_TitleAKAs]
GO

ALTER TABLE [dbo].[TitleAKATypes]  WITH CHECK ADD  CONSTRAINT [FK_TitleAKATypes_TitleAKAs] FOREIGN KEY([TitleAKAID])
REFERENCES [dbo].[TitleAKAs] ([TitleAKAID])
GO

ALTER TABLE [dbo].[TitleAKATypes] CHECK CONSTRAINT [FK_TitleAKATypes_TitleAKAs]
GO

ALTER TABLE [dbo].[TitleAKATypes]  WITH CHECK ADD  CONSTRAINT [FK_TitleAKATypes_Types] FOREIGN KEY([TypeID])
REFERENCES [dbo].[Types] ([TypeID])
GO

ALTER TABLE [dbo].[TitleAKATypes] CHECK CONSTRAINT [FK_TitleAKATypes_Types]
GO

ALTER TABLE [dbo].[PersonProfessions]  WITH CHECK ADD  CONSTRAINT [FK_PersonProfessions_Persons] FOREIGN KEY([PersonID])
REFERENCES [dbo].[Persons] ([PersonID])
GO

ALTER TABLE [dbo].[PersonProfessions] CHECK CONSTRAINT [FK_PersonProfessions_Persons]
GO

ALTER TABLE [dbo].[PersonProfessions]  WITH CHECK ADD  CONSTRAINT [FK_PersonProfessions_Professions] FOREIGN KEY([ProfessionID])
REFERENCES [dbo].[Professions] ([ProfessionID])
GO

ALTER TABLE [dbo].[PersonProfessions] CHECK CONSTRAINT [FK_PersonProfessions_Professions]
GO

ALTER TABLE [dbo].[KnownFor]  WITH CHECK ADD  CONSTRAINT [FK_KnownFor_Persons] FOREIGN KEY([PersonID])
REFERENCES [dbo].[Persons] ([PersonID])
GO

ALTER TABLE [dbo].[KnownFor] CHECK CONSTRAINT [FK_KnownFor_Persons]
GO

ALTER TABLE [dbo].[KnownFor]  WITH CHECK ADD  CONSTRAINT [FK_KnownFor_Titles] FOREIGN KEY([TitleID])
REFERENCES [dbo].[Titles] ([TitleID])
GO

ALTER TABLE [dbo].[KnownFor] CHECK CONSTRAINT [FK_KnownFor_Titles]
GO

ALTER TABLE [dbo].[Ratings]  WITH CHECK ADD  CONSTRAINT [FK_Ratings_Titles] FOREIGN KEY([TitleID])
REFERENCES [dbo].[Titles] ([TitleID])
GO

ALTER TABLE [dbo].[Ratings] CHECK CONSTRAINT [FK_Ratings_Titles]
GO

ALTER TABLE [dbo].[Writers]  WITH CHECK ADD  CONSTRAINT [FK_Writers_Persons] FOREIGN KEY([PersonID])
REFERENCES [dbo].[Persons] ([PersonID])
GO

ALTER TABLE [dbo].[Writers] CHECK CONSTRAINT [FK_Writers_Persons]
GO

ALTER TABLE [dbo].[Writers]  WITH CHECK ADD  CONSTRAINT [FK_Writers_Titles] FOREIGN KEY([TitleID])
REFERENCES [dbo].[Titles] ([TitleID])
GO

ALTER TABLE [dbo].[Writers] CHECK CONSTRAINT [FK_Writers_Titles]
GO

ALTER TABLE [dbo].[Directors]  WITH CHECK ADD  CONSTRAINT [FK_Directors_Persons] FOREIGN KEY([PersonID])
REFERENCES [dbo].[Persons] ([PersonID])
GO

ALTER TABLE [dbo].[Directors] CHECK CONSTRAINT [FK_Directors_Persons]
GO

ALTER TABLE [dbo].[Directors]  WITH CHECK ADD  CONSTRAINT [FK_Directors_Titles] FOREIGN KEY([TitleID])
REFERENCES [dbo].[Titles] ([TitleID])
GO

ALTER TABLE [dbo].[Directors] CHECK CONSTRAINT [FK_Directors_Titles]
GO

ALTER TABLE [dbo].[Principals]  WITH CHECK ADD  CONSTRAINT [FK_Principals_Categories] FOREIGN KEY([CategoryID])
REFERENCES [dbo].[Categories] ([CategoryID])
GO

ALTER TABLE [dbo].[Principals] CHECK CONSTRAINT [FK_Principals_Categories]
GO

ALTER TABLE [dbo].[Principals]  WITH CHECK ADD  CONSTRAINT [FK_Principals_Persons] FOREIGN KEY([PersonID])
REFERENCES [dbo].[Persons] ([PersonID])
GO

ALTER TABLE [dbo].[Principals] CHECK CONSTRAINT [FK_Principals_Persons]
GO

ALTER TABLE [dbo].[Principals]  WITH CHECK ADD  CONSTRAINT [FK_Principals_Titles] FOREIGN KEY([TitleID])
REFERENCES [dbo].[Titles] ([TitleID])
GO

ALTER TABLE [dbo].[Principals] CHECK CONSTRAINT [FK_Principals_Titles]
GO

ALTER TABLE [dbo].[TitleAKAs]  WITH CHECK ADD  CONSTRAINT [FK_TitleAKAs_Titles] FOREIGN KEY([TitleID])
REFERENCES [dbo].[Titles] ([TitleID])
GO

ALTER TABLE [dbo].[TitleAKAs] CHECK CONSTRAINT [FK_TitleAKAs_Titles]
GO

ALTER TABLE [dbo].[Episodes]  WITH CHECK ADD  CONSTRAINT [FK_Episodes_Titles] FOREIGN KEY([TitleID])
REFERENCES [dbo].[Titles] ([TitleID])
GO

ALTER TABLE [dbo].[Episodes] CHECK CONSTRAINT [FK_Episodes_Titles]
GO

ALTER TABLE [dbo].[Episodes]  WITH CHECK ADD  CONSTRAINT [FK_Episodes_Titles_ParentTitle] FOREIGN KEY([Parent_TitleID])
REFERENCES [dbo].[Titles] ([TitleID])
GO

ALTER TABLE [dbo].[Episodes] CHECK CONSTRAINT [FK_Episodes_Titles_ParentTitle]
GO

ALTER TABLE [dbo].[TitleGenres]  WITH CHECK ADD  CONSTRAINT [FK_TitleGenres_Genres] FOREIGN KEY([GenreID])
REFERENCES [dbo].[Genres] ([GenreID])
GO

ALTER TABLE [dbo].[TitleGenres] CHECK CONSTRAINT [FK_TitleGenres_Genres]
GO

ALTER TABLE [dbo].[TitleGenres]  WITH CHECK ADD  CONSTRAINT [FK_TitleGenres_Titles] FOREIGN KEY([TitleID])
REFERENCES [dbo].[Titles] ([TitleID])
GO

ALTER TABLE [dbo].[TitleGenres] CHECK CONSTRAINT [FK_TitleGenres_Titles]
GO

ALTER TABLE [dbo].[Titles]  WITH CHECK ADD  CONSTRAINT [FK_Titles_TitleTypes] FOREIGN KEY([TitleTypeID])
REFERENCES [dbo].[TitleTypes] ([TitleTypeID])
GO

ALTER TABLE [dbo].[Titles] CHECK CONSTRAINT [FK_Titles_TitleTypes]
GO


SET IDENTITY_INSERT [dbo].[Attributes] ON
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (1, N'16mm release title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (2, N'16mm rental title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (3, N'3-D version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (4, N'3-D video title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (5, N'8mm release title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (6, N'8mm release titleshort version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (7, N'alternative spelling')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (8, N'alternative transliteration')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (9, N'American Mutoscope & Biograph catalog title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (10, N'anthology series')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (11, N'approximation of original mirrored title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (12, N'armed forces circuit title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (13, N'Bable dialect title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (14, N'Berlin film festival title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (15, N'Bilbao festival title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (16, N'bootleg title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (17, N'bootleg titleX-rated version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (18, N'bowdlerized title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (19, N'cable TV title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (20, N'cable TV titlecut version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (21, N'Cannes festival title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (22, N'censored version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (23, N'closing credits title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (24, N'closing credits titlepre-release title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (25, N'complete title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (26, N'copyright title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (27, N'correct transliteration')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (28, N'cut version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (29, N'daytime version title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (30, N'director''s cut')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (31, N'dubbed version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (32, N'dubbed versionrecut version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (33, N'DVD box title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (34, N'DVD menu title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (35, N'eighteenth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (36, N'eighth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (37, N'eleventh season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (38, N'English translation of working title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (39, N'english transliteration')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (40, N'expansion title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (41, N'fake working title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (42, N'fifteenth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (43, N'fifth part title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (44, N'fifth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (45, N'first episode title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (46, N'first episodes title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (47, N'first part title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (48, N'first season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (49, N'first segment title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (50, N'fortieth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (51, N'fourteenth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (52, N'fourth part title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (53, N'fourth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (54, N'fourth season titlerecut version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (55, N'game box title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (56, N'GameCube version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (57, N'Hakka dialect title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (58, N'IMAX version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (59, N'IMAX versionpromotional title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (60, N'incorrect title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (61, N'informal alternative title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (62, N'informal English title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (63, N'informal literal English title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (64, N'informal literal title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (65, N'informal short title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (66, N'informal title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (67, N'informal titleliteral title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (68, N'last season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (69, N'late Sunday edition')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (70, N'LD title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (71, N'literal English title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (72, N'literal French title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (73, N'literal title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (74, N'literal translation of working title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (75, N'Locarno film festival title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (76, N'long new title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (77, N'long title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (78, N'longer version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (79, N'Los Angeles premiere title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (80, N'Los Angeles première title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (81, N'MIFED title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (82, N'modern translation')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (83, N'new syndication title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (84, N'new title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (85, N'nineteenth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (86, N'ninth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (87, N'non-modified Hepburn romanization')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (88, N'original pilot title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (89, N'original script title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (90, N'original subtitled version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (91, N'orthographically correct title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (92, N'Pay-TV title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (93, N'PC version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (94, N'POLart')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (95, N'poster title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (96, N'poster titlevideo box title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (97, N'premiere title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (98, N'première title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (99, N'pre-release title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (100, N'promotional abbreviation')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (101, N'promotional title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (102, N'racier version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (103, N'recut version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (104, N'redubbed comic version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (105, N'reissue title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (106, N'reissue titleadded framing sequences and narration in Yiddish')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (107, N'reissue titlecut version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (108, N'reissue titleracier version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (109, N'reissue titlerecut version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (110, N'reissue titleshort version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (111, N'reissue titleYiddish dubbed')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (112, N'reissue titleYIVO translation')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (113, N'rerun title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (114, N'rerun titlelonger version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (115, N'restored version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (116, N'review title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (117, N'R-rated version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (118, N'rumored')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (119, N'second copyright title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (120, N'second part title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (121, N'second part title8mm release title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (122, N'second season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (123, N'second segment title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (124, N'segment title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (125, N'series title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (126, N'seventeenth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (127, N'seventh season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (128, N'short title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (129, N'short version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (130, N'silent version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (131, N'sixteenth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (132, N'sixth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (133, N'soft porn version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (134, N'subtitle')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (135, N'summer title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (136, N'syndication title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (137, N'teaser title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (138, N'tenth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (139, N'theatrical title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (140, N'third and fourth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (141, N'third part title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (142, N'third season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (143, N'third segment title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (144, N'thirteenth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (145, N'thirteenth season titlepromotional title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (146, N'thirtieth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (147, N'thirtyeighth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (148, N'thirtyfifth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (149, N'thirtyfirst season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (150, N'thirtyfourth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (151, N'thirtyninth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (152, N'thirtysecond season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (153, N'thirtyseventh season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (154, N'thirtysixth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (155, N'thirtythird season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (156, N'title for episodes with guest hosts')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (157, N'trailer title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (158, N'transliterated title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (159, N'TV listings title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (160, N'twelfth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (161, N'twentieth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (162, N'twentyeighth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (163, N'twentyfifth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (164, N'twentyfirst season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (165, N'twentyfourth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (166, N'twentyninth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (167, N'twentysecond season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (168, N'twentyseventh season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (169, N'twentysixth season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (170, N'twentythird season title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (171, N'unauthorized video title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (172, N'uncensored intended title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (173, N'Venice film festival title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (174, N'video box title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (175, N'video box titlecut version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (176, N'video box titleorthographically correct title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (177, N'video box titlePOLart')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (178, N'video catalogue title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (179, N'video CD title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (180, N'videogame episode')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (181, N'weekend title')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (182, N'X-rated version')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (183, N'Yiddish dubbed')
GO
INSERT [dbo].[Attributes] ([AttributeID], [Attribute]) VALUES (184, N'YIVO translation')
GO
SET IDENTITY_INSERT [dbo].[Attributes] OFF
GO
SET IDENTITY_INSERT [dbo].[Categories] ON
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (1, N'actor')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (2, N'actress')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (3, N'archive_footage')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (4, N'archive_sound')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (5, N'casting_director')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (6, N'cinematographer')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (7, N'composer')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (8, N'director')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (9, N'editor')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (10, N'producer')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (11, N'production_designer')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (12, N'self')
GO
INSERT [dbo].[Categories] ([CategoryID], [Category]) VALUES (13, N'writer')
GO
SET IDENTITY_INSERT [dbo].[Categories] OFF
GO
SET IDENTITY_INSERT [dbo].[Genres] ON
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (1, N'Action')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (2, N'Adult')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (3, N'Adventure')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (4, N'Animation')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (5, N'Biography')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (6, N'Comedy')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (7, N'Crime')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (8, N'Documentary')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (9, N'Drama')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (10, N'Family')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (11, N'Fantasy')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (12, N'Film-Noir')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (13, N'Game-Show')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (14, N'History')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (15, N'Horror')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (16, N'Music')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (17, N'Musical')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (18, N'Mystery')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (19, N'News')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (20, N'Reality-TV')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (21, N'Romance')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (22, N'Sci-Fi')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (23, N'Short')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (24, N'Sport')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (25, N'Talk-Show')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (26, N'Thriller')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (27, N'War')
GO
INSERT [dbo].[Genres] ([GenreID], [Genre]) VALUES (28, N'Western')
GO
SET IDENTITY_INSERT [dbo].[Genres] OFF
GO
SET IDENTITY_INSERT [dbo].[Professions] ON
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (1, N'accountant')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (2, N'actor')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (3, N'actress')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (4, N'animation_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (5, N'archive_footage')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (6, N'archive_sound')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (7, N'art_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (8, N'art_director')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (9, N'assistant')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (10, N'assistant_director')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (11, N'camera_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (12, N'casting_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (13, N'casting_director')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (14, N'choreographer')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (15, N'cinematographer')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (16, N'composer')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (17, N'costume_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (18, N'costume_designer')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (19, N'director')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (20, N'editor')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (21, N'editorial_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (22, N'electrical_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (23, N'executive')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (24, N'legal')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (25, N'location_management')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (26, N'make_up_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (27, N'manager')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (28, N'miscellaneous')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (29, N'music_artist')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (30, N'music_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (31, N'podcaster')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (32, N'producer')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (33, N'production_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (34, N'production_designer')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (35, N'production_manager')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (36, N'publicist')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (37, N'script_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (38, N'set_decorator')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (39, N'sound_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (40, N'soundtrack')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (41, N'special_effects')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (42, N'stunts')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (43, N'talent_agent')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (44, N'transportation_department')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (45, N'visual_effects')
GO
INSERT [dbo].[Professions] ([ProfessionID], [Profession]) VALUES (46, N'writer')
GO
SET IDENTITY_INSERT [dbo].[Professions] OFF
GO
SET IDENTITY_INSERT [dbo].[TitleTypes] ON
GO
INSERT [dbo].[TitleTypes] ([TitleTypeID], [TitleType]) VALUES (1, N'movie')
GO
INSERT [dbo].[TitleTypes] ([TitleTypeID], [TitleType]) VALUES (2, N'short')
GO
INSERT [dbo].[TitleTypes] ([TitleTypeID], [TitleType]) VALUES (3, N'tvSeries')
GO
INSERT [dbo].[TitleTypes] ([TitleTypeID], [TitleType]) VALUES (4, N'tvShort')
GO
INSERT [dbo].[TitleTypes] ([TitleTypeID], [TitleType]) VALUES (5, N'tvEpisode')
GO
INSERT [dbo].[TitleTypes] ([TitleTypeID], [TitleType]) VALUES (6, N'tvMiniSeries')
GO
INSERT [dbo].[TitleTypes] ([TitleTypeID], [TitleType]) VALUES (7, N'tvMovie')
GO
INSERT [dbo].[TitleTypes] ([TitleTypeID], [TitleType]) VALUES (8, N'tvPilot')
GO
INSERT [dbo].[TitleTypes] ([TitleTypeID], [TitleType]) VALUES (9, N'tvSpecial')
GO
INSERT [dbo].[TitleTypes] ([TitleTypeID], [TitleType]) VALUES (10, N'video')
GO
INSERT [dbo].[TitleTypes] ([TitleTypeID], [TitleType]) VALUES (11, N'videoGame')
GO
SET IDENTITY_INSERT [dbo].[TitleTypes] OFF
GO
SET IDENTITY_INSERT [dbo].[Types] ON
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (1, N'alternative')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (2, N'alternativefestival')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (3, N'alternativetv')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (4, N'alternativevideo')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (5, N'dvd')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (6, N'dvdalternative')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (7, N'dvdvideo')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (8, N'festival')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (9, N'imdbDisplay')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (10, N'imdbDisplaydvd')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (11, N'imdbDisplayfestival')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (12, N'imdbDisplaytv')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (13, N'imdbDisplayvideo')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (14, N'imdbDisplayworking')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (15, N'original')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (16, N'tv')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (17, N'tvvideo')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (18, N'video')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (19, N'working')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (20, N'workingalternative')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (21, N'workingfestival')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (22, N'workingtv')
GO
INSERT [dbo].[Types] ([TypeID], [Type]) VALUES (23, N'workingvideo')
GO
SET IDENTITY_INSERT [dbo].[Types] OFF
GO
