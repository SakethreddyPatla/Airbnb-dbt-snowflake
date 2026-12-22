# Airbnb End-to-End Data Engineering Project (AWS S3 + Snowflake + dbt)

An end-to-end data engineering portfolio project processing Airbnb CSV datasets through a **Medallion Architecture (Bronze, Silver, Gold)** using **AWS S3**, **Snowflake**, **dbt Core**, and **Git**.

## Architecture Overview

- **Storage & Ingestion:** Raw CSV files stored in **AWS S3** and ingested into **Snowflake** databases/tables via external stages authenticated with **AWS IAM**.
- **Transformation Layer (`dbt Core`):**
  - **Bronze Layer:** Raw/staged sources with custom schemas, `source()` definitions, and baseline models.
  - **Silver Layer:** Cleansed and conformed entities using incremental loads, upsert logic, Jinja templates, custom macros, and ephemeral models.
  - **Gold Layer:** Analytics presentation layer supporting **Metadata-Driven Pipelines**, **One Big Table (OBT)** patterns, and a **Star Schema** (dimensions & facts).
- **Historization & Governance:** **dbt Snapshots** for **SCD Type-2** tracking and **dbt data/singular tests** (including warning severities) to catch rule violations.
- **Version Control:** Feature-branch development, commits, and merges into `main` via Git.

## Tech Stack

- **Cloud Data Warehouse:** Snowflake
- **Object Storage & Auth:** AWS S3, AWS IAM
- **Transformation & Testing:** dbt Core (Snowflake adapter), SQL, Jinja, Macros
- **Tooling & VCS:** Python, Git, VS Code

