---
document type: cmdlet
external help file: SqlDataTools-Help.xml
HelpUri: https://github.com/netsec4u/SqlDataTools/blob/main/docs/Import-SqlData.md
Locale: en-US
Module Name: SqlDataTools
ms.date: 05/08/2026
PlatyPS schema version: 2024-05-01
title: Import-SqlData
---

# Import-SqlData

## SYNOPSIS

Import data from a delimited file into a SQL Server database table.

## SYNTAX

### ServerInstance_DataTemplate (Default)

```
Import-SqlData
  -DataTemplateName <string>
  -Path <FileInfo>
  -ServerInstance <string>
  -DatabaseName <string>
  [-Encoding <Encoding>]
  [-Delimiter <char>]
  [-IgnoreQuotes]
  [-SkipValidation]
  [-WhatIf]
  [-Confirm]
  [<CommonParameters>]
```

### SqlConnection_DataTemplate

```
Import-SqlData
  -DataTemplateName <string>
  -Path <FileInfo>
  -SqlConnection <SqlConnection>
  [-Encoding <Encoding>]
  [-Delimiter <char>]
  [-IgnoreQuotes]
  [-SkipValidation]
  [-WhatIf]
  [-Confirm]
  [<CommonParameters>]
```

### ServerInstance_Table

```
Import-SqlData
  -Path <FileInfo>
  -ServerInstance <string>
  -DatabaseName <string>
  -TableName <string>
  [-Encoding <Encoding>]
  [-Delimiter <char>]
  [-IgnoreQuotes]
  [-BatchSize <int>]
  [-WhatIf]
  [-Confirm]
  [<CommonParameters>]
```

### SqlConnection_Table

```
Import-SqlData
  -Path <FileInfo>
  -SqlConnection <SqlConnection>
  -TableName <string>
  [-Encoding <Encoding>]
  [-Delimiter <char>]
  [-IgnoreQuotes]
  [-BatchSize <int>]
  [-WhatIf]
  [-Confirm]
  [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases:
  None

## DESCRIPTION

Import data from a delimited file into a SQL Server database table specified or using a predefined data template.

## EXAMPLES

### Example 1

```powershell
Import-SqlData -DataTemplateName 'MyTemplate' -Path 'C:\Data\ImportFile.csv' -ServerInstance 'MyServer' -DatabaseName 'MyDatabase' -TableName 'MyTable'
```

Imports data from the specified CSV file into the 'MyTable' table in the 'MyDatabase' database on the 'MyServer' SQL Server instance using the 'MyTemplate' configuration template.

### Example 2

```powershell
Import-SqlData -Path 'C:\Data\ImportFile.csv' -SqlConnection $SqlConnection -TableName 'MyTable' -Delimiter ';' -IgnoreQuotes
```

Imports data from the specified CSV file into the 'MyTable' table using the provided SQL connection. The file uses a semicolon as the delimiter and ignores quotes.


### Example 3

```powershell
$SqlConnection = Connect-SqlServerInstance -ServerInstance 'MyServer' -DatabaseName 'MyDatabase'
Import-SqlData -DataTemplateName 'MyTemplate' -Path 'C:\Data\ImportFile.csv' -SqlConnection $SqlConnection
```

Imports data from the specified CSV file into the table defined in the 'MyTemplate' configuration template using the provided SQL connection.

### Example 4

```powershell
$SqlConnection = Connect-SqlServerInstance -ServerInstance 'MyServer' -DatabaseName 'MyDatabase'
Import-SqlData -Path 'C:\Data\ImportFile.csv' -SqlConnection $SqlConnection -TableName 'MyTable' -BatchSize 5000
```

Imports data from the specified CSV file into the 'MyTable' table using the provided SQL connection. The bulk copy operation uses a batch size of 5000 rows.

## PARAMETERS

### -BatchSize

The number of rows to include in each batch when performing the bulk copy operation.

```yaml
Type: System.Int32
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: SqlConnection_Table
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: ServerInstance_Table
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DatabaseName

The database name to connect to.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- Database
ParameterSets:
- Name: ServerInstance_Table
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: ServerInstance_DataTemplate
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DataTemplateName

The name of the configuration template to use for the import operation.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: SqlConnection_DataTemplate
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: ServerInstance_DataTemplate
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Delimiter

The delimiter character used in the delimited file.

```yaml
Type: System.Char
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Encoding

The file encoding of the delimited file.

```yaml
Type: Encoding
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -IgnoreQuotes

Indicates whether to ignore quotes in the delimited file.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Path

The path to the delimited file to import.

```yaml
Type: System.IO.FileInfo
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ServerInstance

The SQL Server instance to connect to.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- SqlServer
ParameterSets:
- Name: ServerInstance_Table
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: ServerInstance_DataTemplate
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SkipValidation

Indicates whether to skip data validation when importing data.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: SqlConnection_DataTemplate
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: ServerInstance_DataTemplate
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SqlConnection

An existing SQL connection to use for the operation.

```yaml
Type: Microsoft.Data.SqlClient.SqlConnection
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: SqlConnection_Table
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: SqlConnection_DataTemplate
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -TableName

The name of the target table to import data into.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: SqlConnection_Table
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: ServerInstance_Table
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

### SqlClient.DataSetResult



## NOTES



## RELATED LINKS

