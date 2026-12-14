# Logistics Data Platform on Microsoft Fabric

A metadata-driven **Bronze → Silver → Gold** data pipeline built on Microsoft Fabric (Lakehouse, Warehouse, and Data Pipelines) for Salesforce-sourced logistics entities (`Account` and `Equipment`). Rebuilt and verified in a Fabric trial workspace with lock-aware orchestration, sanitized pipeline exports, and documented fixes.

## Architecture

```mermaid
flowchart TD
  subgraph ORCH["Orchestration & Control Plane"]
    direction LR
    P["Master Pipeline<br/>file_data_master_pl<br/>(Lock & Status Gate)"] -->|"invokes"| C["Child Pipeline<br/>pl_file_system_data_process1"]
    CFG[("Warehouse DW<br/>DW.CONFIGURATION<br/>Metadata & Run Status")] <-->|"reads / updates"| P
  end

  subgraph MEDALLION["Medallion Data Flow (OneLake)"]
    direction LR
    SRC(["Salesforce TMS<br/>Account & Equipment"]) -->|"Full Load"| B[("Bronze Lakehouse<br/>bronze.dbo.*")]
    B -->|"Clean & Merge"| S[("Silver Lakehouse<br/>silver.dbo.*")]
    S -->|"Star Schema"| G[("Gold Layer<br/>DIM_ACCOUNT_DETAILS<br/>FACT_EQUIPMENT")]
  end

  C -.->|"executes notebooks"| B
  C -.->|"executes notebooks"| S
  C -.->|"executes notebooks"| G
  CFG -.->|"drives rules & mappings"| S
  CFG -.->|"drives targets"| G
```

| Layer / Component | Role | Repo File |
| :--- | :--- | :--- |
| **Bronze DDL** | Creates Bronze table structures | `notebooks/bronze_ddl.ipynb` |
| **Bronze Ingestion** | Initial full load into `bronze.dbo.*` | `notebooks/Load_Bronze_Initial_Full_Load.ipynb` |
| **Silver DDL** | Creates Silver table definitions | `notebooks/silver_ddL.ipynb` |
| **Silver Transform** | Metadata-driven cleaning & merge into `silver.dbo.*` | `notebooks/Bronze_To_Silver_Logistic.ipynb` |
| **Gold DDL** | Dimension and fact definitions | `notebooks/GOLD_DDL.ipynb` |
| **Gold Load** | Builds `DIM_ACCOUNT_DETAILS` & `FACT_EQUIPMENT` | `notebooks/Silver_To_Gold.ipynb` |
| **Control Plane** | Config tables, seeds, audit & reset queries | `sql/SQL query 1.sql`, `sql/SQL query 2.sql` |
| **Orchestration** | Sanitized master pipeline export | `pipeline/file_data_master_pl.json` |

## Metadata-Driven Design

Control-plane behavior is managed through `DW.CONFIGURATION` tables and SQL scripts:

| Config / Artifact | Purpose |
| :--- | :--- |
| `pipeline_run_status` | Tracks last-run completion flag to guard against overlapping/skipped runs |
| `GOLD_OBJECTS_CONFIGURATION` | Maps Gold dimension/fact targets |
| `Column_Mapping` | Field-level mapping support |

## Verified Runs

| Pipeline | Status | Run ID | Date |
| :--- | :--- | :--- | :--- |
| `file_data_master_pl` | Succeeded | `d7bd1995-6e4f-469f-bd2c-895e40eff01a` | `12/10/2026` |
| `pl_file_system_data_process1` | Succeeded | `386db879-462e-4694-8662-bdc09504b882` | `12/11/2026` |

### Master Pipeline Output
![Master Pipeline Output](docs/screenshots/master-pipeline-output.png)

### Child Pipeline Output
![Child Pipeline Output](docs/screenshots/child-pipeline-output.png)

## What I Changed & Hardened

* **Master status-flag bug fix:** Corrected the post-run status flag reset in `pipeline/file_data_master_pl.json` so successful runs do not block subsequent executions.
* **Public sanitization:** Replaced workspace IDs, artifact IDs, endpoints, connection IDs, and alert recipients with placeholders; excluded raw CSV/Excel files via `.gitignore`.
* **Repository organization:** Moved notebooks, SQL scripts, pipeline JSON, and visual proof into `notebooks/`, `sql/`, `pipeline/`, and `docs/`.

### Known Gaps & Next Steps
* Align `SILVER_CONFIGURATION_TABLE` seed names with qualified `bronze.dbo.*` / `silver.dbo.*` targets and make DDL `DROP` / seed scripts idempotent.
* Verify `handle_nulls` and `data_type_casting` DataFrame reassignment in `notebooks/Bronze_To_Silver_Logistic.ipynb`.
* Enforce `IS_RUN == 1` filtering and dynamic merge keys in `notebooks/Silver_To_Gold.ipynb`.
* Keep child notebook execution sequential and clear idle Livy sessions to reduce trial HTTP 430 throttling.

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
  silver_ddL.ipynb
pipeline/
  file_data_master_pl.json
sql/
  SQL query 1.sql
  SQL query 2.sql
.gitignore
README.md
```

## Tech Stack

Microsoft Fabric (OneLake, Lakehouse, Data Warehouse, Data Pipelines), PySpark, Spark SQL, T-SQL, Delta Lake, Git/GitHub

## Note

Built and validated by Sakshi Mankape in a Fabric trial workspace. Re-bind workspace/artifact IDs and connection references in `pipeline/file_data_master_pl.json` before importing into another Fabric environment.

