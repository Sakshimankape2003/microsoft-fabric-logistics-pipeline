# Logistics Data Platform on Microsoft Fabric

A metadata-driven **Bronze → Silver → Gold** data pipeline built on Microsoft Fabric (Lakehouse, Warehouse, and Data Pipelines) for Salesforce-sourced logistics entities (`Account` and `Equipment`). Rebuilt and verified in a Fabric trial workspace with lock-aware orchestration, sanitized pipeline exports, and documented fixes (see [What I Changed](#what-i-changed-vs-the-reference-architecture))[cite: 4, 15].

## Architecture

```mermaid
flowchart TD
  P["Master: file_data_master_pl"] --> C["Child: pl_file_system_data_process1"]
  CFG[("DW.CONFIGURATION")] -.-> P
  SRC["Salesforce TMS"] --> B[("Bronze")] --> S[("Silver")] --> G[("Gold")]
  C -.-> B & S & G
  CFG -.-> S & G
```

| Layer / Component | Role | Repo File |
| :--- | :--- | :--- |
| **Bronze DDL** | Creates Bronze table structures | `notebooks/bronze_ddl.ipynb` |
| **Bronze Ingestion** | Initial full load into `bronze.dbo.*` | `notebooks/Load_Bronze_Initial_Full_Load.ipynb` |
| **Silver DDL** | Creates Silver table definitions | `notebooks/silver_ddl.ipynb` |
| **Silver Transform** | Metadata-driven cleaning & merge into `silver.dbo.*` | `notebooks/Bronze_To_Silver_Logistic.ipynb` |
| **Gold DDL** | Dimension and fact definitions | `notebooks/GOLD_DDL.ipynb` |
| **Gold Load** | Builds `DIM_ACCOUNT_DETAILS` & `FACT_EQUIPMENT` | `notebooks/Silver_To_Gold.ipynb` |
| **Control Plane** | Config tables, seeds, audit & reset queries | `sql/SQL query 1.sql`, `sql/SQL query 2.sql` |
| **Orchestration** | Sanitized master pipeline export | `pipeline/file_data_master_pl.json`[cite: 15] |

## Metadata-Driven Design

Control-plane behavior is managed through `DW.CONFIGURATION` tables and SQL scripts:

| Config / Artifact | Purpose |
| :--- | :--- |
| `pipeline_run_status` | Tracks last-run completion flag to guard against overlapping/skipped runs |
| `GOLD_OBJECTS_CONFIGURATION` | Maps Gold dimension/fact targets |
| `Column_Mapping` | Field-level mapping support[cite: 15] |

## Verified Runs

| Pipeline | Status | Run ID | Date |
| :--- | :--- | :--- | :--- |
| `file_data_master_pl` | Succeeded | `d7bd1995-6e4f-469f-bd2c-895e40eff01a` | `12/10/2026` |
| `pl_file_system_data_process1` | Succeeded | `386db879-462e-4694-8662-bdc09504b882` | `12/11/2026`[cite: 15] |

### Master Pipeline Output
![Master Pipeline Output](docs/screenshots/master-pipeline-output.png)[cite: 15]

### Child Pipeline Output
![Child Pipeline Output](docs/screenshots/child-pipeline-output.png)[cite: 15]

## What I Changed vs the Reference Architecture

Rebuilt and hardened while validating the pipeline in a Fabric trial workspace:

* **Master lock / status-flag reset fix:** Corrected the post-run status-flag update in `pipeline/file_data_master_pl.json` (`pipeline_run_status`) so a completed run cleanly resets the lock instead of blocking subsequent runs.
* **Two-tier master/child orchestration:** Separated gating/status control (`file_data_master_pl`) from layer execution (`pl_file_system_data_process1`) and captured verified run IDs across executions.
* **Public-repo sanitization:** Stripped workspace IDs, artifact IDs, SQL endpoints, connection IDs, and alert email recipients into placeholders, and excluded raw CSV/Excel extracts via `.gitignore`.
* **Structured repository layout:** Organized mixed workspace exports into dedicated `notebooks/`, `sql/`, `pipeline/`, and `docs/screenshots/` folders with execution proof[cite: 15].

### Remaining Gaps & Planned Fixes
* **Metadata alignment:** Standardize `SILVER_CONFIGURATION_TABLE` seeds to qualified `bronze.dbo.*` / `silver.dbo.*` names, include `Equipment` and `Column_Mapping` seeds in `sql/`, and make DDL/seed scripts idempotent.
* **Silver DataFrame reassignment:** Verify `handle_nulls` and `data_type_casting` return/reassignment in `notebooks/Bronze_To_Silver_Logistic.ipynb`.
* **Gold filtering & dynamic keys:** Enforce `IS_RUN == 1` filtering and config-driven merge keys in `notebooks/Silver_To_Gold.ipynb`.
* **Trial capacity stability (HTTP 430):** Keep child notebook execution sequential and clear idle Livy sessions to avoid `TooManyRequestsForCapacity` throttling on Fabric trial capacity[cite: 15].

## Repository Layout

```text
docs/
  Repository Map.png
  screenshots/
    child-pipeline-output.png
    master-pipeline-output.png
notebooks/
  Bronze_To_Silver_Logistic.ipynb
  GOLD_DDL.ipynb
  Load_Bronze_Initial_Full_Load.ipynb
  Silver_To_Gold.ipynb
  bronze_ddl.ipynb
  silver_ddl.ipynb
pipeline/
  file_data_master_pl.json
sql/
  SQL query 1.sql
  SQL query 2.sql
.gitignore
README.md
```[cite: 7, 15]

## Tech Stack

Microsoft Fabric (OneLake, Lakehouse, Data Warehouse, Data Pipelines), PySpark, Spark SQL, T-SQL, Delta Lake, Git/GitHub[cite: 15]

## Note

Built and validated by Sakshi Mankape in a Fabric trial workspace. Re-bind workspace/artifact IDs and connection references in `pipeline/file_data_master_pl.json` before importing into another Fabric environment[cite: 15].
