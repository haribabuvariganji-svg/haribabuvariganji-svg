# Azure Pharma Data Pipeline

Independent data engineering project using synthetic data and SQL Server, Azure Data Factory (ADF), Self-hosted Integration Runtime (SHIR), ADLS Gen2 and Key Vault.

```mermaid
flowchart LR
    SQL[SQL Server] -->|SHIR| CP[ADF Copy]
    M[SQL control table] --> L[Lookup]
    L --> F[ForEach / Execute Pipeline]
    F --> CP
    CP --> B[ADLS Gen2 Bronze CSV]
    CP --> A[SQL audit log]
    K[Key Vault] -. credentials .-> CP
```

## Implementation results

| Source | Read | Written |
|---|---:|---:|
| Patients | 6 | 6 |
| Medicines | 5 | 5 |
| Prescriptions | 8 | 8 |
| Sales | 10 | 10 |
| Total | 29 | 29 |

Recorded lab results: successful full loads and a successful zero-row Patients incremental run. Changed-row extraction, watermark advancement and stale STARTED audit recovery are pending validation. Silver/Gold transformations are not included.

## Code

- [Source validation](sql/01_source_validation.sql)
- [Metadata control table and Lookup](sql/02_metadata_control.sql)
- [Audit table and monitoring](sql/03_audit.sql)
- [Incremental extraction](sql/04_incremental.sql)
- [SQL permission check](sql/05_permissions.sql)
- [ADF expressions](adf/expressions.md)

SQL definitions and expressions are from the project implementation notebook. The original source table creation/seed scripts and stored procedure bodies were not recovered, so this is a partial implementation snapshot, not a standalone deployment. The scripts have not been rerun for this publication. Use a separate test database for DDL; never overwrite an existing project database. No credentials or confidential data are included.
