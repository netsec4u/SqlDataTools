---
document type: cmdlet
external help file: SqlDataTools-Help.xml
HelpUri: https://github.com/netsec4u/SqlDataTools/blob/main/docs/Use-TemplateRepository.md
Locale: en-US
Module Name: SqlDataTools
ms.date: 05/08/2026
PlatyPS schema version: 2024-05-01
title: Use-TemplateRepository
---

# Use-TemplateRepository

## SYNOPSIS

Loads the data templates from a PowerShell data file.

## SYNTAX

### __AllParameterSets

```
Use-TemplateRepository
  -DataTemplatePath <FileInfo>
  [-SkipSignatureValidation]
  [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases:
  None

## DESCRIPTION

Loads the data templates from a PowerShell data file.

## EXAMPLES

### Example 1

```powershell
Use-TemplateRepository -DataTemplatePath 'C:\Templates\SqlDataTemplates.psd1'
```

Imports the template repository located at 'C:\Templates\SqlDataTemplates.psd1'.

## PARAMETERS

### -DataTemplatePath

The file path to the template repository to import.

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

### -SkipSignatureValidation

Skips the signature validation of the template repository file.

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

