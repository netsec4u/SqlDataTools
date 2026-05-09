---
document type: cmdlet
external help file: SqlDataTools-Help.xml
HelpUri: https://github.com/netsec4u/SqlDataTools/blob/main/docs/Export-SqlData.md
Locale: en-US
Module Name: SqlDataTools
ms.date: 05/08/2026
PlatyPS schema version: 2024-05-01
title: Export-SqlData
---

# Export-SqlData

## SYNOPSIS

Exports data from a SQL Server table to a delimited file.

## SYNTAX

### ServerInstance_Template (Default)

```
Export-SqlData
  -DataTemplateName <string>
  -Path <FileInfo>
  -ServerInstance <string>
  -DatabaseName <string>
  [-Encoding <Encoding>]
  [-Delimiter <char>]
  [-Force]
  [-WhatIf]
  [-Confirm]
  [<CommonParameters>]
```

### SqlConnection_Template

```
Export-SqlData
  -DataTemplateName <string>
  -Path <FileInfo>
  -SqlConnection <SqlConnection>
  [-Encoding <Encoding>]
  [-Delimiter <char>]
  [-Force]
  [-WhatIf]
  [-Confirm]
  [<CommonParameters>]
```

### SqlConnection_Table

```
Export-SqlData
  -TableName <string>
  -Path <FileInfo>
  -SqlConnection <SqlConnection>
  [-Encoding <Encoding>]
  [-Delimiter <char>]
  [-Force]
  [-WhatIf]
  [-Confirm]
  [<CommonParameters>]
```

### ServerInstance_Table

```
Export-SqlData
  -TableName <string>
  -Path <FileInfo>
  -ServerInstance <string>
  -DatabaseName <string>
  [-Encoding <Encoding>]
  [-Delimiter <char>]
  [-Force]
  [-WhatIf]
  [-Confirm]
  [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases:
  None

## DESCRIPTION

Exports data from a SQL Server table to a delimited file.

## EXAMPLES

### Example 1

```powershell
Export-SqlData -DataTemplateName 'BasicSqlDataExport' -ServerInstance 'SQLSERVER01' -DatabaseName 'SalesDB' -Path 'C:\Exports\SalesData.csv' -Encoding 'UTF8BOM' -Delimiter ',' -Force
```

Exports data from the 'SalesDB' database on the 'SQLSERVER01' SQL Server instance using the 'BasicSqlDataExport' data template to the 'C:\Exports\SalesData.csv' file with UTF8 encoding and a comma delimiter, overwriting the file if it already exists.

### Example 2

```powershell
$SqlConnection = Connect-SqlServerInstance -ServerInstance 'SQLSERVER01' -DatabaseName 'CustomerDB'
Export-SqlData -TableName 'Customers' -SqlConnection $SqlConnection -Path 'C:\Exports\CustomersData.csv' -Encoding 'UTF8NoBOM' -Delimiter ';'
```

Exports data from the 'Customers' table using the provided SQL connection to the 'C:\Exports\CustomersData.csv' file with UTF8 encoding without BOM and a semicolon delimiter.

### Example 3

```powershell
$SqlConnection = Connect-SqlServerInstance -ServerInstance 'SQLSERVER01' -DatabaseName 'CustomerDB'
Export-SqlData -DataTemplateName 'DetailedSqlDataExport' -SqlConnection $SqlConnection -Path 'C:\Exports\DetailedData.csv' -Encoding 'BigEndianUTF32' -Delimiter '|' -Force
```

Exports data using the 'DetailedSqlDataExport' data template with the provided SQL connection to the 'C:\Exports\DetailedData.csv' file with Big Endian UTF32 encoding and a pipe delimiter, overwriting the file if it already exists.

### Example 4

```powershell
Export-SqlData -TableName 'Orders' -ServerInstance 'SQLSERVER01' -DatabaseName 'SalesDB' -Path 'C:\Exports\OrdersData.csv' -Encoding 'OEM' -Delimiter ','
```

Exports data from the 'Orders' table in the 'SalesDB' database on the 'SQLSERVER01' SQL Server instance to the 'C:\Exports\OrdersData.csv' file with OEM encoding and a comma delimiter.

## PARAMETERS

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

Specifies the database name to connect to.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- Database
ParameterSets:
- Name: ServerInstance_Template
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

### -DataTemplateName

Specifies the data template to use for exporting data.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: SqlConnection_Template
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: ServerInstance_Template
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

Specifies the delimiter character for the output delimited file.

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

Specifies the encoding for the output delimited file.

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

### -Force

Specifies to overwrite the output file if it already exists.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

Specifies the path to the output delimited file.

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

Specifies the SQL Server instance to connect to.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- SqlServer
ParameterSets:
- Name: ServerInstance_Template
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
### -SqlConnection

Specifies an existing SQL connection to use.

```yaml
Type: Microsoft.Data.SqlClient.SqlConnection
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: SqlConnection_Template
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: SqlConnection_Table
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

Specifies the name of the table to export data from.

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

### System.Void

No output.

## NOTES

## RELATED LINKS


