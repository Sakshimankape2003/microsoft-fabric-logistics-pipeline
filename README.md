# Logistics Medallion Pipeline on Microsoft Fabric

Config-driven **Bronze → Silver → Gold** pipeline in Microsoft Fabric (Lakehouse, Warehouse, and Data Pipelines) for Salesforce-sourced `Account` and `Equipment` data. Built and verified in a trial workspace with lock-aware orchestration and documented fixes.

## How It Works
- **Master guard (`pipeline/file_data_master_pl.json`):** Checks `DW.CONFIGURATION.pipeline_run_status`, gates execution with `If Condition`, and invokes `pl_file_system_data_process1` (with an alert path when skipped).
- **Bronze → Silver → Gold:**
  - `notebooks/Load_Bronze_Initial_Full_Load.ipynb` → `bronze.dbo.Account`, `bronze.dbo.Equipment`
  - `notebooks/Bronze_To_Silver_Logistic.ipynb` → `silver.dbo.Account`, `silver.dbo.Equipment`
  - `notebooks/Silver_To_Gold.ipynb` → `gold.dbo.DIM_ACCOUNT_DETAILS`, `gold.dbo.FACT_EQUIPMENT`
- **DDL & Control Plane:** `sql/SQL query 1.sql`, `sql/SQL query 2.sql`, and `notebooks/bronze_ddl.ipynb`, `notebooks/silver_ddL.ipynb`, `notebooks/GOLD_DDL.ipynb`.

## Verified Runs
| Pipeline | Status | Run ID | Date |
| :--- | :--- | :--- | :--- |
| `file_data_master_pl` | Succeeded | `d7bd1995-6e4f-469f-bd2c-895e40eff01a` | `12/10/2026` |
| `pl_file_system_data_process1` | Succeeded | `386db879-462e-4694-8662-bdc09504b882` | `12/11/2026` |

![Master Pipeline Output](docs/screenshots/master-pipeline-output.png)
![Child Pipeline Output](docs/screenshots/child-pipeline-output.png)

## Fixes & Hygiene
- Sanitized IDs, endpoints, connection IDs, and alert recipients in `pipeline/file_data_master_pl.json`; excluded raw CSV/Excel via `.gitignore`.
- Flagged `SILVER_CONFIGURATION_TABLE` / DDL naming alignment, idempotent `pipeline_run_status` seeds, DataFrame/merge checks, and trial `HTTP 430` throttling notes.
