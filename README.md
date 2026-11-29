# Information Security Governance Analytics Architecture

> A portfolio-safe reference implementation for governed analytics, data quality monitoring and operational reporting automation.

[![Status](https://img.shields.io/badge/status-portfolio%20case%20study-blue)](#project-status)
[![Focus](https://img.shields.io/badge/focus-analytics%20engineering%20%7C%20data%20governance-green)](#what-this-project-demonstrates)
[![Privacy](https://img.shields.io/badge/data-synthetic%20%2F%20sanitized-orange)](#data-privacy-and-security)

## Project status

This repository presents a sanitized and reproducible portfolio version of an enterprise Information Security Governance analytics initiative.

The original solution was developed in a corporate environment and included confidential sources, workflows, business rules and dashboards. This public repository must **not** contain corporate exports, personal data, credentials, internal URLs, screenshots with sensitive information or proprietary configuration.

The portfolio version uses synthetic data and generic source names to demonstrate the architecture, engineering decisions and governance practices without disclosing confidential information.

## Business problem

Governance teams often manage controls, risks, audits, action plans, policy exceptions and awareness campaigns across multiple systems and spreadsheets. When these sources are consolidated manually, common problems emerge:

- duplicated and inconsistent records;

- conflicting metrics between teams;

- incomplete or stale information;

- limited traceability from a dashboard metric to its source;

- repetitive reporting work;

- slow identification of pending actions and data-quality issues.

This project demonstrates how to turn heterogeneous operational sources into governed analytical products with validation, automation, semantic models and decision-oriented dashboards.

## Solution overview

The solution is organized as a multi-layer analytics architecture:

```mermaid
flowchart LR
    A[Operational sources\nCSV, XLSX, APIs, lists] --> B[Ingestion and validation]
    B --> C[Transformation and standardization]
    C --> D[Governed analytical models]
    D --> E[Quality and reconciliation checks]
    D --> F[Semantic models]
    E --> G[Quality monitoring]
    F --> H[Executive and operational dashboards]
    G --> H
    H --> I[Decision support and follow-up]
```

The public implementation is intentionally proportional to the portfolio objective. It focuses on reproducibility, data quality, model clarity and documentation rather than reproducing a proprietary enterprise environment.

## Main capabilities

### 1. Source administration

The reference architecture supports multiple source categories, such as:

- control and compliance records;

- audit schedules and findings;

- remediation and action-plan data;

- risk and exception records;

- key risk and performance indicators;

- security-awareness campaign results;

- organizational reference data.

In this repository, all sources are synthetic or sanitized.

### 2. Ingestion and transformation

The pipeline demonstrates how to:

- load structured files and tabular sources;

- standardize column names and data types;

- handle missing and duplicated records;

- normalize status, risk and priority values;

- preserve source metadata;

- produce reproducible analytical tables;

- separate development and production-sized loads.

### 3. Data-quality controls

The quality layer is designed to identify:

- blank required fields;

- duplicated business keys;

- invalid dates;

- inconsistent status values;

- orphan records;

- unexpected schema changes;

- mismatches between related source systems;

- stale or incomplete records.

Quality results are exposed as auditable records rather than hidden inside dashboard calculations.

### 4. Governed analytical models

The portfolio implementation follows a dimensional modelling approach with a clear separation between:

- facts;

- dimensions;

- reference tables;

- operational metadata;

- quality results;

- metric definitions.

Separate subject areas may be maintained when they have different audiences, security requirements or refresh patterns. Examples include governance operations, awareness campaigns and policy exceptions.

### 5. Decision-oriented dashboards

The analytical layer can support views for:

- executive status;

- controls and remediation;

- audits and testing;

- risks and exceptions;

- key risk indicators;

- key performance indicators;

- awareness campaigns;

- pending items and data-quality monitoring.

The dashboard is not the main product. Its purpose is to make governed information useful for prioritization and follow-up.

## What this project demonstrates

This project demonstrates practical experience with:

- analytics engineering;

- dimensional modelling;

- multi-source data integration;

- data-quality management;

- metric standardization;

- operational automation;

- governance-oriented reporting;

- reconciliation between source systems;

- development and production separation;

- measurable process improvement;

- communication between technical and non-technical stakeholders.

## Portfolio positioning

Within the proposed portfolio roadmap, this project fits primarily into:

### Primary fit: DataTrust Pipeline

It is a strong real-world foundation for a governed data product because it includes ingestion, validation, transformation, data-quality controls, semantic models and lineage-oriented documentation.

### Secondary fit: ContractGuard

The reconciliation and schema-change aspects can evolve into a focused data-contract and impact-analysis module. This should be developed as a separate extension rather than making the current project unnecessarily complex.

### Related capability: operational automation

The automation of reporting, refresh and quality checks is a relevant capability in its own right. It can be presented as an automation case study, but the project should not be described as an AI application unless an AI layer is added and evaluated separately.

### Not currently a fit for PolicyLens or TrustEval Lab

The current project does not demonstrate retrieval-augmented generation, LLM evaluation or AI safety testing. Those capabilities should remain separate projects so that the portfolio narrative stays clear and credible.

## Reference architecture

```
Synthetic / sanitized sources
        |
        v
Ingestion layer
        |
        v
Validation and data-quality rules
        |
        v
Standardized staging tables
        |
        v
Dimensional analytical models
        |
        +--> Reconciliation and quality reports
        |
        +--> Metric catalogue and definitions
        |
        v
Semantic layer
        |
        v
Operational and executive dashboards
```

## Suggested repository structure

```
is-governance-analytics/
├── app/
│   └── dashboard/
├── data/
│   ├── sample/
│   └── generated/
├── docs/
│   ├── architecture.md
│   ├── data-dictionary.md
│   ├── metric-catalogue.md
│   └── privacy-and-security.md
├── pipeline/
│   ├── ingest.py
│   ├── validate.py
│   ├── transform.py
│   └── reconcile.py
├── quality/
│   ├── rules.py
│   └── reports.py
├── models/
├── tests/
├── .github/
│   └── workflows/
├── .env.example
├── .gitignore
├── pyproject.toml
├── LICENSE
├── SECURITY.md
└── README.md
```

The exact structure should be adjusted to the real implementation. Do not claim folders, tests, dashboards or tools that are not present in the repository.

## Data model

A possible public data model includes the following generic entities:

- `fact_controls`;

- `fact_action_plans`;

- `fact_audits`;

- `fact_policy_exceptions`;

- `fact_awareness_campaigns`;

- `dim_date`;

- `dim_process`;

- `dim_owner`;

- `dim_risk`;

- `dim_status`;

- `dim_source`;

- `quality_results`;

- `metric_definitions`.

Each table should document:

- business purpose;

- grain;

- primary key;

- important foreign keys;

- refresh frequency;

- data owner;

- quality rules;

- known limitations.

## Quality and validation strategy

The public version should include automated tests for the most important business rules, including:

- required fields are not empty;

- business keys are unique where expected;

- dates are valid and ordered correctly;

- status values belong to the approved domain;

- fact records have valid dimension references;

- risk categories use the documented scale;

- source reconciliation differences are reported;

- metric definitions match the implemented calculations.

Example validation result:

```
Dataset: policy_exceptions
Run ID: 2026-portfolio-demo-001
Rows received: 1,000
Rows accepted: 972
Rows rejected: 28
Quality score: 97.2%
Critical issues: 0
Warnings: 3
```

The figures above are illustrative only. Replace them with values produced by the public synthetic dataset.

## Measuring operational impact

The original initiative demonstrated value through reduced manual consolidation and automated reporting activities. In the public version, impact should be measured with a reproducible before-and-after scenario:

| Activity | Manual baseline | Automated process | Improvement |
| --- | --- | --- | --- |
| Source consolidation | To be measured | To be measured | To be calculated |
| Data-quality review | To be measured | To be measured | To be calculated |
| Report preparation | To be measured | To be measured | To be calculated |
| Reconciliation | To be measured | To be measured | To be calculated |

Do not copy internal productivity figures into the public repository unless their publication has been explicitly authorized.

## Local setup

### Requirements

- Python 3.11 or newer;

- Git;

- optional: Docker;

- optional: Power BI Desktop or another compatible visualization tool if a dashboard file is included separately.

### Installation

```bash
git clone https://github.com/<your-username>/is-governance-analytics.git
cd is-governance-analytics
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\\Scripts\\activate
pip install -e ".[dev]"
```

### Configuration

Copy the example configuration file:

```bash
cp .env.example .env
```

Never place credentials, access tokens, internal URLs or corporate connection strings in `.env`, notebooks or committed files.

### Generate sample data

```bash
python -m pipeline.generate_sample_data
```

### Run validation

```bash
python -m pipeline.validate
```

### Run the transformation pipeline

```bash
python -m pipeline.run
```

### Run tests

```bash
pytest
```

### Start the dashboard

```bash
streamlit run app/dashboard/main.py
```

The commands above are a target interface for the public version. They must be updated to match the actual implementation before publication.

## Security, privacy and responsible publication

The original documentation contains an `INTERNAL USE ONLY` classification. Before publishing any repository or screenshot, perform a release review.

The public repository must exclude:

- corporate source files;

- personal or employee data;

- internal system names and URLs;

- access-control details;

- credentials and API keys;

- proprietary business rules;

- internal screenshots;

- exact operational counts when they are confidential;

- exported dashboards containing organizational information.

Use synthetic data, generic source labels and recreated dashboard screenshots. If the project is based on professional experience, describe it as a **sanitized portfolio case study** and clearly distinguish:

- what was implemented in the original environment;

- what is reproduced in this repository;

- what is illustrative;

- what cannot be disclosed.

## Limitations

This portfolio version does not claim to reproduce the original corporate environment. It does not provide:

- access to enterprise systems;

- production credentials;

- real organizational data;

- a complete enterprise data platform;

- formal certification or compliance evidence;

- production-level service guarantees.

The solution is a portfolio demonstration of architecture, analytics engineering and governance practices.

## Roadmap

- [ ] Add synthetic source generators;

- [ ] Add schema validation and data contracts;

- [ ] Add automated reconciliation reports;

- [ ] Add a metric catalogue;

- [ ] Add data lineage documentation;

- [ ] Add unit and integration tests;

- [ ] Add GitHub Actions for pipeline execution;

- [ ] Add a Streamlit quality dashboard;

- [ ] Add a public Hugging Face Space;

- [ ] Add a focused schema-impact module inspired by ContractGuard;

- [ ] Evaluate whether an AI assistant should be developed as a separate PolicyLens project.

## Author

**Bruno P. Brito**

Data and AI generalist focused on analytics engineering, data governance, reliable data products and decision-support systems.

## License

Choose a license only after confirming that all code and assets are safe to publish. Synthetic data and newly written portfolio code may use an open-source license, but corporate materials must not be redistributed without authorization.
