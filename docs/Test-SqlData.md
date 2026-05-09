---
document type: cmdlet
external help file: SqlDataTools-Help.xml
HelpUri: https://github.com/netsec4u/SqlDataTools/blob/main/docs/Test-SqlData.md
Locale: en-US
Module Name: SqlDataTools
ms.date: 05/08/2026
PlatyPS schema version: 2024-05-01
title: Test-SqlData
---

# Test-SqlData

## SYNOPSIS

Tests SQL Data import and merge configuration against a delimited file.

## SYNTAX

### __AllParameterSets

```
Test-SqlData
  [-Mode] <Mode>
  [-DataTemplateName] <string>
  [-Path] <FileInfo>
  [-Encoding <Encoding>]
  [-Delimiter <char>]
  [-IgnoreQuotes]
  [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases:
  None

## DESCRIPTION

Tests SQL Data import and merge configuration against a delimited file.

## EXAMPLES

### Example 1

```powershell
Test-SqlData -Mode Import -DataTemplateName 'MyImportTemplate' -Path 'C:\Data\import.csv'
```

Tests the 'MyImportTemplate' import configuration against the 'C:\Data\import.csv' delimited file.

## PARAMETERS

### -DataTemplateName

The name of the import configuration template to use.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Delimiter

The delimiter character of the delimited file to import.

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

The encoding of the delimited file to import.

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

Indicates whether to ignore quotes in the delimited file to import.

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

### -Mode

The mode of the data template to get (Import, or Merge).

```yaml
Type: Mode
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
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
  Position: 1
  IsRequired: true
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

### System.Boolean



## NOTES

## RELATED LINKS

