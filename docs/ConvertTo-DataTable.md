---
document type: cmdlet
external help file: SqlDataTools-Help.xml
HelpUri: https://github.com/netsec4u/SqlDataTools/blob/main/docs/ConvertTo-DataTable.md
Locale: en-US
Module Name: SqlDataTools
ms.date: 09/20/2026
PlatyPS schema version: 2024-05-01
title: ConvertTo-DataTable
---

# ConvertTo-DataTable

## SYNOPSIS

Converts an array of objects into a System.Data.DataTable.

## SYNTAX

### __AllParameterSets

```
ConvertTo-DataTable
  [-InputObject] <psobject[]>
```

## ALIASES

This cmdlet has the following aliases:
  None

## DESCRIPTION

Converts an array of objects into a System.Data.DataTable.

## EXAMPLES

### Example 1

```powershell
$MyObject | ConvertTo-DataTable
```

Converts the array of objects in `$MyObject` into a System.Data.DataTable.

## PARAMETERS

### -InputObject

Input object to convert to a DataTable.

```yaml
Type: System.Management.Automation.PSObject[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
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

### System.Management.Automation.PSObject[]



## OUTPUTS

### System.Data.DataTable



## NOTES



## RELATED LINKS



