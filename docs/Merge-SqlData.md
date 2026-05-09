---
document type: cmdlet
external help file: SqlDataTools-Help.xml
HelpUri: https://github.com/netsec4u/SqlDataTools/blob/main/docs/Merge-SqlData.md
Locale: en-US
Module Name: SqlDataTools
ms.date: 05/08/2026
PlatyPS schema version: 2024-05-01
title: Merge-SqlData
---

# Merge-SqlData

## SYNOPSIS

Merges data from a delimited file into a SQL Server database using a predefined data template.

## SYNTAX

### ServerInstance (Default)

```
Merge-SqlData
  -DataTemplateName <string>
  -Path <FileInfo>
  -ServerInstance <string>
  -DatabaseName <string>
  [-Encoding <Encoding>]
  [-Delimiter <char>]
  [-IgnoreQuotes]
  [-SkipValidation]
  [-BatchSize <int>]
  [-WhatIf]
  [-Confirm]
  [<CommonParameters>]
```

### SqlConnection

```
Merge-SqlData
  -DataTemplateName <string>
  -Path <FileInfo>
  -SqlConnection <SqlConnection>
  [-Encoding <Encoding>]
  [-Delimiter <char>]
  [-IgnoreQuotes]
  [-SkipValidation]
  [-BatchSize <int>]
  [-WhatIf]
  [-Confirm]
  [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases:
  None

## DESCRIPTION

Merges data from a delimited file into a SQL Server database using a predefined data template.

## EXAMPLES

### Example 1

```powershell
Merge-SqlData -DataTemplateName 'ImportFromCsv' -Path 'C:\Data\ImportData.csv' -ServerInstance 'SQLSERVER01' -DatabaseName 'SalesDB' -Delimiter ';' -IgnoreQuotes
```

Import data from a CSV file to a SQL Server database using the 'ImportFromCsv' data template, specifying a semicolon as the delimiter and ignoring quotes.

### Example 2

```powershell
$SqlConnection = Connect-SqlServerInstance -ServerInstance 'SQLSERVER01' -DatabaseName 'SalesDB'
Merge-SqlData -DataTemplateName 'ImportFromCsv' -Path 'C:\Data\ImportData.csv' -SqlConnection $SqlConnection -SkipValidation
```

Import data from a CSV file to a SQL Server database using an existing SQL connection and skipping data validation.

## PARAMETERS

### -BatchSize

The number of rows to process in each batch during the import operation.

```yaml
Type: System.Int32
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

The name of the database to import data into.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- Database
ParameterSets:
- Name: ServerInstance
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

The name of the data template to use for the import operation.

```yaml
Type: System.String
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

### -Delimiter

The delimiter used in the delimited file.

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

The encoding of the delimited file.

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
- Name: ServerInstance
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

Indicates whether to skip validation of the data before import.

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

### -SqlConnection

An existing SQL connection to use for the import operation.

```yaml
Type: Microsoft.Data.SqlClient.SqlConnection
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: SqlConnection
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

### System.Void

No output.

## NOTES

## RELATED LINKS

