# Microsoft Fabric Metadata-Driven Logistics Medallion Pipeline

Metadata-driven Medallion Lakehouse and Warehouse pipeline in Microsoft Fabric for Salesforce-sourced Logistics/TMS entities (`Account` and `Equipment`).

## Author
Sakshi Mankape

## Architecture Overview
- **Control Plane (`DW.CONFIGURATION`):** Manages object seeds, pipeline lock/audit status (`pipeline_run_status`), Silver/Gold metadata (`SILVER_CONFIGURATION_TABLE`, `GOLD_OBJECTS_CONFIGURATION`), and field mappings (`Column_Mapping`).
- **Orchestration:** `pipeline/file_data_master_pl.json` checks run status, updates lock flags, and invokes `pl_file_system_data_process1`.
- **Medallion Flow:**
  1. `notebooks/Load_Bronze_Initial_Full_Load.ipynb` -> `bronze.dbo.Account`, `bronze.dbo.Equipment`
  2. `notebooks/Bronze_To_Silver_Logistic.ipynb` -> `silver.dbo.Account`, `silver.dbo.Equipment`
  3. `notebooks/Silver_To_Gold.ipynb` -> `gold.dbo.DIM_ACCOUNT_DETAILS`, `gold.dbo.FACT_EQUIPMENT`

## Repository Structure
- `notebooks/bronze_ddl.ipynb` — Bronze table definitions
- `notebooks/Load_Bronze_Initial_Full_Load.ipynb` — Initial Bronze ingestion
- `notebooks/silver_ddL.ipynb` — Silver table definitions
- `notebooks/Bronze_To_Silver_Logistic.ipynb` — Metadata-driven Silver transformations & merge
- `notebooks/GOLD_DDL.ipynb` — Gold dimension/fact definitions
- `notebooks/Silver_To_Gold.ipynb` — Gold load & merge logic
- `sql/SQL query 1.sql` — Control plane DDL & seed scripts
- `sql/SQL query 2.sql` — Run-status audit & reset queries
- `pipeline/file_data_master_pl.json` — Sanitized master pipeline export
- `docs/Repository Map.png` — Artifact-to-stage mapping reference
- `docs/screenshots/master-pipeline-output.png` — Master pipeline run proof
- `docs/screenshots/child-pipeline-output.png` — Child pipeline run proof

## Pipeline Execution Proof
- Master Pipeline (`file_data_master_pl`): **Succeeded** (`d7bd1995-6e4f-469f-bd2c-895e40eff01a`, `12/10/2026`)
- Child Pipeline (`pl_file_system_data_process1`): **Succeeded** (`386db879-462e-4694-8662-bdc09504b882`, `12/11/2026`)

![Master Pipeline Output](docs/screenshots/master-pipeline-output.png)
![Child Pipeline Output](docs/screenshots/child-pipeline-output.png)

## Known Limitations / Future Hardening
- Align `SILVER_CONFIGURATION_TABLE` seed names with lakehouse-qualified targets (`bronze.dbo.*`, `silver.dbo.*`).
- Verify `handle_nulls` and `data_type_casting` DataFrame reassignment in `notebooks/Bronze_To_Silver_Logistic.ipynb`.
- Enforce `IS_RUN == 1` filtering and dynamic merge key handling in `notebooks/Silver_To_Gold.ipynb`.
