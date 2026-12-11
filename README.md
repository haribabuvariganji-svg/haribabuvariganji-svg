# Hi, I'm Hanumantharao Variganji

### Azure Data Engineer | ADF | Databricks | PySpark | SQL | Lakehouse

I'm a Data Engineer based in Hyderabad, India, with about five years of IT experience at Tata Consultancy Services (Dec 2021 – Nov 2026), including cloud data engineering, enterprise integrations and production support.

## Technical Skills

**Cloud:** Azure Data Factory, ADLS Gen2, Azure Synapse Analytics, Azure Key Vault  
**Big Data:** Azure Databricks, Apache Spark, PySpark, Delta Lake, Spark SQL  
**Databases:** SQL Server, T-SQL, Azure SQL  
**Data Engineering:** ETL/ELT, metadata-driven pipelines, incremental loading, data quality, dimensional modelling, SCD Type 1/2  
**Tools:** Python, Git, Azure DevOps, SSMS

## Professional experience

**Tata Consultancy Services · Dec 2021 – Nov 2026**

| Role | Project | Dates | Contribution |
| --- | --- | --- | --- |
| Data Engineer | Forecasting, Predictive Analytics & ML Data Pipelines | Jun 2024 – Nov 2026 | Prepared historical training data with data scientists, validated features and compared forecasts with actuals to trace input-data issues. |
| Data Engineer | Enterprise Lakehouse Modernisation | Oct 2023 – May 2024 | Built Bronze, Silver and Gold layers in Azure Databricks and Delta Lake. Tuned Spark partitions and joins, and published curated datasets to Azure Synapse for Power BI. |
| ETL Developer | Metadata-Driven ETL Architecture & Integration | Aug 2022 – Sep 2023 | Built reusable Azure Data Factory pipelines for SQL Server and REST APIs, with incremental loads into ADLS Gen2 and source-to-target checks. |
| Data Analyst | SQL Data Analytics & Business Intelligence | Dec 2021 – Jul 2022 | Built SQL datasets for KPI reporting, tuned queries with indexes and reconciled dashboard inputs against source transactions. |

## Featured Project — Pharma Enterprise Azure Lakehouse

**Independent hands-on implementation | Status: In progress**

### Business problem

Build a reusable ingestion pipeline for pharmaceutical source data, with centralised configuration, secure connectivity, audit logging and incremental extraction.

### Implemented architecture

```mermaid
flowchart LR
    SQL[SQL Server: PharmaSourceDB] --> SHIR[Self-hosted Integration Runtime]
    SHIR --> ADF[ADF reusable child Copy pipeline]
    CT[SQL metadata control table] --> L[ADF Lookup]
    L --> F[ForEach enabled source]
    F --> ADF
    KV[Azure Key Vault] -. Credentials .-> ADF
    ADF --> B[ADLS Gen2 Bronze: CSV]
    ADF --> AU[SQL pipeline audit]
```

### Implemented components

| Component | Implementation |
| --- | --- |
| Source | Local SQL Server: Patients, Medicines, Prescriptions and Sales |
| Ingestion | Parameterised ADF parent/child pipelines using Lookup, ForEach and Copy Activity |
| Connectivity | Self-hosted Integration Runtime for local SQL Server access |
| Storage | ADLS Gen2 Bronze, CSV output and run-specific folders |
| Security | Key Vault-backed SQL credentials; separate SQL reader and audit-writer identities |
| Observability | SQL stored procedure audit logging for pipeline execution and failure investigation |
| Incremental ingestion | SQL watermark filtering; verified zero-change incremental test |

### SQL — Source data validation

Example reconciliation query for the initial four source tables:

```sql
USE PharmaSourceDB;

SELECT 'Patients' AS SourceTable, COUNT(*) AS RecordCount
FROM dbo.Patients
UNION ALL
SELECT 'Medicines', COUNT(*) FROM dbo.Medicines
UNION ALL
SELECT 'Prescriptions', COUNT(*) FROM dbo.Prescriptions
UNION ALL
SELECT 'Sales', COUNT(*) FROM dbo.Sales;
```

### Azure Data Factory — Metadata-driven orchestration

The control table holds source schema, source table, target folder, target filename, load type, enabled flag and last watermark. Lookup retrieves enabled source entries, and ForEach passes configuration to the reusable ingestion logic.

ADF parameter mapping expressions:

```text
pSchemaName = @item().SourceSchema
pTableName  = @item().SourceTable
pFileName   = @item().TargetFileName
```

### SQL — Incremental extraction

Example watermark filter for the Patients source (watermark parameters are supplied at runtime):

```sql
SELECT *
FROM dbo.Patients
WHERE UpdatedAt > @LastWatermark
  AND UpdatedAt <= @CurrentWatermark;
```

### Validation results

- Successfully ingested four source tables into Bronze and reconciled the initial 29-record sample with the SQL audit.
- Verified a zero-change incremental run for Patients.
- Observed failure audit records during troubleshooting and resolved an ADF audit-expression type issue and incremental query expression issue.

These results describe the tested sample implementation, not production-scale performance. This page does not represent untested pipeline stages as completed.

### New Azure environment — verified 2 December 2026

- Created resource group `rg-hari-pharma-dev-new` in an active Azure subscription with authorised project access.
- Created ADLS Gen2 storage account `stharipharma26new` (Standard LRS, hierarchical namespace enabled).
- Created the private `pharma` container and verified it is available.
- Created Azure Data Factory `adf-hari-pharma-new26` (resource shown in the new resource group).
- Deployed Azure Key Vault `kv-hari-pharma-new26` successfully (verified from Azure deployment confirmation, 2 December 2026).
- Verified Contributor access inherited from the active subscription and Key Vault Secrets Officer assignment on `kv-hari-pharma-new26` for the project user (2 December 2026).
- Verified that the SQL reader and audit-writer secrets are present and enabled in Key Vault. Recovered a soft-deleted reader secret without purging it. Secret values and SQL authentication have not yet been tested.
- ADF managed identity `Key Vault Secrets User` assignment reported complete; access test pending.
- Registered the local self-hosted integration runtime node with the new Azure Data Factory successfully. Verified in ADF Studio that both the Azure runtime and the new self-hosted runtime report Running. SQL connectivity has not yet been tested.
- **Next:** test the Key Vault and SQL linked services, configure storage access, and restore ingestion pipelines. New-environment pipeline executions remain unverified.

## Five-project roadmap — 28 days, 7 focused hours/day

| Project | Planned days | Status |
| --- | ---: | --- |
| Pharma Enterprise Azure Lakehouse | 5 | In progress |
| Global Shipping — SFTP and REST API integration | 5 | Planned |
| Retail Analytics — Microsoft Fabric | 6 | Planned |
| DocuPulse — Snowflake | 6 | Planned |
| Real-Time FinTech Streaming — Event Hubs and Delta Lake | 5 | Planned |
| Final testing, diagrams and documentation | 1 | Planned |

Portfolio projects are independent hands-on work. We will publish tested milestones and keep unimplemented stages labelled as planned.

## Connect With Me

[Portfolio](https://rococo-strudel-fe43a0.netlify.app/)  
[LinkedIn](https://www.linkedin.com/in/haribabu-dataengineer/)

**Location:** Hyderabad, India  
**Open to:** Full-time Azure Data Engineering roles, including remote opportunities hiring from India
