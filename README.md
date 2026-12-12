# Fabric Logistics Control-Plane & Medallion Pipeline

An end-to-end **metadata-driven Lakehouse and Warehouse pipeline** in Microsoft Fabric for Salesforce-sourced logistics/TMS entities (`Account` and `Equipment`), built and validated in a trial workspace with guarded orchestration, schema evolution notes, and real execution logs.

> **Maintainer:** Sakshi Mankape | **Stack:** Microsoft Fabric (OneLake, Lakehouse, Data Warehouse, Data Pipelines), PySpark, Spark SQL, T-SQL, Delta Lake

## Why This Project Stands Out
- **Lock-Aware Orchestration:** Uses `DW.CONFIGURATION.pipeline_run_status` to check whether the previous run completed before invoking child processing, paired with failure/alert handling (`Act-Email-Notification` in the sanitized template).
- **Config-Driven Layers:** Separates ingestion seeds (`OBJECTS_CONFIGURATION_TABLE`), Silver merge metadata (`SILVER_CONFIGURATION_TABLE`), Gold targets (`GOLD_OBJECTS_CONFIGURATION`), and column mappings (`Column_Mapping`).
- **Honest Engineering Notes:** Documents exact schema/seed drift discovered during testing, plus Spark capacity throttling (`HTTP 430`) mitigation strategies for Fabric trial environments.

## System Architecture

```text
Salesforce TMS (Account, Equipment)
        │
        ▼
[Fabric Data Pipeline: file_data_master_pl]
  ├── Set Variable (start timestamp)
  ├── Lookup (DW.CONFIGURATION.pipeline_run_status)
  └── If Condition
        ├── True  ──▶ Flag Check/Update ──▶ Invoke pl_file_system_data_process1
        └── False ──▶ Alert Notification (skipped run)
                                                    │
        ┌───────────────────────────────────────────┘
        ▼
[Child Pipeline: pl_file_system_data_process1]
  ├── Bronze  : notebooks/Load_Bronze_Initial_Full_Load.ipynb  ──▶ bronze.dbo.*
  ├── Silver  : notebooks/Bronze_To_Silver_Logistic.ipynb      ──▶ silver.dbo.*
  └── Gold    : notebooks/Silver_To_Gold.ipynb                 ──▶ gold.dbo.*

Repository Layout

microsoft-fabric-logistics-pipeline/
├── docs/
│   ├── Repository Map.png
│   └── screenshots/
│       ├── master-pipeline-output.png
│       └── child-pipeline-output.png
├── notebooks/
│   ├── bronze_ddl.ipynb
│   ├── Load_Bronze_Initial_Full_Load.ipynb
│   ├── silver_ddL.ipynb
│   ├── Bronze_To_Silver_Logistic.ipynb
│   ├── GOLD_DDL.ipynb
│   └── Silver_To_Gold.ipynb
├── pipeline/
│   └── file_data_master_pl.json        # Sanitized master pipeline export
├── sql/
│   ├── SQL query 1.sql                 # Control-plane DDL & initial seeds
│   └── SQL query 2.sql                 # Audit & run-status maintenance queries
├── .gitignore
└── README.md

Verified Pipeline Runs

Pipeline,Role,Status,Run ID,Date
file_data_master_pl,Master guard & orchestrator,Succeeded,d7bd1995-6e4f-469f-bd2c-895e40eff01a,12/10/2026
pl_file_system_data_process1,Medallion notebook runner,Succeeded,386db879-462e-4694-8662-bdc09504b882,12/11/2026

Sanitization & Re-Import Notes
pipeline/file_data_master_pl.json is sanitized for public hosting (workspace/artifact IDs, endpoints, connection IDs, and alert recipients are replaced with placeholders).

Before re-importing into Fabric, update the connection/artifact references and verify the post-run is_last_run_completed update behavior matches your desired retry policy.

Raw CSV/Excel extracts are intentionally excluded via .gitignore.

Known Issues & Next Hardening Steps
Seed & DDL Alignment: Reconcile LastActivityDate and qualified table names (bronze.dbo.*, silver.dbo.*) across SILVER_CONFIGURATION_TABLE seeds and DDL notebooks, and make DROP statements idempotent (IF EXISTS).

Idempotent Control Seeds: Prevent duplicate pipeline_run_status rows when re-running setup and audit SQL scripts.

Transformation Guards: Verify handle_nulls and data_type_casting DataFrame reassignment in notebooks/Bronze_To_Silver_Logistic.ipynb, and enforce IS_RUN == 1 plus dynamic merge keys in notebooks/Silver_To_Gold.ipynb.

Trial Capacity Resilience: Cancel idle Livy sessions in Monitoring hub and keep child notebooks sequential to reduce HTTP 430 (TooManyRequestsForCapacity) throttling.

