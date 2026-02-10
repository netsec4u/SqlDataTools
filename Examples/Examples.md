# Example

This is one example using the IMDB dataset from non-commercial datasets from [IMDB Non-Comercial Dataset](https://developer.imdb.com/non-commercial-datasets/).  The sample data file [IMDB](IMDB.psd1) has examples for export, import, and merge operations.  USe the following scripts to setup databases for use with this template:
- [ImportExample](ImportExample.sql)
- [MergeExample](MergeExample.sql)


# Template Data file Description

## Base Template
The base template for the module definition is as follows:

```PowerShell
@{
	About = @{
		Name = 'Repository Name'
		Version = '1.0.0'
		Author = 'Your Name'
		Description = 'Description of the repository'
	}
	Export = @{
	}
	Import = @{
	}
	Merge = @{
}
```

The four main sections of the module definition are:
- About: Contains metadata about the module, such as its name, version, author, and description.
- Export: Contains definitions for export operations, which are used to export data from SQL Server to a delimited text file.
- Import: Contains definitions for import operations, which are typically used for efficiently transferring large amounts of data.
- Merge: Contains definitions for merge operations, which are used to merge data from a delimited text file to SQL Server.


### Export Section
This section contains definitions for export operations, which are used to export data from SQL Server to a delimited text file.

```powershell
TemplateName = @{
	Description = 'Export description'
	OutputObject = @{
		'Property' = @(
			# Defines the output properties and data transformation rules.
		)
	}
	SqlDataAdapterCommandSet = @{
		Select = @{
			CommandText = ''  # SQL query for the select command
		}
	}
}
```

### Import Section
This section contains definitions for import operations.  It contains bulk copy parameters, input column definitions, and column mappings.

```powershell
TemplateName = @{
	Description = 'Description of the bulk copy operation'

	BatchSize = 1000
	EnableStreaming = $false
	NotifyAfter = 5000
	SqlBulkCopyOptions = 'Default'

	InputColumns = @(
		# Column definitions go here, which includes data validation rules.
	)
	InputObject = @{
		'Property' = @(
			# Defines the input properties and data transformation rules.
		)
		# When true, only unique rows will be included in the DataTable for the import operation.
		'Unique' = $false
	}
	DataTable = @{
		TableName = 'DestinationTableName'
		Columns = @(
			# Column definitions go here.
			# These column definitions are used to create the DataTable schema for the bulk copy operation.
		)
		PrimaryKeys = @(
			# Defines the primary key columns for the DataTable.
		)
	}
	ColumnMappings = @(
		# Defines the column mappings between the datatable and the destination table in SQL Server.
	)
}
```


### Merge Section
This section contains definitions for merge operations, which are used to merge data from a delimited text file to SQL Server.  The merge option can be set to only insert data, or it can be used to perform both insert and update operations based on the presence of primary key values in the source data compared to the destination table in SQL Server.

```powershell
TemplateName = @{
	Description = 'Merge description'
	InputColumns = @(
		# Column definitions go here, which includes data validation rules.
	)
	InputObject = @{
		'Property' = @(
			# Defines the input properties and data transformation rules.
		)
		# When true, only unique rows will be included in the DataTable for the merge operation.
		'Unique' = $false
	}
	DataTable = @{
		TableName = 'DestinationTableName'
		PrimaryKeys = @(
			# Defines the primary key columns for the DataTable.
			# These primary key definitions are used to determine if a row is an insert or update during the import operation.
		)
	}
	SqlDataAdapterCommandSet = @{
		# Required
		Select = @{
			CommandText = ''  # SQL query for the select command, which is used to determine if a row is an insert or update.
		}
		#Optional
		Insert = @{
			CommandText = ''  # SQL query for the insert command
			Parameters = @(
				# Defines the parameters for the insert command, which includes parameter name, SQL data type, size, source column, and source version.
			)
		}
		#Optional
		Update = @{
			CommandText = ''  # SQL query for the update command
			Parameters = @(
				# Defines the parameters for the update command, which includes parameter name, SQL data type, size, source column, and source version.
			)
		}
		#Optional
		Delete = @{
			CommandText = ''  # SQL query for the delete command
			Parameters = @(
				# Defines the parameters for the delete command, which includes parameter name, SQL data type, size, source column, and source version.
			)
		}
	}
}
```

### OutputObject Section
The OutputObject section is used to define the properties of the output data for export operations.  This section includes data transformation rules, which are used to transform the data before it is exported to a delimited text file.

```powershell
OutputObject = @{
	'Property' = @(
		# Simple property mapping with no transformation rules.
		@{Name="Column1";Expression={$_."Column1"}}
		# Property mapping with a transformation rule to replace null values with '\N'.
		@{Name="birthYear";Expression={if ($null -eq $_.BirthYear) {'\N'} else {$_.BirthYear}}}
	)
}
```

### InputColumns Section
The InputColumns section is used to define the columns in the source data for import and merge operations.  This section includes data validation rules, which are used to validate the source data before it is imported or merged to SQL Server.

```powershell
InputColumns = @(
	# Regex pattern for validating that the titleId is 1-10 word characters or asterisks.
	@{Name = 'TextValidationExample'; ValidatePattern = '^[\w*]{1,10}$'}
	# Validate by range
	@{Name = 'RangeValidationExample'; ValidateRange = @(0, 255); DataType = 'System.Int32'}
	# Validate by set of allowed values
	@{
		Name = 'ValidateSetExample'
		ValidateSet = @(
			'Item1'
			'Item2'
			'Item3'
		)
	}

)
```

### InputObject Section
The InputObject section is used to define the properties of the input data for import and merge operations.  This section includes data transformation rules, which are used to transform the source data before it is imported or merged to SQL Server.

```powershell
InputObject = @{
	'Property' = @(
		# Simple property mapping with no transformation rules.
		@{Name="Property1";Expression={$_.Property1}},
		# Property mapping with a transformation rule to convert a string to an integer.
		@{Name="Property2";Expression={[int]$_.Property2}},
		# Property mapping with a transformation rule to replace '\N' with a null value.
		@{Name="Property3";Expression={if ($_.region -eq '\N') { [DBNull]::Value } else { $_.Property3 }}},
	)
	'Unique' = $false
}
```

### DataTable Section (Import)
The DataTable section is used to define the schema of the DataTable that is used for import operations.

```powershell
DataTable = @{
	# Target table name in SQL Server for the import or merge operation.
	TableName = 'TargetTableName'
	Columns = @(
		@{Name = 'Column1'; DataType = 'System.String'; AllowDBNull = 'False'; MaxLength = 10; Unique = 'False'},
		@{Name = 'Column2'; DataType = 'System.Int32'; AllowDBNull = 'False'; Unique = 'False'},
		@{Name = 'Column3'; DataType = 'System.Boolean'; AllowDBNull = 'False'; Unique = 'False'}
	)
	# List of primary key columns for the DataTable, which are used to determine if a row is an insert or update during the merge operation.
	PrimaryKeys = @('Column1')
}
```

### DataTable Section (Merge)
The DataTable section for merge operations is used to define the schema of the DataTable that is used for merge operations.  The primary key definitions in this section are used to determine if a row is an insert or update during the merge operation.

```powershell
DataTable = @{
	TableName = 'TargetTableName'
	PrimaryKeys = @('Column1')
}
```

### ColumnMappings Section
The ColumnMappings section is used to define the column mappings between the DataTable and the destination table in SQL Server for import operations.  This section includes the source column name from the DataTable and the destination column name in SQL Server.

```powershell
ColumnMappings = @(
	@{SourceColumn = 'column1'; DestinationColumn = 'Column1'}
	@{SourceColumn = 'column2'; DestinationColumn = 'Col2'}
	@{SourceColumn = 'column3'; DestinationColumn = 'NewColName'}
)
```

### SqlDataAdapterCommandSet Section
The SqlDataAdapterCommandSet section is used to define the SQL commands for select, insert, update, and delete operations for merge operations.  The select command is required for merge operations, while the insert, update, and delete commands are optional based on the desired functionality of the merge operation.

```powershell
SqlDataAdapterCommandSet = @{
	Select = @{
		CommandText = 'SELECT Column1
		,	Column2
		,	Column3
		FROM SampleTable;'
	}
	Insert = @{
		CommandText = 'INSERT INTO SampleTable (Column1, Column2, Column3)
		SELECT @Value1 AS Column1
		,	@Value2 AS Column2
		,	@Value3 AS Column3;'
		Parameters = @(
			@{
				ParameterName = '@Value1'
				SqlDbType = 'VarChar'
				Size = 10
				SourceColumn = 'Column1'
				SourceVersion = 'Original'
			},
			@{
				ParameterName = '@Value2'
				SqlDbType = 'VarChar'
				Size = 10
				SourceColumn = 'Column2'
				SourceVersion = 'Current'
			},
			@{
				ParameterName = '@Value3'
				SqlDbType = 'SmallInt'
				SourceColumn = 'Column3'
				SourceVersion = 'Current'
			}
		)
	}
	Update = @{
		CommandText = 'UPDATE s
		SET Col2 = @Value2
		,	Col3 = @Value3
		FROM SampleTable s
		WHERE s.Col1 = @Value1;'
		Parameters = @(
			@{
				ParameterName = '@Value1'
				SqlDbType = 'VarChar'
				Size = 10
				SourceColumn = 'Column1'
				SourceVersion = 'Original'
			},
			@{
				ParameterName = '@Value2'
				SqlDbType = 'VarChar'
				Size = 10
				SourceColumn = 'Column2'
				SourceVersion = 'Current'
			},
			@{
				ParameterName = '@Value3'
				SqlDbType = 'SmallInt'
				SourceColumn = 'Column3'
				SourceVersion = 'Current'
			}
		)
	}
}
```

