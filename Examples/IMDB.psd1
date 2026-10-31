@{
	About = @{
		Name = 'IMDB Data Import/Export Definition'
		Version = '1.0.0'
		Author = 'Your Name'
		Description = 'Data import and export definitions for IMDB dataset from non-commercial datasets from https://developer.imdb.com/non-commercial-datasets/'
	}
	Export = @{
		Persons = @{
			Description = 'Persons'
			OutputObject = @{
				'Property' = @(
					@{Name="nconst";Expression={$_."NConst"}}
					@{Name="primaryName";Expression={$_."PrimaryName"}}
					@{Name="birthYear";Expression={if ($null -eq $_.BirthYear) {'\N'} else {$_.BirthYear}}}
					@{Name="deathYear";Expression={if ($null -eq $_.DeathYear) {'\N'} else {$_.DeathYear}}}
					@{Name="primaryProfession";Expression={if ($null -eq $_.PrimaryProfession) {'\N'} else {$_.PrimaryProfession}}}
					@{Name="knownForTitles";Expression={if ($null -eq $_.KnownForTitles) {'\N'} else {$_.KnownForTitles}}}
				)
			}
			SqlDataAdapterCommandSet = @{
				Select = @{
					CommandText = 'SELECT NConst
					,	PrimaryName
					,	BirthYear
					,	DeathYear
					,	NULL AS PrimaryProfession
					,	NULL AS KnownForTitles
					FROM Persons p;'
				}
			}
		}
		Ratings = @{
			Description = 'Ratings'
			OutputObject = @{
				'Property' = @(
					@{Name="tconst";Expression={$_.TConst}}
					@{Name="averageRating";Expression={$_.AverageRating}}
					@{Name="numVotes";Expression={$_.NumberOfVotes}}
				)
			}
			SqlDataAdapterCommandSet = @{
				Select = @{
					CommandText = 'SELECT t.TConst
					,	AverageRating
					,	NumberOfVotes
					FROM Ratings r
					INNER JOIN Titles t ON r.TitleID = t.TitleID;'
				}
			}
		}
		TitleAKAs = @{
			Description = 'TitleAKAs'
			OutputObject = @{
				'Property' = @(
					@{Name="titleId";Expression={$_.TConst}}
					@{Name="ordering";Expression={$_.Ordering}}
					@{Name="title";Expression={$_.Title}}
					@{Name="region";Expression={if ($null -eq $_.Region) {'\N'} else {$_.Region}}}
					@{Name="language";Expression={if ($null -eq $_.Language) {'\N'} else {$_.Language}}}
					@{Name="types";Expression={if ($null -eq $_.Types) {'\N'} else {$_.Types}}}
					@{Name="attributes";Expression={if ($null -eq $_.Attributes) {'\N'} else {$_.Attributes}}}
					@{Name="isOriginalTitle";Expression={switch ($_.IsOriginalTitle) {"$([DBNull]::Value)" {'\N'} 1 {1} Default {0}}}}
				)
			}
			SqlDataAdapterCommandSet = @{
				Select = @{
					CommandText = 'SELECT t.TConst
					,	a.Ordering
					,	a.Title
					,	a.Region
					,	a.Language
					,	NULL AS Types
					,	NULL AS Attributes
					,	a.IsOriginalTitle
					FROM TitleAKAs a
					INNER JOIN Titles t ON a.TitleID = t.TitleID;'
				}
			}
		}
		Titles = @{
			Description = 'Titles'
			OutputObject = @{
				'Property' = @(
					@{Name="tconst";Expression={$_.TConst}}
					@{Name="titleType";Expression={$_.TitleType}}
					@{Name="primaryTitle";Expression={$_.PrimaryTitle}}
					@{Name="originalTitle";Expression={$_.OriginalTitle}}
					@{Name="isAdult";Expression={switch ($_.IsAdult) {"$([DBNull]::Value)" {'\N'} 1 {1} Default {0}}}}
					@{Name="startYear";Expression={if ($null -eq $_.StartYear) {'\N'} else {$_.StartYear}}}
					@{Name="endYear";Expression={if ($null -eq $_.EndYear) {'\N'} else {$_.EndYear}}}
					@{Name="runtimeMinutes";Expression={if ($null -eq $_.RuntimeMinutes) {'\N'} else {$_.RuntimeMinutes}}}
					@{Name="genres";Expression={if ($null -eq $_.Genres) {'\N'} else {$_.Genres}}}
				)
			}
			SqlDataAdapterCommandSet = @{
				Select = @{
					CommandText = 'SELECT t.TConst
					,	tt.TitleType
					,	t.PrimaryTitle
					,	t.OriginalTitle
					,	t.IsAdult
					,	t.StartYear
					,	t.EndYear
					,	t.Runtime_Minutes
					,	NULL AS Genres
					FROM Titles t
					INNER JOIN TitleTypes tt ON t.TitleTypeID = tt.TitleTypeID;'
				}
			}
		}
	}
	Import = @{
		AKAs = @{
			Description = 'Bulk insert for title.akas.tsv'

			BatchSize = 1000
			EnableStreaming = $false
			NotifyAfter = 5000
			SqlBulkCopyOptions = 'Default'

			InputColumns = @(
				@{Name = 'titleId'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'ordering'; ValidateRange = @(0, 255); DataType = 'System.Int32'}
				@{Name = 'title'; ValidatePattern = '^.{1,512}$'}
				@{Name = 'region'; ValidatePattern = '^.{1,64}$'}
				@{Name = 'language'; ValidatePattern = '^.{1,64}$'}
				@{Name = 'types'; ValidatePattern = '^.{1,256}$'}
				@{Name = 'attributes'; ValidatePattern = '^.{1,256}$'}
				@{Name = 'isOriginalTitle'; ValidatePattern = '^[01]{1}$'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="titleId";Expression={$_.titleId}},
					@{Name="ordering";Expression={$_.ordering}},
					@{Name="title";Expression={$_.title}},
					@{Name="region";Expression={if ($_.region -eq '\N') { [DBNull]::Value } else { $_.region }}},
					@{Name="language";Expression={if ($_.language -eq '\N') { [DBNull]::Value } else { $_.language }}},
					@{Name="types";Expression={if ($_.types -eq '\N') { [DBNull]::Value } else { $_.types }}},
					@{Name="attributes";Expression={if ($_.attributes -eq '\N') { [DBNull]::Value } else { $_.attributes }}},
					@{Name="isOriginalTitle";Expression={if ($_.isOriginalTitle -eq "1") {$true} else {$false}}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'TitleAKAs'
				Columns = @(
					@{Name = 'titleId'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 10; Unique = 'False'},
					@{Name = 'ordering'; DataType = 'System.Int32'; AllowDBNull = 'False'; Unique = 'False'},
					@{Name = 'title'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 512; Unique = 'False'},
					@{Name = 'region'; DataType = 'System.String'; AllowDBNull = 'True'; MaxLength = 64; Unique = 'False'},
					@{Name = 'language'; DataType = 'System.String'; AllowDBNull = 'True'; MaxLength = 64; Unique = 'False'},
					@{Name = 'types'; DataType = 'System.String'; AllowDBNull = 'True'; MaxLength = 256; Unique = 'False'},
					@{Name = 'attributes'; DataType = 'System.String'; AllowDBNull = 'True'; MaxLength = 256; Unique = 'False'},
					@{Name = 'isOriginalTitle'; DataType = 'System.Boolean'; AllowDBNull = 'False'; Unique = 'False'}
				)
				PrimaryKeys = @('tconst', 'ordering')
			}
			ColumnMappings = @(
				@{SourceColumn = 'titleId'; DestinationColumn = 'TConst'}
				@{SourceColumn = 'ordering'; DestinationColumn = 'Ordering'}
				@{SourceColumn = 'title'; DestinationColumn = 'Title'}
				@{SourceColumn = 'region'; DestinationColumn = 'Region'}
				@{SourceColumn = 'language'; DestinationColumn = 'Language'}
				@{SourceColumn = 'types'; DestinationColumn = 'Types'}
				@{SourceColumn = 'attributes'; DestinationColumn = 'Attributes'}
				@{SourceColumn = 'isOriginalTitle'; DestinationColumn = 'IsOriginalTitle'}
			)
		}
		Crew = @{
			Description = 'Bulk insert for title.crew.tsv'

			BatchSize = 1000
			EnableStreaming = $false
			NotifyAfter = 5000
			SqlBulkCopyOptions = 'Default'

			InputColumns = @(
				@{Name = 'tconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'directors'; ValidatePattern = '^.{1,512}$'}
				@{Name = 'writers'; ValidatePattern = '^.{1,512}$'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="tconst";Expression={$_.tconst}},
					@{Name="directors";Expression={if ($_.directors -eq '\N') { [DBNull]::Value } else { $_.directors }}},
					@{Name="writers";Expression={if ($_.writers -eq '\N') { [DBNull]::Value } else { $_.writers }}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'Crew'
				Columns = @(
					@{Name = 'tconst'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 10; Unique = 'False'},
					@{Name = 'directors'; DataType = 'System.String'; AllowDBNull = 'True'; MaxLength = 512; Unique = 'False'},
					@{Name = 'writers'; DataType = 'System.String'; AllowDBNull = 'True'; MaxLength = 512; Unique = 'False'}
				)
				PrimaryKeys = @('tconst')
			}
			ColumnMappings = @(
				@{SourceColumn = 'tconst'; DestinationColumn = 'TConst'}
				@{SourceColumn = 'directors'; DestinationColumn = 'Directors'}
				@{SourceColumn = 'writers'; DestinationColumn = 'Writers'}
			)
		}
		Episodes = @{
			Description = 'Bulk insert for title.episodes.tsv'

			BatchSize = 1000
			EnableStreaming = $false
			NotifyAfter = 5000
			SqlBulkCopyOptions = 'Default'

			InputColumns = @(
				@{Name = 'tconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'parentTconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'seasonNumber'; ValidatePattern = '^(\d{1,4}|\\N)$'}
				@{Name = 'episodeNumber'; ValidatePattern = '^(\d{1,5}|\\N)$'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="tconst";Expression={$_.tconst}},
					@{Name="parentTconst";Expression={$_.parentTconst}},
					@{Name="seasonNumber";Expression={if ($_.seasonNumber -eq '\N') { [DBNull]::Value } else { [int16]$_.seasonNumber }}},
					@{Name="episodeNumber";Expression={if ($_.episodeNumber -eq '\N') { [DBNull]::Value } else { [int16]$_.episodeNumber }}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'Episodes'
				Columns = @(
					@{Name = 'tconst'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 10; Unique = 'False'},
					@{Name = 'parentTconst'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 10; Unique = 'False'},
					@{Name = 'seasonNumber'; DataType = 'System.Int16'; AllowDBNull = 'False'; Unique = 'False'},
					@{Name = 'episodeNumber'; DataType = 'System.Int16'; AllowDBNull = 'False'; Unique = 'False'}
				)
				PrimaryKeys = @('tconst')
			}
			ColumnMappings = @(
				@{SourceColumn = 'tconst'; DestinationColumn = 'TConst'}
				@{SourceColumn = 'parentTconst'; DestinationColumn = 'ParentTConst'}
				@{SourceColumn = 'seasonNumber'; DestinationColumn = 'SeasonNumber'}
				@{SourceColumn = 'episodeNumber'; DestinationColumn = 'EpisodeNumber'}
			)
		}
		Names = @{
			Description = 'Bulk insert for name.basics.tsv'

			BatchSize = 1000
			EnableStreaming = $false
			NotifyAfter = 5000
			SqlBulkCopyOptions = 'Default'

			InputColumns = @(
				@{Name = 'nconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'primaryName'; ValidatePattern = '^.{1,128}$'}
				@{Name = 'birthYear'; ValidatePattern = '^(\d{1,4}|\\N)$'}
				@{Name = 'deathYear'; ValidatePattern = '^(\d{2,4}|\\N)$'}
				@{Name = 'primaryProfession'; ValidatePattern = '^.{1,128}$'}
				@{Name = 'knownForTitles'; ValidatePattern = '^.{1,64}$'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="nconst";Expression={$_.nconst}},
					@{Name="primaryName";Expression={$_.primaryName}},
					@{Name="birthYear";Expression={if ($_.birthYear -eq '\N') { [DBNull]::Value } else { [int16]$_.birthYear }}},
					@{Name="deathYear";Expression={if ($_.deathYear -eq '\N') { [DBNull]::Value } else { [int16]$_.deathYear }}},
					@{Name="primaryProfession";Expression={if ($_.primaryProfession -eq '\N') { [DBNull]::Value } else { $_.primaryProfession }}},
					@{Name="knownForTitles";Expression={if ($_.knownForTitles -eq '\N') { [DBNull]::Value } else { $_.knownForTitles }}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'NameBasics'
				Columns = @(
					@{Name = 'nconst'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 10; Unique = 'False'},
					@{Name = 'primaryName'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 128; Unique = 'False'},
					@{Name = 'birthYear'; DataType = 'System.Int16'; AllowDBNull = 'True'; Unique = 'False'},
					@{Name = 'deathYear'; DataType = 'System.Int16'; AllowDBNull = 'True'; Unique = 'False'},
					@{Name = 'primaryProfession'; DataType = 'System.String'; AllowDBNull = 'True'; MaxLength = 128; Unique = 'False'},
					@{Name = 'knownForTitles'; DataType = 'System.String'; AllowDBNull = 'True'; MaxLength = 64; Unique = 'False'}
				)
				PrimaryKeys = @('NConst')
			}
			ColumnMappings = @(
				@{SourceColumn = 'nconst'; DestinationColumn = 'NConst'}
				@{SourceColumn = 'primaryName'; DestinationColumn = 'PrimaryName'}
				@{SourceColumn = 'birthYear'; DestinationColumn = 'BirthYear'}
				@{SourceColumn = 'deathYear'; DestinationColumn = 'DeathYear'}
				@{SourceColumn = 'primaryProfession'; DestinationColumn = 'PrimaryProfession'}
				@{SourceColumn = 'knownForTitles'; DestinationColumn = 'KnownForTitles'}
			)
		}
		Principals = @{
			Description = 'Bulk insert for title.principals.tsv'

			BatchSize = 1000
			EnableStreaming = $false
			NotifyAfter = 5000
			SqlBulkCopyOptions = 'Default'

			InputColumns = @(
				@{Name = 'tconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'ordering'; ValidateRange = @(0, 255); DataType = 'System.Int32'}
				@{Name = 'nconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'category'; ValidatePattern = '^.{1,64}$'}
				@{Name = 'job'; ValidatePattern = '^.{1,256}$'}
				@{Name = 'characters'; ValidatePattern = '^.{1,512}$'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="tconst";Expression={$_.tconst}},
					@{Name="ordering";Expression={$_.ordering}},
					@{Name="nconst";Expression={$_.nconst}},
					@{Name="category";Expression={$_.category}},
					@{Name="job";Expression={if ($_.job -eq '\N') { [DBNull]::Value } else { $_.job }}},
					@{Name="characters";Expression={if ($_.characters -eq '\N') { [DBNull]::Value } else { $_.characters }}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'Principals'
				Columns = @(
					@{Name = 'tconst'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 10; Unique = 'False'},
					@{Name = 'ordering'; DataType = 'System.Int32'; AllowDBNull = 'False'; Unique = 'False'},
					@{Name = 'nconst'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 10; Unique = 'False'},
					@{Name = 'category'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 64; Unique = 'False'},
					@{Name = 'job'; DataType = 'System.String'; AllowDBNull = 'True'; MaxLength = 256; Unique = 'False'},
					@{Name = 'characters'; DataType = 'System.String'; AllowDBNull = 'True'; MaxLength = 512; Unique = 'False'}
				)
				PrimaryKeys = @('TConst', 'Ordering', 'NConst')
			}
			ColumnMappings = @(
				@{SourceColumn='tconst'; DestinationColumn='TConst'}
				@{SourceColumn='ordering'; DestinationColumn='Ordering'}
				@{SourceColumn='nconst'; DestinationColumn='NConst'}
				@{SourceColumn='category'; DestinationColumn='Category'}
				@{SourceColumn='job'; DestinationColumn='Job'}
				@{SourceColumn='characters'; DestinationColumn='Characters'}
			)

		}
		Ratings = @{
			Description = 'Bulk insert for title.ratings.tsv'

			BatchSize = 1000
			EnableStreaming = $false
			NotifyAfter = 5000
			SqlBulkCopyOptions = 'Default'

			InputColumns = @(
				@{Name = 'tconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'averageRating'; ValidateRange = @(0, 10); DataType = 'System.Decimal'}
				@{Name = 'numVotes'; ValidateRange = @(0, 2147483647); DataType = 'System.Int32'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="tconst";Expression={$_.tconst}},
					@{Name="averageRating";Expression={$_.averageRating}},
					@{Name="numVotes";Expression={$_.numVotes}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'Ratings'
				Columns = @(
					@{Name = 'tconst'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 10; Unique = 'False'},
					@{Name = 'averageRating'; DataType = 'System.Decimal'; AllowDBNull = 'False'; Unique = 'False'},
					@{Name = 'numVotes'; DataType = 'System.Int32'; AllowDBNull = 'False'; Unique = 'False'}
				)
				PrimaryKeys = @('tconst')
			}
			ColumnMappings = @(
				@{SourceColumn = 'tconst'; DestinationColumn = 'TConst'}
				@{SourceColumn = 'averageRating'; DestinationColumn = 'AverageRating'}
				@{SourceColumn = 'numVotes'; DestinationColumn = 'NumberOfVotes'}
			)
		}
		Titles = @{
			Description = 'Bulk insert for title.basics.tsv'

			BatchSize = 1000
			EnableStreaming = $false
			NotifyAfter = 5000
			SqlBulkCopyOptions = 'Default'

			InputColumns = @(
				@{Name = 'tconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{
					Name = 'titleType'
					ValidateSet = @(
						'movie'
						'short'
						'tvMiniSeries'
						'tvMovie'
						'tvEpisode'
						'tvPilot'
						'tvSeries'
						'tvShort'
						'tvSpecial'
						'video'
						'videoGame'
					)
				}
				@{Name = 'primaryTitle'; ValidatePattern = '^.{1,512}$'}
				@{Name = 'originalTitle'; ValidatePattern = '^.{1,512}$'}
				@{Name = 'isAdult'; ValidatePattern = '^[01]{1}$'}
				@{Name = 'startYear'; ValidatePattern = '^(\d{1,4}|\\N)$'}
				@{Name = 'endYear'; ValidatePattern = '^(\d{1,4}|\\N)$'}
				@{Name = 'runtimeMinutes'; ValidatePattern = '^(\d{1,9}|\\N)$'}
				@{Name = 'genres'; ValidatePattern = '^.{1,1024}$'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="tconst";Expression={$_.tconst}},
					@{Name="titleType";Expression={$_.titleType}},
					@{Name="primaryTitle";Expression={$_.primaryTitle}},
					@{Name="originalTitle";Expression={$_.originalTitle}},
					@{Name="isAdult";Expression={if ($_.isAdult -eq "1") {$true} else {$false}}},
					@{Name="startYear";Expression={if ($_.startYear -eq '\N') { [DBNull]::Value } else { [int16]$_.startYear }}},
					@{Name="endYear";Expression={if ($_.endYear -eq '\N') { [DBNull]::Value } else { [int16]$_.endYear }}},
					@{Name="runtimeMinutes";Expression={if ($_.runtimeMinutes -eq '\N') { [DBNull]::Value } else { [int32]$_.runtimeMinutes }}},
					@{Name="genres";Expression={if ($_.genres -eq '\N') { [DBNull]::Value } else { $_.genres }}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'TitleBasics'
				Columns = @(
					@{Name = 'tconst'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 10; Unique = 'False'},
					@{Name = 'titleType'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 16; Unique = 'False'},
					@{Name = 'primaryTitle'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 512; Unique = 'False'},
					@{Name = 'originalTitle'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 512; Unique = 'False'},
					@{Name = 'isAdult'; DataType = 'System.Boolean'; AllowDBNull = 'False'; Unique = 'False'},
					@{Name = 'startYear'; DataType = 'System.Int16'; AllowDBNull = 'True'; Unique = 'False'},
					@{Name = 'endYear'; DataType = 'System.Int16'; AllowDBNull = 'True'; Unique = 'False'},
					@{Name = 'runtimeMinutes'; DataType = 'System.Int32'; AllowDBNull = 'True'; Unique = 'False'},
					@{Name = 'genres'; DataType = 'System.String'; AllowDBNull = 'True'; MaxLength = 1024; Unique = 'False'}
				)
				PrimaryKeys = @('TConst')
			}
			ColumnMappings = @(
				@{SourceColumn = 'tconst'; DestinationColumn = 'TConst'}
				@{SourceColumn = 'titleType'; DestinationColumn = 'TitleType'}
				@{SourceColumn = 'primaryTitle'; DestinationColumn = 'PrimaryTitle'}
				@{SourceColumn = 'originalTitle'; DestinationColumn = 'OriginalTitle'}
				@{SourceColumn = 'isAdult'; DestinationColumn = 'IsAdult'}
				@{SourceColumn = 'startYear'; DestinationColumn = 'StartYear'}
				@{SourceColumn = 'endYear'; DestinationColumn = 'EndYear'}
				@{SourceColumn = 'runtimeMinutes'; DestinationColumn = 'RuntimeMinutes'}
				@{SourceColumn = 'genres'; DestinationColumn = 'Genres'}
			)
		}
	}
	Merge = @{
		Episodes = @{
			Description = 'Episodes'
			InputColumns = @(
				@{Name = 'tconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'parentTconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'seasonNumber'; ValidatePattern = '^(\d{1,4}|\\N)$'}
				@{Name = 'episodeNumber'; ValidatePattern = '^(\d{1,5}|\\N)$'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="TConst";Expression={$_.tconst}},
					@{Name="ParentTConst";Expression={$_.parentTconst}},
					@{Name="SeasonNumber";Expression={if ($_.seasonNumber -eq '\N') { [DBNull]::Value } else { [int16]$_.seasonNumber }}},
					@{Name="EpisodeNumber";Expression={if ($_.episodeNumber -eq '\N') { [DBNull]::Value } else { [int16]$_.episodeNumber }}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'Episodes'
				PrimaryKeys = @('TConst')
			}
			SqlDataAdapterCommandSet = @{
				Select = @{
					CommandText = 'SELECT t.TConst
					,	pt.TConst AS ParentTConst
					,	e.SeasonNumber
					,	e.EpisodeNumber
					FROM Episodes e
					INNER JOIN Titles t ON e.TitleID = t.TitleID
					INNER JOIN Titles pt ON e.Parent_TitleID = pt.TitleID;'
				}
				Insert = @{
					CommandText = 'INSERT INTO Episodes (TitleID, Parent_TitleID, SeasonNumber, EpisodeNumber)
					SELECT t.TitleID AS TitleID
					,	(SELECT TitleID FROM Titles WHERE TConst = @ParentTConst) AS Parent_TitleID
					,	@SeasonNumber AS SeasonNumber
					,	@EpisodeNumber AS EpisodeNumber
					FROM Titles t
					WHERE t.TConst = @TConst;'
					Parameters = @(
						@{
							ParameterName = '@TConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'TConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@ParentTConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'ParentTConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@SeasonNumber'
							SqlDbType = 'SmallInt'
							SourceColumn = 'SeasonNumber'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@EpisodeNumber'
							SqlDbType = 'SmallInt'
							SourceColumn = 'EpisodeNumber'
							SourceVersion = 'Current'
						}
					)
				}
				Update = @{
					CommandText = 'UPDATE t
					SET SeasonNumber = @SeasonNumber
					,	EpisodeNumber = @EpisodeNumber
					FROM Episodes e
					INNER JOIN Titles t ON e.TitleID = t.TitleID
					INNER JOIN Titles pt ON e.Parent_TitleID = pt.TitleID
					WHERE t.TConst = @TConst
						AND pt.TConst = @ParentTConst;'
					Parameters = @(
						@{
							ParameterName = '@TConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'TConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@ParentTConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'ParentTConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@SeasonNumber'
							SqlDbType = 'SmallInt'
							SourceColumn = 'SeasonNumber'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@EpisodeNumber'
							SqlDbType = 'SmallInt'
							SourceColumn = 'EpisodeNumber'
							SourceVersion = 'Current'
						}
					)
				}
			}
		}
		Persons = @{
			Description = 'Persons'
			InputColumns = @(
				@{Name = 'nconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'primaryName'; ValidatePattern = '^.{1,128}$'}
				@{Name = 'birthYear'; ValidatePattern = '^(\d{1,4}|\\N)$'}
				@{Name = 'deathYear'; ValidatePattern = '^(\d{2,4}|\\N)$'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="NConst";Expression={$_.nconst}},
					@{Name="PrimaryName";Expression={$_.primaryName}},
					@{Name="BirthYear";Expression={if ($_.birthYear -eq '\N') { [DBNull]::Value } else { [int16]$_.birthYear }}},
					@{Name="DeathYear";Expression={if ($_.deathYear -eq '\N') { [DBNull]::Value } else { [int16]$_.deathYear }}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'Persons'
				PrimaryKeys = @('NConst')
			}
			SqlDataAdapterCommandSet = @{
				Select = @{
					CommandText = 'SELECT NConst
					,	PrimaryName
					,	BirthYear
					,	DeathYear
					FROM Persons;'
				}
				Insert = @{
					CommandText = 'INSERT INTO Persons (NConst, PrimaryName, BirthYear, DeathYear)
					SELECT @NConst AS NConst
					,	@PrimaryName AS PrimaryName
					,	@BirthYear AS BirthYear
					,	@DeathYear AS DeathYear;'
					Parameters = @(
						@{
							ParameterName = '@NConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'NConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@PrimaryName'
							SqlDbType = 'VarChar'
							Size = 128
							SourceColumn = 'PrimaryName'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@BirthYear'
							SqlDbType = 'SmallInt'
							SourceColumn = 'BirthYear'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@DeathYear'
							SqlDbType = 'SmallInt'
							SourceColumn = 'DeathYear'
							SourceVersion = 'Current'
						}
					)
				}
				Update = @{
					CommandText = 'UPDATE p
					SET PrimaryName = @PrimaryName
					,	BirthYear = @BirthYear
					,	DeathYear = @DeathYear
					FROM Persons p
					WHERE p.NConst = @NConst;'
					Parameters = @(
						@{
							ParameterName = '@NConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'NConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@PrimaryName'
							SqlDbType = 'VarChar'
							Size = 128
							SourceColumn = 'PrimaryName'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@BirthYear'
							SqlDbType = 'SmallInt'
							SourceColumn = 'BirthYear'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@DeathYear'
							SqlDbType = 'SmallInt'
							SourceColumn = 'DeathYear'
							SourceVersion = 'Current'
						}
					)
				}
			}
		}
		Principals = @{
			Description = 'Principals'
			InputColumns = @(
				@{Name = 'tconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'ordering'; ValidateRange = @(0, 255); DataType = 'System.Int32'}
				@{Name = 'nconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'category'; ValidatePattern = '^.{1,50}$'}
				@{Name = 'job'; ValidatePattern = '^.{1,320}$'}
				@{Name = 'characters'; ValidatePattern = '^.{1,512}$'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="TConst";Expression={$_.tconst}},
					@{Name="Ordering";Expression={$_.ordering}},
					@{Name="NConst";Expression={$_.nconst}},
					@{Name="Category";Expression={$_.category}},
					@{Name="Job";Expression={if ($_.job -eq '\N') { [DBNull]::Value } else { $_.job }}},
					@{Name="Characters";Expression={if ($_.characters -eq '\N') { [DBNull]::Value } else { $_.characters }}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'Principals'
				PrimaryKeys = @('TConst', 'Ordering')
			}
			SqlDataAdapterCommandSet = @{
				Select = @{
					CommandText = 'SELECT t.TConst
					,	pr.Ordering
					,	p.NConst
					,	c.Category
					,	pr.Job
					,	pr.Characters
					FROM Principals pr
					INNER JOIN Titles t ON pr.TitleID = t.TitleID
					INNER JOIN Persons p ON pr.PersonID = p.PersonID
					LEFT JOIN Categories c ON pr.CategoryID = c.CategoryID;'
				}
				Insert = @{
					CommandText = 'INSERT INTO Principals (TitleID, Ordering, PersonID, CategoryID, Job, Characters)
					SELECT (SELECT TitleID FROM Titles WHERE TConst = @TConst) AS TitleID
					,	@Ordering AS Ordering
					,	(SELECT PersonID FROM Persons WHERE NConst = @NConst) AS PersonID
					,	(SELECT CategoryID FROM Categories WHERE Category = @Category) AS CategoryID
					,	@Job AS Job
					,	@Characters AS Characters;'
					Parameters = @(
						@{
							ParameterName = '@TConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'TConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@Ordering'
							SqlDbType = 'TinyInt'
							SourceColumn = 'Ordering'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@NConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'NConst'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Category'
							SqlDbType = 'VarChar'
							Size = 50
							SourceColumn = 'Category'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Job'
							SqlDbType = 'VarChar'
							Size = 320
							SourceColumn = 'Job'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Characters'
							SqlDbType = 'VarChar'
							Size = 512
							SourceColumn = 'Characters'
							SourceVersion = 'Current'
						}
					)
				}
				Update = @{
					CommandText = 'UPDATE pr
					SET PersonID = (SELECT PersonID FROM Persons WHERE NConst = @NConst)
					,	CategoryID = (SELECT CategoryID FROM Categories WHERE Category = @Category)
					,	Job = @Job
					,	Characters = @Characters
					FROM Principals pr
					INNER JOIN Titles t ON pr.TitleID = t.TitleID
					WHERE t.TConst = @TConst
						AND pr.Ordering = @Ordering;'
					Parameters = @(
						@{
							ParameterName = '@TConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'TConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@Ordering'
							SqlDbType = 'TinyInt'
							SourceColumn = 'Ordering'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@NConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'NConst'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Category'
							SqlDbType = 'VarChar'
							Size = 50
							SourceColumn = 'Category'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Job'
							SqlDbType = 'VarChar'
							Size = 320
							SourceColumn = 'Job'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Characters'
							SqlDbType = 'VarChar'
							Size = 512
							SourceColumn = 'Characters'
							SourceVersion = 'Current'
						}
					)
				}
			}
		}
		Ratings = @{
			Description = 'Ratings'
			InputColumns = @(
				@{Name = 'tconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'averageRating'; ValidateRange = @(0, 10); DataType = 'System.Decimal'}
				@{Name = 'numVotes'; ValidateRange = @(0, 2147483647); DataType = 'System.Int32'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="TConst";Expression={$_.tconst}},
					@{Name="AverageRating";Expression={$_.averageRating}},
					@{Name="NumberOfVotes";Expression={$_.numVotes}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'Ratings'
				PrimaryKeys = @('TConst')
			}
			SqlDataAdapterCommandSet = @{
				Select = @{
					CommandText = 'SELECT t.TConst
					,	r.AverageRating
					,	r.NumberOfVotes
					FROM Ratings r
					INNER JOIN Titles t ON r.TitleID = t.TitleID;'
				}
				Insert = @{
					CommandText = 'INSERT INTO Ratings (TitleID, AverageRating, NumberOfVotes)
					SELECT t.TitleID
					,	@AverageRating AS AverageRating
					,	@NumberOfVotes AS NumberOfVotes
					FROM Titles t
					WHERE t.TConst = @TConst;'
					Parameters = @(
						@{
							ParameterName = '@TConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'TConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@AverageRating'
							SqlDbType = 'Decimal'
							Precision = 9
							Scale = 4
							SourceColumn = 'AverageRating'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@NumberOfVotes'
							SqlDbType = 'Int'
							SourceColumn = 'NumberOfVotes'
							SourceVersion = 'Current'
						}
					)
				}
				Update = @{
					CommandText = 'UPDATE r
					SET AverageRating = @AverageRating
					,	NumberOfVotes = @NumberOfVotes
					FROM Ratings r
					INNER JOIN Titles t ON r.TitleID = t.TitleID
					WHERE t.TConst = @TConst;'
					Parameters = @(
						@{
							ParameterName = '@TConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'TConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@AverageRating'
							SqlDbType = 'Decimal'
							Precision = 9
							Scale = 4
							SourceColumn = 'AverageRating'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@NumberOfVotes'
							SqlDbType = 'Int'
							SourceColumn = 'NumberOfVotes'
							SourceVersion = 'Current'
						}
					)
				}
			}
		}
		TitleAKAs =@{
			Description = 'TitleAKAs'
			InputColumns = @(
				@{Name = 'titleID'; ValidatePattern = '^[\w*]{1,10}$'}
				@{Name = 'ordering'; ValidateRange = @(0, 255); DataType = 'System.Decimal'}
				@{Name = 'title'; ValidatePattern = '^.{1,1024}$'}
				@{Name = 'region'; ValidatePattern = '^.{1,50}$'}
				@{Name = 'language'; ValidatePattern = '^.{1,50}$'}
				@{Name = 'isOriginalTitle'; ValidatePattern = '^[01]{1}$'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="TConst";Expression={$_.titleID}},
					@{Name="Ordering";Expression={$_.ordering}},
					@{Name="Title";Expression={$_.title}},
					@{Name="Region";Expression={if ($_.region -eq '\N') { [DBNull]::Value } else { $_.region }}},
					@{Name="Language";Expression={if ($_.language -eq '\N') { [DBNull]::Value } else { $_.language }}},
					@{Name="IsOriginalTitle";Expression={if ($_.isOriginalTitle -eq "1") {$true} else {$false}}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'TitleAKAs'
				PrimaryKeys = @('TConst', 'Ordering')
			}
			SqlDataAdapterCommandSet = @{
				Select = @{
					CommandText = 'SELECT t.TConst
					,	a.Ordering
					,	a.Title
					,	a.Region
					,	a.Language
					,	a.IsOriginalTitle
					FROM TitleAKAs a
					INNER JOIN Titles t ON a.TitleID = t.TitleID;'
				}
				Insert = @{
					CommandText = 'INSERT INTO TitleAKAs (TitleID, Ordering, Title, Region, Language, IsOriginalTitle)
					SELECT TitleID
					,	@Ordering AS Ordering
					,	@Title AS Title
					,	@Region AS Region
					,	@Language AS Language
					,	@IsOriginalTitle AS IsOriginalTitle
					FROM Titles
					WHERE TConst = @TConst;'
					Parameters = @(
						@{
							ParameterName = '@TConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'TConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@Ordering'
							SqlDbType = 'tinyint'
							SourceColumn = 'Ordering'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@Title'
							SqlDbType = 'VarChar'
							Size = 1024
							SourceColumn = 'Title'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Region'
							SqlDbType = 'VarChar'
							Size = 50
							SourceColumn = 'Region'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Language'
							SqlDbType = 'VarChar'
							Size = 50
							SourceColumn = 'Language'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@IsOriginalTitle'
							SqlDbType = 'bit'
							SourceColumn = 'IsOriginalTitle'
							SourceVersion = 'Current'
						}
					)
				}
				Update = @{
					CommandText = 'UPDATE a
					SET Title = @Title
					,	Region = @Region
					,	Language = @Language
					,	IsOriginalTitle = @IsOriginalTitle
					FROM Titles t
					INNER JOIN TitleAKAs a ON t.TitleID = a.TitleID
					WHERE t.TConst = @TConst
						AND a.Ordering = @Ordering;'
					Parameters = @(
						@{
							ParameterName = '@TConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'TConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@Ordering'
							SqlDbType = 'tinyint'
							SourceColumn = 'Ordering'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@Title'
							SqlDbType = 'VarChar'
							Size = 1024
							SourceColumn = 'Title'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Region'
							SqlDbType = 'VarChar'
							Size = 50
							SourceColumn = 'Region'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Language'
							SqlDbType = 'VarChar'
							Size = 50
							SourceColumn = 'Language'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@IsOriginalTitle'
							SqlDbType = 'bit'
							SourceColumn = 'IsOriginalTitle'
							SourceVersion = 'Current'
						}
					)
				}
			}
		}
		Titles = @{
			Description = 'Titles'
			InputColumns = @(
				@{Name = 'tconst'; ValidatePattern = '^[\w*]{1,10}$'}
				@{
					Name = 'titleType'
					ValidateSet = @(
						'movie'
						'short'
						'tvMiniSeries'
						'tvMovie'
						'tvEpisode'
						'tvPilot'
						'tvSeries'
						'tvShort'
						'tvSpecial'
						'video'
						'videoGame'
					)
				}
				@{Name = 'primaryTitle'; ValidatePattern = '^.{1,512}$'}
				@{Name = 'originalTitle'; ValidatePattern = '^.{1,512}$'}
				@{Name = 'isAdult'; ValidatePattern = '^[01]{1}$'}
				@{Name = 'startYear'; ValidatePattern = '^(\d{4}|\\N)$'}
				@{Name = 'endYear'; ValidatePattern = '^(\d{4}|\\N)$'}
				@{Name = 'runtimeMinutes'; ValidatePattern = '^(\d{1,9}|\\N)$'}
			)
			InputObject = @{
				'Property' = @(
					@{Name="TConst";Expression={$_.tconst}},
					@{Name="TitleType";Expression={$_.titleType}},
					@{Name="PrimaryTitle";Expression={$_.primaryTitle}},
					@{Name="OriginalTitle";Expression={$_.originalTitle}},
					@{Name="IsAdult";Expression={if ($_.IsAdult -eq "1") {$true} else {$false}}},
					@{Name="StartYear";Expression={if ($_.startYear -eq '\N') { [DBNull]::Value } else { [int16]$_.startYear }}},
					@{Name="EndYear";Expression={if ($_.endYear -eq '\N') { [DBNull]::Value } else { [int16]$_.endYear }}},
					@{Name="Runtime_Minutes";Expression={if ($_.runtimeMinutes -eq '\N') { $null } else { [int32]$_.runtimeMinutes }}}
				)
				'Unique' = $false
			}
			DataTable = @{
				TableName = 'Titles'
				PrimaryKeys = @('TConst')
			}
			SqlDataAdapterCommandSet = @{
				Select = @{
					CommandText = 'SELECT t.TConst
					,	tt.TitleType
					,	t.PrimaryTitle
					,	t.OriginalTitle
					,	t.IsAdult
					,	t.StartYear
					,	t.EndYear
					,	t.Runtime_Minutes
					FROM Titles t
					INNER JOIN TitleTypes tt ON t.TitleTypeID = tt.TitleTypeID;'
				}
				Insert = @{
					CommandText = 'INSERT INTO Titles (TConst, TitleTypeID, PrimaryTitle, OriginalTitle, IsAdult, StartYear, EndYear, Runtime_Minutes)
					SELECT @TConst AS TConst
					,	(SELECT TitleTypeID FROM TitleTypes WHERE TitleType = @TitleType) AS TitleTypeID
					,	@PrimaryTitle AS PrimaryTitle
					,	@OriginalTitle AS OriginalTitle
					,	@IsAdult AS IsAdult
					,	@StartYear AS StartYear
					,	@EndYear AS EndYear
					,	@Runtime_Minutes AS Runtime_Minutes;'
					Parameters = @(
						@{
							ParameterName = '@TConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'TConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@TitleType'
							SqlDbType = 'VarChar'
							Size = 16
							SourceColumn = 'TitleType'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@PrimaryTitle'
							SqlDbType = 'VarChar'
							Size = 512
							SourceColumn = 'PrimaryTitle'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@OriginalTitle'
							SqlDbType = 'VarChar'
							Size = 512
							SourceColumn = 'OriginalTitle'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@IsAdult'
							SqlDbType = 'Bit'
							SourceColumn = 'IsAdult'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@StartYear'
							SqlDbType = 'SmallInt'
							SourceColumn = 'StartYear'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@EndYear'
							SqlDbType = 'SmallInt'
							SourceColumn = 'EndYear'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Runtime_Minutes'
							SqlDbType = 'Int'
							SourceColumn = 'Runtime_Minutes'
							SourceVersion = 'Current'
						}
					)
				}
				Update = @{
					CommandText = 'UPDATE t
					SET TitleTypeID = (SELECT TitleTypeID FROM TitleTypes WHERE TitleType = @TitleType)
					,	PrimaryTitle = @PrimaryTitle
					,	OriginalTitle = @OriginalTitle
					,	IsAdult = @IsAdult
					,	StartYear = @StartYear
					,	EndYear = @EndYear
					,	Runtime_Minutes = @Runtime_Minutes
					FROM Titles t
					WHERE t.TConst = @TConst;'
					Parameters = @(
						@{
							ParameterName = '@TConst'
							SqlDbType = 'VarChar'
							Size = 10
							SourceColumn = 'TConst'
							SourceVersion = 'Original'
						},
						@{
							ParameterName = '@TitleType'
							SqlDbType = 'VarChar'
							Size = 16
							SourceColumn = 'TitleType'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@PrimaryTitle'
							SqlDbType = 'VarChar'
							Size = 512
							SourceColumn = 'PrimaryTitle'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@OriginalTitle'
							SqlDbType = 'VarChar'
							Size = 512
							SourceColumn = 'OriginalTitle'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@IsAdult'
							SqlDbType = 'Bit'
							SourceColumn = 'IsAdult'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@StartYear'
							SqlDbType = 'SmallInt'
							SourceColumn = 'StartYear'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@EndYear'
							SqlDbType = 'SmallInt'
							SourceColumn = 'EndYear'
							SourceVersion = 'Current'
						},
						@{
							ParameterName = '@Runtime_Minutes'
							SqlDbType = 'Int'
							SourceColumn = 'Runtime_Minutes'
							SourceVersion = 'Current'
						}
					)
				}
			}
		}
	}
}

# SIG # Begin signature block
# MIInywYJKoZIhvcNAQcCoIInvDCCJ7gCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCBJXwaMadshUR/v
# pqdxeWgzVvcOCdRccUhygDdmc8nu3aCCINswggWNMIIEdaADAgECAhAOmxiO+dAt
# 5+/bUOIIQBhaMA0GCSqGSIb3DQEBDAUAMGUxCzAJBgNVBAYTAlVTMRUwEwYDVQQK
# EwxEaWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xJDAiBgNV
# BAMTG0RpZ2lDZXJ0IEFzc3VyZWQgSUQgUm9vdCBDQTAeFw0yMjA4MDEwMDAwMDBa
# Fw0zMTExMDkyMzU5NTlaMGIxCzAJBgNVBAYTAlVTMRUwEwYDVQQKEwxEaWdpQ2Vy
# dCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xITAfBgNVBAMTGERpZ2lD
# ZXJ0IFRydXN0ZWQgUm9vdCBHNDCCAiIwDQYJKoZIhvcNAQEBBQADggIPADCCAgoC
# ggIBAL/mkHNo3rvkXUo8MCIwaTPswqclLskhPfKK2FnC4SmnPVirdprNrnsbhA3E
# MB/zG6Q4FutWxpdtHauyefLKEdLkX9YFPFIPUh/GnhWlfr6fqVcWWVVyr2iTcMKy
# unWZanMylNEQRBAu34LzB4TmdDttceItDBvuINXJIB1jKS3O7F5OyJP4IWGbNOsF
# xl7sWxq868nPzaw0QF+xembud8hIqGZXV59UWI4MK7dPpzDZVu7Ke13jrclPXuU1
# 5zHL2pNe3I6PgNq2kZhAkHnDeMe2scS1ahg4AxCN2NQ3pC4FfYj1gj4QkXCrVYJB
# MtfbBHMqbpEBfCFM1LyuGwN1XXhm2ToxRJozQL8I11pJpMLmqaBn3aQnvKFPObUR
# WBf3JFxGj2T3wWmIdph2PVldQnaHiZdpekjw4KISG2aadMreSx7nDmOu5tTvkpI6
# nj3cAORFJYm2mkQZK37AlLTSYW3rM9nF30sEAMx9HJXDj/chsrIRt7t/8tWMcCxB
# YKqxYxhElRp2Yn72gLD76GSmM9GJB+G9t+ZDpBi4pncB4Q+UDCEdslQpJYls5Q5S
# UUd0viastkF13nqsX40/ybzTQRESW+UQUOsxxcpyFiIJ33xMdT9j7CFfxCBRa2+x
# q4aLT8LWRV+dIPyhHsXAj6KxfgommfXkaS+YHS312amyHeUbAgMBAAGjggE6MIIB
# NjAPBgNVHRMBAf8EBTADAQH/MB0GA1UdDgQWBBTs1+OC0nFdZEzfLmc/57qYrhwP
# TzAfBgNVHSMEGDAWgBRF66Kv9JLLgjEtUYunpyGd823IDzAOBgNVHQ8BAf8EBAMC
# AYYweQYIKwYBBQUHAQEEbTBrMCQGCCsGAQUFBzABhhhodHRwOi8vb2NzcC5kaWdp
# Y2VydC5jb20wQwYIKwYBBQUHMAKGN2h0dHA6Ly9jYWNlcnRzLmRpZ2ljZXJ0LmNv
# bS9EaWdpQ2VydEFzc3VyZWRJRFJvb3RDQS5jcnQwRQYDVR0fBD4wPDA6oDigNoY0
# aHR0cDovL2NybDMuZGlnaWNlcnQuY29tL0RpZ2lDZXJ0QXNzdXJlZElEUm9vdENB
# LmNybDARBgNVHSAECjAIMAYGBFUdIAAwDQYJKoZIhvcNAQEMBQADggEBAHCgv0Nc
# Vec4X6CjdBs9thbX979XB72arKGHLOyFXqkauyL4hxppVCLtpIh3bb0aFPQTSnov
# Lbc47/T/gLn4offyct4kvFIDyE7QKt76LVbP+fT3rDB6mouyXtTP0UNEm0Mh65Zy
# oUi0mcudT6cGAxN3J0TU53/oWajwvy8LpunyNDzs9wPHh6jSTEAZNUZqaVSwuKFW
# juyk1T3osdz9HNj0d1pcVIxv76FQPfx2CWiEn2/K2yCNNWAcAgPLILCsWKAOQGPF
# mCLBsln1VWvPJ6tsds5vIy30fnFqI2si/xK4VC0nftg62fC2h5b9W9FcrBjDTZ9z
# twGpn1eqXijiuZQwgga0MIIEnKADAgECAhANx6xXBf8hmS5AQyIMOkmGMA0GCSqG
# SIb3DQEBCwUAMGIxCzAJBgNVBAYTAlVTMRUwEwYDVQQKEwxEaWdpQ2VydCBJbmMx
# GTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xITAfBgNVBAMTGERpZ2lDZXJ0IFRy
# dXN0ZWQgUm9vdCBHNDAeFw0yNTA1MDcwMDAwMDBaFw0zODAxMTQyMzU5NTlaMGkx
# CzAJBgNVBAYTAlVTMRcwFQYDVQQKEw5EaWdpQ2VydCwgSW5jLjFBMD8GA1UEAxM4
# RGlnaUNlcnQgVHJ1c3RlZCBHNCBUaW1lU3RhbXBpbmcgUlNBNDA5NiBTSEEyNTYg
# MjAyNSBDQTEwggIiMA0GCSqGSIb3DQEBAQUAA4ICDwAwggIKAoICAQC0eDHTCphB
# cr48RsAcrHXbo0ZodLRRF51NrY0NlLWZloMsVO1DahGPNRcybEKq+RuwOnPhof6p
# vF4uGjwjqNjfEvUi6wuim5bap+0lgloM2zX4kftn5B1IpYzTqpyFQ/4Bt0mAxAHe
# HYNnQxqXmRinvuNgxVBdJkf77S2uPoCj7GH8BLuxBG5AvftBdsOECS1UkxBvMgEd
# gkFiDNYiOTx4OtiFcMSkqTtF2hfQz3zQSku2Ws3IfDReb6e3mmdglTcaarps0wjU
# jsZvkgFkriK9tUKJm/s80FiocSk1VYLZlDwFt+cVFBURJg6zMUjZa/zbCclF83bR
# VFLeGkuAhHiGPMvSGmhgaTzVyhYn4p0+8y9oHRaQT/aofEnS5xLrfxnGpTXiUOeS
# LsJygoLPp66bkDX1ZlAeSpQl92QOMeRxykvq6gbylsXQskBBBnGy3tW/AMOMCZIV
# NSaz7BX8VtYGqLt9MmeOreGPRdtBx3yGOP+rx3rKWDEJlIqLXvJWnY0v5ydPpOjL
# 6s36czwzsucuoKs7Yk/ehb//Wx+5kMqIMRvUBDx6z1ev+7psNOdgJMoiwOrUG2Zd
# SoQbU2rMkpLiQ6bGRinZbI4OLu9BMIFm1UUl9VnePs6BaaeEWvjJSjNm2qA+sdFU
# eEY0qVjPKOWug/G6X5uAiynM7Bu2ayBjUwIDAQABo4IBXTCCAVkwEgYDVR0TAQH/
# BAgwBgEB/wIBADAdBgNVHQ4EFgQU729TSunkBnx6yuKQVvYv1Ensy04wHwYDVR0j
# BBgwFoAU7NfjgtJxXWRM3y5nP+e6mK4cD08wDgYDVR0PAQH/BAQDAgGGMBMGA1Ud
# JQQMMAoGCCsGAQUFBwMIMHcGCCsGAQUFBwEBBGswaTAkBggrBgEFBQcwAYYYaHR0
# cDovL29jc3AuZGlnaWNlcnQuY29tMEEGCCsGAQUFBzAChjVodHRwOi8vY2FjZXJ0
# cy5kaWdpY2VydC5jb20vRGlnaUNlcnRUcnVzdGVkUm9vdEc0LmNydDBDBgNVHR8E
# PDA6MDigNqA0hjJodHRwOi8vY3JsMy5kaWdpY2VydC5jb20vRGlnaUNlcnRUcnVz
# dGVkUm9vdEc0LmNybDAgBgNVHSAEGTAXMAgGBmeBDAEEAjALBglghkgBhv1sBwEw
# DQYJKoZIhvcNAQELBQADggIBABfO+xaAHP4HPRF2cTC9vgvItTSmf83Qh8WIGjB/
# T8ObXAZz8OjuhUxjaaFdleMM0lBryPTQM2qEJPe36zwbSI/mS83afsl3YTj+IQhQ
# E7jU/kXjjytJgnn0hvrV6hqWGd3rLAUt6vJy9lMDPjTLxLgXf9r5nWMQwr8Myb9r
# EVKChHyfpzee5kH0F8HABBgr0UdqirZ7bowe9Vj2AIMD8liyrukZ2iA/wdG2th9y
# 1IsA0QF8dTXqvcnTmpfeQh35k5zOCPmSNq1UH410ANVko43+Cdmu4y81hjajV/gx
# dEkMx1NKU4uHQcKfZxAvBAKqMVuqte69M9J6A47OvgRaPs+2ykgcGV00TYr2Lr3t
# y9qIijanrUR3anzEwlvzZiiyfTPjLbnFRsjsYg39OlV8cipDoq7+qNNjqFzeGxcy
# tL5TTLL4ZaoBdqbhOhZ3ZRDUphPvSRmMThi0vw9vODRzW6AxnJll38F0cuJG7uEB
# YTptMSbhdhGQDpOXgpIUsWTjd6xpR6oaQf/DJbg3s6KCLPAlZ66RzIg9sC+NJpud
# /v4+7RWsWCiKi9EOLLHfMR2ZyJ/+xhCx9yHbxtl5TPau1j/1MIDpMPx0LckTetiS
# uEtQvLsNz3Qbp7wGWqbIiOWCnb5WqxL3/BAPvIXKUjPSxyZsq8WhbaM2tszWkPZP
# ubdcMIIGuTCCBKGgAwIBAgIRAJmjgAomVTtlq9xuhKaz6jkwDQYJKoZIhvcNAQEM
# BQAwgYAxCzAJBgNVBAYTAlBMMSIwIAYDVQQKExlVbml6ZXRvIFRlY2hub2xvZ2ll
# cyBTLkEuMScwJQYDVQQLEx5DZXJ0dW0gQ2VydGlmaWNhdGlvbiBBdXRob3JpdHkx
# JDAiBgNVBAMTG0NlcnR1bSBUcnVzdGVkIE5ldHdvcmsgQ0EgMjAeFw0yMTA1MTkw
# NTMyMThaFw0zNjA1MTgwNTMyMThaMFYxCzAJBgNVBAYTAlBMMSEwHwYDVQQKExhB
# c3NlY28gRGF0YSBTeXN0ZW1zIFMuQS4xJDAiBgNVBAMTG0NlcnR1bSBDb2RlIFNp
# Z25pbmcgMjAyMSBDQTCCAiIwDQYJKoZIhvcNAQEBBQADggIPADCCAgoCggIBAJ0j
# zwQwIzvBRiznM3M+Y116dbq+XE26vest+L7k5n5TeJkgH4Cyk74IL9uP61olRsxs
# U/WBAElTMNQI/HsE0uCJ3VPLO1UufnY0qDHG7yCnJOvoSNbIbMpT+Cci75scCx7U
# sKK1fcJo4TXetu4du2vEXa09Tx/bndCBfp47zJNsamzUyD7J1rcNxOw5g6FJg0Im
# Iv7nCeNn3B6gZG28WAwe0mDqLrvU49chyKIc7gvCjan3GH+2eP4mYJASflBTQ3HO
# s6JGdriSMVoD1lzBJobtYDF4L/GhlLEXWgrVQ9m0pW37KuwYqpY42grp/kSYE4BU
# QrbLgBMNKRvfhQPskDfZ/5GbTCyvlqPN+0OEDmYGKlVkOMenDO/xtMrMINRJS5SY
# +jWCi8PRHAVxO0xdx8m2bWL4/ZQ1dp0/JhUpHEpABMc3eKax8GI1F03mSJVV6o/n
# mmKqDE6TK34eTAgDiBuZJzeEPyR7rq30yOVw2DvetlmWssewAhX+cnSaaBKMEj9O
# 2GgYkPJ16Q5Da1APYO6n/6wpCm1qUOW6Ln1J6tVImDyAB5Xs3+JriasaiJ7P5KpX
# eiVV/HIsW3ej85A6cGaOEpQA2gotiUqZSkoQUjQ9+hPxDVb/Lqz0tMjp6RuLSKAR
# sVQgETwoNQZ8jCeKwSQHDkpwFndfCceZ/OfCUqjxAgMBAAGjggFVMIIBUTAPBgNV
# HRMBAf8EBTADAQH/MB0GA1UdDgQWBBTddF1MANt7n6B0yrFu9zzAMsBwzTAfBgNV
# HSMEGDAWgBS2oVQ5AsOgP46KvPrU+Bym0ToO/TAOBgNVHQ8BAf8EBAMCAQYwEwYD
# VR0lBAwwCgYIKwYBBQUHAwMwMAYDVR0fBCkwJzAloCOgIYYfaHR0cDovL2NybC5j
# ZXJ0dW0ucGwvY3RuY2EyLmNybDBsBggrBgEFBQcBAQRgMF4wKAYIKwYBBQUHMAGG
# HGh0dHA6Ly9zdWJjYS5vY3NwLWNlcnR1bS5jb20wMgYIKwYBBQUHMAKGJmh0dHA6
# Ly9yZXBvc2l0b3J5LmNlcnR1bS5wbC9jdG5jYTIuY2VyMDkGA1UdIAQyMDAwLgYE
# VR0gADAmMCQGCCsGAQUFBwIBFhhodHRwOi8vd3d3LmNlcnR1bS5wbC9DUFMwDQYJ
# KoZIhvcNAQEMBQADggIBAHWIWA/lj1AomlOfEOxD/PQ7bcmahmJ9l0Q4SZC+j/v0
# 9CD2csX8Yl7pmJQETIMEcy0VErSZePdC/eAvSxhd7488x/Cat4ke+AUZZDtfCd8y
# HZgikGuS8mePCHyAiU2VSXgoQ1MrkMuqxg8S1FALDtHqnizYS1bIMOv8znyJjZQE
# Sp9RT+6NH024/IqTRsRwSLrYkbFq4VjNn/KV3Xd8dpmyQiirZdrONoPSlCRxCIi5
# 4vQcqKiFLpeBm5S0IoDtLoIe21kSw5tAnWPazS6sgN2oXvFpcVVpMcq0C4x/CLSN
# e0XckmmGsl9z4UUguAJtf+5gE8GVsEg/ge3jHGTYaZ/MyfujE8hOmKBAUkVa7NMx
# RSB1EdPFpNIpEn/pSHuSL+kWN/2xQBJaDFPr1AX0qLgkXmcEi6PFnaw5T17UdIIn
# A58rTu3mefNuzUtse4AgYmxEmJDodf8NbVcU6VdjWtz0e58WFZT7tST6EWQmx/Oo
# HPelE77lojq7lpsjhDCzhhp4kfsfszxf9g2hoCtltXhCX6NqsqwTT7xe8LgMkH4h
# Vy8L1h2pqGLT2aNCx7h/F95/QvsTeGGjY7dssMzq/rSshFQKLZ8lPb8hFTmiGDJN
# yHga5hZ59IGynk08mHhBFM/0MLeBzlAQq1utNjQprztZ5vv/NJy8ua9AGbwkMWkO
# MIIG4DCCBMigAwIBAgIQQ7s0QZ8qUnHOP66HyvajHjANBgkqhkiG9w0BAQsFADBW
# MQswCQYDVQQGEwJQTDEhMB8GA1UEChMYQXNzZWNvIERhdGEgU3lzdGVtcyBTLkEu
# MSQwIgYDVQQDExtDZXJ0dW0gQ29kZSBTaWduaW5nIDIwMjEgQ0EwHhcNMjYwOTEy
# MjEzNTQ3WhcNMjcwOTEyMjEzNTQ2WjCBhTELMAkGA1UEBhMCVVMxFzAVBgNVBAgM
# DlNvdXRoIENhcm9saW5hMREwDwYDVQQHDAhOZXdiZXJyeTEeMBwGA1UECgwVT3Bl
# biBTb3VyY2UgRGV2ZWxvcGVyMSowKAYDVQQDDCFPcGVuIFNvdXJjZSBEZXZlbG9w
# ZXIgUm9iZXJ0IEVkZXIwggIiMA0GCSqGSIb3DQEBAQUAA4ICDwAwggIKAoICAQC6
# 72ybkWUB620cgb49nkhI4VvtWKABeSD8277f0Jww+/5fKUxoX2vC77QjmaSXU+I9
# LB2YTj8yCSTDVlxIwJoS7KgsIN9P2EC6ehJe9FRI0n2Rt33/VlRY8kuSh2XsIVGg
# i6Y3RooWVjVmYCAOXuV5zrqjGY1P72nrSIekxcGCTo1Y0nmRwsECCIYn7b3ZM065
# u9b3AtYf3oI4grblWhtY0kbuHNCSeDjpp+qExQgeIs6OpFACJSDASFiDnF8+L+bB
# V+UtUcFbvlu0WpQyblXw9vdN7BEIdqZ/1fxyhjHxqpSuOoTqoZcyDjilXtnMOfWp
# gfgdKPFRc6NHwrmxUyNLAYHOsqBC+bMxamurB1qCJ/16lFbW/YWJRrJsaeA2WaPw
# 8ulkUnZUoP9JgyVE1nwZbhZOgE3YwlVLmBBsAKsRiyJWBYqG1VdaMpfzLYJVNTc8
# 4F/90uC2BvIoafcFfNyc8dIpdd7Ni17JmYuD0+/u1gqUi3p+Qdlk/y+Vgsb1x+0z
# kaMA6CzjFA83szdzwRLFDDnaUOVngyRR8+JLnSNuEw9nNM3G5WWRGBDOkLbwq+NO
# H1gWWAaJJYOlTARrg7ea2JHLl66CBJaaledp2u8hBl1Y5yQTpIkVYx0VPt1Oa7Nq
# kOkXlNjmmlYsZm5pe3fSTBPx5YdUOeIl1sAWXGH/+QIDAQABo4IBeDCCAXQwDAYD
# VR0TAQH/BAIwADA9BgNVHR8ENjA0MDKgMKAuhixodHRwOi8vY2NzY2EyMDIxLmNy
# bC5jZXJ0dW0ucGwvY2NzY2EyMDIxLmNybDBzBggrBgEFBQcBAQRnMGUwLAYIKwYB
# BQUHMAGGIGh0dHA6Ly9jY3NjYTIwMjEub2NzcC1jZXJ0dW0uY29tMDUGCCsGAQUF
# BzAChilodHRwOi8vcmVwb3NpdG9yeS5jZXJ0dW0ucGwvY2NzY2EyMDIxLmNlcjAf
# BgNVHSMEGDAWgBTddF1MANt7n6B0yrFu9zzAMsBwzTAdBgNVHQ4EFgQUCdHvF5Qw
# xL78QY6vfJNPC89uTWEwSwYDVR0gBEQwQjAIBgZngQwBBAEwNgYLKoRoAYb2dwIF
# AQQwJzAlBggrBgEFBQcCARYZaHR0cHM6Ly93d3cuY2VydHVtLnBsL0NQUzATBgNV
# HSUEDDAKBggrBgEFBQcDAzAOBgNVHQ8BAf8EBAMCB4AwDQYJKoZIhvcNAQELBQAD
# ggIBADGvhUwApFlOiMwxr4muEgH+EK8xGwyw7qZGQZYdHQZV7E6ev+4i0u2ywMbF
# H0XcYpaB4xubprYIGbltJhIXoIM+BmIB6mgzgAtKMJBIWMECnACZKPAWPJ5vp3Xu
# GLCg0gwQGZEKJInwEFLzplH3G5g8hTO8KSLmWLVWoWHTTA3WI4LgTf/XRs3QYqur
# bB1gWRWa+vx8J/4I6znbpnpRDxy/jCYh9qtv21Dk3BovIPnfaj50JOWJhWeongQ6
# Dgd4/FZhM/U1Fj/g1W7WDMal9q43MABwmrHPbxrIEK1V5vXwAhK1m9eSaZ8bqbeA
# SId0wOYzIyEziquoO5TCdf/lSi8nD4BIm2E+h738pLQXWvr6tYWyvqaUN0uk5f27
# NsXlVRYp8EUZPP83BJMaQJFgTsYPMeZejAndk3nuqPVGeCL6WW90M7eK5sPbTAmW
# WrSnYFx4pgnMR3X3s14074ytJ3o3ycKa0bxjhMcoCTfMDmV7jUUhATpW8iZ2/E4b
# +0s7DmbN37VsBngsj04vMyVxhcNLSwdFDTQEgkEwHccChlw0anfoZJ7Xui4x5RSr
# j3rOyyrf7mFYIpsbDYjVxBo5/JVJuu5h2+BRxY9MLoSMknm391tCI7aVC/XTl/zW
# rX1kJeCx0nYBnZnmjWCRrCXWOX5V8QaLAnK/R6durGeXnlo3MIIG7TCCBNWgAwIB
# AgIQCE/cM09+RU7bww+P+ZIYNTANBgkqhkiG9w0BAQsFADBpMQswCQYDVQQGEwJV
# UzEXMBUGA1UEChMORGlnaUNlcnQsIEluYy4xQTA/BgNVBAMTOERpZ2lDZXJ0IFRy
# dXN0ZWQgRzQgVGltZVN0YW1waW5nIFJTQTQwOTYgU0hBMjU2IDIwMjUgQ0ExMB4X
# DTI2MDgwNTAwMDAwMFoXDTM3MTEwNDIzNTk1OVowYzELMAkGA1UEBhMCVVMxFzAV
# BgNVBAoTDkRpZ2lDZXJ0LCBJbmMuMTswOQYDVQQDEzJEaWdpQ2VydCBTSEEyNTYg
# UlNBNDA5NiBUaW1lc3RhbXAgUmVzcG9uZGVyIDIwMjYgMTCCAiIwDQYJKoZIhvcN
# AQEBBQADggIPADCCAgoCggIBALZ7pvLJ/s1K+NSbTGWz/TjGMPh8CQ6RucZCLv5a
# nHzWJjF/NWJrFIhy24fcpKXlgRiky4WAawDfU3YP0BMxt9l3Dm5oCG5Z69AqEN1k
# gHg2epx+l+lZBcmJCcN0ASURML5uFIS80sZsDwO3BSkUxDjLJhBI+qiZP3aixAC/
# qEGLjsBNlLol9VZ7pfGEXiMlneJIC5/YKuizVzNFKZZEeoy/0B8Zm+nzKBgSWG52
# lCO1w+nCg6XpCtklTJXeIg283hw7TmmsZXR+SMbjbrEOvZ3fP2VxIgeR28Y90ZSt
# d3F9VuA5RVynb/whITPAo9b75Zr4Ta6Mj3URm26QZYMn/FnbuTegcoRcFEZ9FOqM
# 5T6MTdtr/n74lIT/ug0eeOzmZ6QTFg33otX+bFRsIolvykE1jive4PuESaT8zzVe
# FWDAMDtozNgLctkGD1ZjkEyZtJrLl5ya0m5doH/ScpaZCZVl6pNUOCybMc/kxC6E
# AmSJY24L0yYKD1Nkddsnb/ItVKi/2nXpQNMu1PT5prW83vV8d67WowuUs0HdY4H8
# AMLGvdL/WHEj3ZnqMqAQQP9u3Ai9t+5eQ02GDwy0ODjdzi0xlp70W+ow63/0++YD
# EX1M0iwgUHwbrJvfpklkZQvw3+kv3vUPItdwroczk9icflf55W1zOEKAcJVAIXpc
# MCU9AgMBAAGjggGVMIIBkTAMBgNVHRMBAf8EAjAAMB0GA1UdDgQWBBQUyWOKMC7U
# SvtulPPm40B+9ezN4jAfBgNVHSMEGDAWgBTvb1NK6eQGfHrK4pBW9i/USezLTjAO
# BgNVHQ8BAf8EBAMCB4AwFgYDVR0lAQH/BAwwCgYIKwYBBQUHAwgwgZUGCCsGAQUF
# BwEBBIGIMIGFMCQGCCsGAQUFBzABhhhodHRwOi8vb2NzcC5kaWdpY2VydC5jb20w
# XQYIKwYBBQUHMAKGUWh0dHA6Ly9jYWNlcnRzLmRpZ2ljZXJ0LmNvbS9EaWdpQ2Vy
# dFRydXN0ZWRHNFRpbWVTdGFtcGluZ1JTQTQwOTZTSEEyNTYyMDI1Q0ExLmNydDBf
# BgNVHR8EWDBWMFSgUqBQhk5odHRwOi8vY3JsMy5kaWdpY2VydC5jb20vRGlnaUNl
# cnRUcnVzdGVkRzRUaW1lU3RhbXBpbmdSU0E0MDk2U0hBMjU2MjAyNUNBMS5jcmww
# IAYDVR0gBBkwFzAIBgZngQwBBAIwCwYJYIZIAYb9bAcBMA0GCSqGSIb3DQEBCwUA
# A4ICAQCNxTphHp1SCt+ZrAmAfn0oQLFr0mLywSLaDXQIENoyKqxrFbJblzCVP/pk
# XmwXOdrOpWygLzlT12os5ipDCy35RBCg2UMeApEtrfGhz45F4Wt4WGdNdIbRWt3Y
# TYJmpR+b7lr4d7Uwn+H600u4D7RnOGf8Wj4UNgAdZkfHhHv1mx9EVh71SJelcEN/
# oORSjXzdjfw1iZH9d8Nh/thn6hH23d+VsPAr6GAYyzSA02nXD1nYLI7Ijmiv+xLC
# iYC41DSFYL3GhTiy0PxpawPtGRyaBVGzq+UiTfM8pD7KVyF5aQyWP4KhVGUUTnmm
# /RlYJoW3TiXA/+t0YcT2oRVBm3JETjajHug2AL+v5jhtKVnd3D0rbHXEu27o+Q8p
# 4sEWPMqKDB+qbceb6T/6WcwTwXmQ9lOCLLYcsQeSWmvKqzpAec9etE14jOQAzLKW
# dE3w/TCaKtLRaRT7LCkRYVnhA2D73FLje1O5b3HR5eHs0NzU/+xX7NbEdcofy0W3
# Wdwd1XOqtlpg/JgwtKfZM5dqO94lbUveOiJBI+xZEbGRsMNbXmMREUTgu+Oca7Y7
# 3MPWcslIx2VhkSKSXjDbD6rgg39H5Mh7QfieAIjWagkJNt68Yfim6cjEzVSiLSeZ
# fdkr5dtFPTW6jATlWJdYeeDRGCyatf8R1hSjzSvdN8yWQPT9gzGCBkYwggZCAgEB
# MGowVjELMAkGA1UEBhMCUEwxITAfBgNVBAoTGEFzc2VjbyBEYXRhIFN5c3RlbXMg
# Uy5BLjEkMCIGA1UEAxMbQ2VydHVtIENvZGUgU2lnbmluZyAyMDIxIENBAhBDuzRB
# nypScc4/rofK9qMeMA0GCWCGSAFlAwQCAQUAoIGEMBgGCisGAQQBgjcCAQwxCjAI
# oAKAAKECgAAwGQYJKoZIhvcNAQkDMQwGCisGAQQBgjcCAQQwHAYKKwYBBAGCNwIB
# CzEOMAwGCisGAQQBgjcCARUwLwYJKoZIhvcNAQkEMSIEIMntZmkD0BvFaRYJl77n
# h+qq53D8m/YZMXwRoezKYwHtMA0GCSqGSIb3DQEBAQUABIICABgF3vFYLDfurY4b
# 4NubMcUn5megqXmn1VW4/Y3PfDTiv55+4eEFa527OLU/nwQahUEY+atjgC+xviVc
# cLUee8HufwscVUzg5FyLlyEE+rvj5aUfH4CpwPigVONv3CCsY9Gy4deAFG4yIiKS
# hktdSnxZdDq2gf9h7EO9NXq+FfhyGIO4zhEyMJHmGYGcxwfdIqfUfRZykxIIqSx5
# Wwyb3T5BXNZS335ACg7WksAayIssxsz+pa9faYUKOBfouH68ns/fIUBQdyuJ0P5l
# AMcg7BXYrCW2tMozrZNI6jw3vfOsds2k7wwVY8nu5NEVq5UTn2O9irt6geRj6vpn
# NG1h909C5PVNSLJR2i+2Q1URNXocX+96rLJiy6Kr7+lk/GfXNUK9iYGdS9rN4eX3
# 6r03WHXFHXwwbJ/dBrzsq7/brNx35CxrQ4ouzfbsRtAxsRKsY78JgdSEaKNkthmW
# Yox+7+mFBhz/y9f1Z7i6yvmJluk00xDEMTr85hRFwt7VEFd/5aor2E6q8Joh0WZs
# CAbtOB1U9Z3kjMl5qjKmD1mRwMNV71Opc49zKjnTLYDwNwuoO4n6XcFiGeS1slPl
# o1BUspcaxIcZEOXna9oJIuhD/OpJ3Al1KblfXmm3tWQDhLrAfq4zUO9dNO9+Gdsv
# A3OtZW9hzcLuQY7jm4n/qQV3ZJ/JoYIDJjCCAyIGCSqGSIb3DQEJBjGCAxMwggMP
# AgEBMH0waTELMAkGA1UEBhMCVVMxFzAVBgNVBAoTDkRpZ2lDZXJ0LCBJbmMuMUEw
# PwYDVQQDEzhEaWdpQ2VydCBUcnVzdGVkIEc0IFRpbWVTdGFtcGluZyBSU0E0MDk2
# IFNIQTI1NiAyMDI1IENBMQIQCE/cM09+RU7bww+P+ZIYNTANBglghkgBZQMEAgEF
# AKBpMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZIhvcNAQkFMQ8XDTI2
# MTAzMTE2MjYxOFowLwYJKoZIhvcNAQkEMSIEIOQtiD0olW6qSWtnSRm2mS1qz2xJ
# zO05Ffat06vOcOysMA0GCSqGSIb3DQEBAQUABIICADimu7O11OSCBOv1feSUFUSp
# MNBCjN866h0Q2U3UBWVKm5wHZcXHm53jhijTLShiNSPzpj85Bwv/K3nLK6JkoCe+
# Y7icuj3FP8L/bcbZdAoF6ZRJPcNI5a0ofzIgrOx5PuKQHb6oVrq+Vx0oKEre1II3
# r2oKgCgxOms7B8LETttxE9CJLGfK5haG1AI95lMYU6HuzjG8EBd+eXIw+IA7LvIv
# UIBWm9xNTWBgSFrnXmlhDglwS/HZQAYZTVsqagrgvUqW9oCI388qW9ErAit2aPUS
# 4+14cWsrIabIbUW8i2LERKRunnlhXImNbbxc4jZqqUFoyeECWhMoa7maWVEq0fyi
# USQUxIW6ppHB8VVcxdgtWKTGNnKuPXUYKCkNZpzuU1as3a+CZzUNsK6DMlafHT7f
# GRjs8Oc9P5aAMzGfs209sIegarn1lfVSh62FAHh7Egd6JsHRHN0pLSie7fk6jjfl
# 7BB7vIxFg6Y8WE4vO+sdm/UJr9KwS5XvJ528pm3tq+PsHBsP4cXoFP9ihpXzaEGU
# kxGRJ+8PCX+K45QwgkLtxyVKPabDRs/GUtEeK9tzz94jjaL0/JbefnSGOjQaQsEV
# WC5+pS7eFSFnH8DQsNbhggxg0Hczlg+Paq7M/f8EgCZ9mxvetaTnCcnQ4iXmnM6b
# 6RPtBbGVnIvTqjtqyZXo
# SIG # End signature block
