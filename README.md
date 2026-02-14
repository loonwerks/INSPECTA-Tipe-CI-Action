# INSPECTA-Tipe-CI-Action

A custom CI Action to run HAMR Tipe checking on a SysML (v2) model

## Inputs

### `sysmlv2-files`

**Required** JSON-formatted list of SySML model files to include in the analysis.

### `sourcepaths`

JSON-formatted list of Source paths of SysML v2 .sysml files (expects path strings.  Default: '[]'

### `exclude-sourcepaths`

JSON-formatted list of sourcepath URI segments to exclude from the analysis.  Default: '[]'

### `parseable-messages`

Print parseable file messages.  Default: 'false'

### `outputfile`

Path to output report file (expects filename string).  Default: 'tipe-check.out'

## Outputs

### `timestamp`

The date/time that the code generation was completed.

### `status`

Summary of code generation status.

### `status-messages`

Description of code generation status.
