# Recorded Azure Data Factory expressions

Parent: `pl_pharma_metadata_orchestrator`  
Child: `pl_pharma_patients_full_load` (reused for all four tables)  
Copy: `copy_source_to_bronze`

## Lookup and ForEach

Lookup: `lkp_enabled_sources`. Disable First row only.

```text
@activity('lkp_enabled_sources').output.value
```

## Execute Pipeline parameters

| Parameter | Dynamic expression |
|---|---|
| pSchemaName | `@item().SourceSchema` |
| pTableName | `@item().SourceTable` |
| pFolderPath | `@concat(item().TargetFolder, '/orchestrator_test/', pipeline().RunId)` |
| pFileName | `@item().TargetFileName` |

Map the four child parameters into the corresponding SQL and ADLS dataset parameters.

## Audit

Start procedure → Copy → Complete procedure on success/failure.

```text
@int(activity('copy_source_to_bronze').output.rowsRead)
@int(activity('copy_source_to_bronze').output.rowsCopied)
```

These evaluated expressions resolved the Int64 row-count mismatch. Use Add dynamic content for ADF expressions rather than pasting literal `@if(...)` into SQL Server query text.

Full pipeline JSON and exact incremental dynamic expression were not recovered.
