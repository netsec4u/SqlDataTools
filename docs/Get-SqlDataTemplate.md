---
document type: cmdlet
external help file: SqlDataTools-Help.xml
HelpUri: https://github.com/netsec4u/SqlDataTools/blob/main/docs/Get-SqlDataTemplate.md
Locale: en-US
Module Name: SqlDataTools
ms.date: 05/08/2026
PlatyPS schema version: 2024-05-01
title: Get-SqlDataTemplate
---

# Get-SqlDataTemplate

## SYNOPSIS

Retrieves the available SQL data templates.

## SYNTAX

### __AllParameterSets

```
Get-SqlDataTemplate
  [[-Mode] <Mode>]
  [[-DataTemplateName] <string>]
  [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases:
  None

## DESCRIPTION

Retrieves the available SQL data templates.

## EXAMPLES

### Example 1

```powershell
Get-SqlDataTemplate -Mode 'Export'
```

Lists Export data templates.

## PARAMETERS

### -DataTemplateName

The name of the data template to get.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Mode

The mode of the data template to get (Import, Export, or Merge).

```yaml
Type: Mode
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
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

### SqlDataTools.SqlDataTemplate



## NOTES

## RELATED LINKS

