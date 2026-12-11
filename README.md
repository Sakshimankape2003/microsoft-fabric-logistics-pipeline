# Microsoft Fabric Metadata-Driven Logistics Medallion Pipeline

Metadata-driven Medallion Lakehouse and Warehouse pipeline in Microsoft Fabric for Salesforce-sourced Logistics/TMS entities (`Account` and `Equipment`).

## Author
Sakshi Mankape

## Architecture Overview
- **Control Plane (`DW.CONFIGURATION`):** Manages object seeds, pipeline lock/audit status (`pipeline_run_status`), Silver/Gold metadata (`SILVER_CONFIGURATION_TABLE`, `GOLD_OBJECTS_CONFIGURATION`), and field mappings (`Column_Mapping`).
- **Orchestration:** `file_data_master_pl` checks run status, updates lock flags, and invokes `pl_file_system_data_process1`.
- **Medallion Flow:**
  1. `Load_Bronze_Initial_Full_Load.ipynb` -> `bronze.dbo.Account`, `bronze.dbo.Equipment`
  2. `Bronze_To_Silver_Logistic.ipynb` -> `silver.dbo.Account`, `silver.dbo.Equipment`
  3. `Silver_To_Gold.ipynb` -> `gold.dbo.DIM_ACCOUNT_DETAILS`, `gold.dbo.FACT_EQUIPMENT`

## Repository Structure
- `bronze_ddl.ipynb` — Bronze table definitions
- `Load_Bronze_Initial_Full_Load.ipynb` — Initial Bronze ingestion
- `silver_ddL.ipynb` — Silver table definitions
- `Bronze_To_Silver_Logistic.ipynb` — Metadata-driven Silver transformations & merge
- `GOLD_DDL.ipynb` — Gold dimension/fact definitions
- `Silver_To_Gold.ipynb` — Gold load & merge logic
- `SQL query 1.sql` — Control plane DDL & seed scripts
- `SQL query 2.sql` — Run-status audit & reset queries
- `docs/Repository-Map.docx` — Artifact-to-stage mapping reference
- `docs/screenshots/` — Pipeline execution proof screenshots

## Pipeline Execution Proof
- Master Pipeline (`file_data_master_pl`): **Succeeded** (`d7bd1995-6e4f-469f-bd2c-895e40eff01a`, `12/10/2026`)
- Child Pipeline (`pl_file_system_data_process1`): **Succeeded** (`386db879-462e-4694-8662-bdc09504b882`, `12/11/2026`)

![Child Pipeline Output](docs/screenshots/child-pipeline-output.png)
![Master Pipeline Output](docs/screenshots/master-pipeline-output.png)

## Known Limitations / Future Hardening
- Align `SILVER_CONFIGURATION_TABLE` seed names with lakehouse-qualified targets (`bronze.dbo.*`, `silver.dbo.*`).
- Verify `handle_nulls` and `data_type_casting` DataFrame reassignment in `Bronze_To_Silver_Logistic.ipynb`.
- Enforce `IS_RUN == 1` filtering and dynamic merge key handling in `Silver_To_Gold.ipynb`.
