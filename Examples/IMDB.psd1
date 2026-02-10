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
