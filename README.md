# Analytics Architecture for Information Security Governance

> End-to-end architecture for source integration, operational automation, dataset design, semantic modelling, access security and governed reporting.

[![Status](https://img.shields.io/badge/status-portfolio%20case%20study-blue)](#project-status)
[![Focus](https://img.shields.io/badge/focus-analytics%20engineering%20%7C%20data%20governance-green)](#what-this-project-demonstrates)
[![Technologies](https://img.shields.io/badge/technologies-power%20query%20%7C%20power%20bi%20%7C%20dax-orange)](#technologies-and-tools)

Portuguese version: [Português](README.pt-BR.md)

## Project status

This repository presents an anonymised portfolio version of an analytics architecture for Information Security Governance.

The project represents an end-to-end process built from layers of sources, automation, transformation, datasets, semantic models, quality controls, access security, monitoring and dashboards. Power BI is one delivery and consumption layer of the architecture, not the whole solution.

The published version contains no real corporate data. The data, names, examples and values shown are synthetic, fictitious or generalised for demonstration purposes. Information presented in images was censored or recreated to prevent the exposure of data, identifiers or internal references.

<p align="center">
<img
    src="assets/architecture/03_Fluxograma.png"
    alt="Flowchart of the architecture and governance process"
    width="60%"
  >
</p>

## Intended audience

This document was written for four readers.

**Technical recruiters** who need to assess the scope and depth of the work quickly. For them, the sections "What this project demonstrates" and "Operational impact" carry the essentials.

**Data architects and engineers** who want to understand modelling decisions, dataset segmentation, environment control and quality handling. For them, the layers and data model sections go into technical detail.

**Governance, risk and compliance managers** who want to understand what the solution delivers and how information is controlled. For them, the sources, quality and access security sections are the path.

**BI professionals moving into architecture**, looking for an example of layered organisation applied to a real GRC domain.

## What this project demonstrates

| Layer | Volume | Content |
| --- | --- | --- |
| 1. Data sources | 55 origins | GRC platform reports, CMDB and approval extracts, evidence library, governance lists and campaign data |
| 2. Automation | 49 flows | 11 monitoring, 6 creation, 6 update, 23 deletion, 1 Power Query consolidation and 2 standalone monitoring flows |
| 3. Datasets | 3 datasets and 51 tables | Main model with 39 tables plus two domain-segmented datasets |
| 4. PBIX files | 8 files | Navigation, Executive, Audit, Control Governance, Indicator, GRC Status Report, Phishing and Policy Exception |
| 5. Primary views | 17 dashboards | Entry screen for each process (38.64% of total) |
| 6. Secondary views | 27 dashboards | Detail, audit and investigation views (61.36% of total) |

The result is **44 governed dashboards** fed by a single source, with a measured gain of **420 hours per year**, equivalent to **0.205 FTE**.

## Business problem

Governance teams frequently manage controls, risks, audits, action plans, policy exceptions and awareness campaigns across multiple sources, systems and spreadsheets. When this information is consolidated manually, recurring problems appear:

- duplicated or inconsistent records;
- metrics that diverge between areas;
- incomplete or outdated information;
- weak traceability between a metric and its origin;
- repetitive consolidation and report preparation work;
- difficulty identifying overdue items and quality issues;
- exposure of information to users who do not need it.

The architecture was structured to turn heterogeneous operational sources into governed analytical information, with controlled stages of ingestion, transformation, modelling, validation, security and consumption.

## Architecture goals

The main goals are:

- organise an end-to-end analytical process;
- standardise sources and transformation rules;
- structure datasets by domain, audience and refresh need;
- improve the semantic model and its relationships;
- monitor overdue items, inconsistencies and incomplete rows;
- reduce manual consolidation of information;
- control data access according to each user's responsibility;
- deliver executive and operational views to support decisions;
- keep a more consistent, traceable and governed information source.

![Process flowchart](assets/architecture/03_Fluxograma_Zoom_1.png)

## Solution overview

The solution is organised into six main layers:

```mermaid
flowchart LR
    A[1. Data sources] --> B[2. Automation and refresh]
    B --> C[3. Transformation and standardisation]
    C --> D[4. Datasets and semantic models]
    D --> E[5. Quality and security controls]
    E --> F[6. Dashboards and monitoring]
    F --> G[Decision support and tracking]
```

The architecture combines structured sources, refresh processes, Power Query, Power BI semantic models, DAX measures, quality controls, Row-Level Security and dashboards for different audiences.

## Architecture layers

### 1. Data sources

The 55 origins are organised into eight groups.

- GRC platform reports: controls, remediation tasks, application and component relationships, policy exception approval flow and affected configuration items;
- governance planning boards;
- evidence library: control documents and audit, KRI and KPI evidence;
- consolidated phishing campaign base and monthly raw data archive;
- direct extracts from CMDB, compliance, approvals and task–configuration item relationships;
- schedules and tasks extracted from the work planning tool;
- intermediate analysis and consolidation bases;
- 29 governance lists covering action plans, risks, KRIs, KPIs, controls, exceptions, service accounts and audit scope.

### 2. Automation and refresh

The 49 flows connect the sources to the processing and consumption layers, split by intent: **11 monitoring**, **6 creation**, **6 update**, **23 deletion**, **1 Power Query consolidation** and **2 standalone monitoring flows**.

Responsibilities include refreshing records, controlled creation, change and deletion of items, identifying overdue items, handling incomplete rows, consolidating files and maintaining the information required by reports.

Each process runs according to its domain need, avoiding a single refresh frequency for everything when that is not necessary. The highest-volume flow processes **1,168 records** and updates **256 items in under 6 minutes**, writing only what changed, which represented a **57.72% reduction** in execution time.

![Process flowchart](assets/improvements/02_Automacoes_1.png)

### 3. Transformation and standardisation

The transformation layer was built in Power Query to:

- load structured and tabular sources;
- standardise column names and data types;
- handle missing and duplicated records;
- normalise statuses, risks and priorities;
- organise keys and references;
- consolidate related sources;
- prepare data for the semantic models;
- separate development and production loads.

Environment control uses a single parameter, `Modo`, which switches between DEV and PROD. In DEV, loading is capped by a row restriction expression, which reduces crashes during editing and shortens load time. The operating rule is simple: DEV while editing, PROD when publishing.

![Process flowchart](assets/improvements/01_Ambiente_DEV_PROD.png)

### 4. Datasets and semantic models

The architecture uses three independent datasets, segmented by domain, audience and refresh need. This separation stops every process from depending on a single refresh frequency and allows a more appropriate organisation of analytical consumption.

| Dataset | Main scope | Tables | Refresh frequency | Rationale |
| --- | --- | --- | --- | --- |
| Dataset 1 — Operational governance | Controls, risks, action plans, audits and operational indicators | 39 | Every 1 hour | Support frequent tracking of overdue items and operational change |
| Dataset 2 — Awareness campaigns | Results and indicators of security campaigns | 7 | Monthly | Refresh compatible with the campaign tracking cycle |
| Dataset 3 — Policy exceptions | Policy exceptions and periodic consolidation information | 5 | Weekly | Data with lower refresh need and weekly cycle tracking |

Segmenting the datasets also helps to:

- reduce unnecessary refreshes;
- organise content by process and audience;
- simplify model administration;
- better control performance;
- apply access permissions more appropriately;
- align refresh frequencies with the real need of each domain.

#### Semantic model evolution

In an early stage, the semantic model did not follow a clear criterion for organising relationships between tables. That structure made navigation, measure maintenance and understanding of dependencies between facts, dimensions and auxiliary tables harder.

| Initial model |  | Reorganised model |  | Final model |
|---|:---:|---|:---:|---|
| <img src="assets/architecture/01_Modelo_Semantico_1.png" alt="Initial semantic model" width="240"> | **→** | <img src="assets/architecture/01_Modelo_Semantico_2.png" alt="Reorganised semantic model" width="240"> | **→** | <img src="assets/architecture/01_Modelo_Semantico_3.png" alt="Final semantic model" width="240"> |

As an evolution, the model was reorganised into a star schema, with tables grouped by purpose — facts, dimensions, portfolios, users and auxiliaries — and new fact tables automatically attached to the matching dimension.

![Process flowchart](assets/architecture/01_Modelo_Semantico_4.png)

This reorganisation delivered:

- clearer relationships;
- better separation of responsibilities between tables;
- a structure that is easier to navigate and maintain;
- greater coherence in data organisation;
- better understanding of the model's dependencies;
- a more adequate basis for segmenting datasets by refresh frequency.

Two additional datasets were then split from the main model to serve domains with different refresh needs. The result was an architecture with three independent datasets, each associated with its own purpose, audience and cadence.

### 5. Quality and security controls

The quality layer was structured to identify and track, in every cycle:

- empty mandatory fields;
- duplicated business keys;
- invalid dates or dates in inconsistent order;
- inconsistent status values or values outside the approved domain;
- orphan records without a valid dimension reference;
- divergences between related sources;
- information outdated relative to the dataset cadence;
- overdue items in governance processes;
- incomplete rows that should not reach analytical consumption;
- alignment between metric definitions and DAX measures.

The verification results feed two operational panels. The **Overdue Items Panel** lists items in arrears per governance list. The **Blank Rows Panel** applies a completeness filter and offers a direct correction action. Nothing incomplete reaches a dashboard.

![Process flowchart](assets/improvements/03_Automacoes_2_Monitoramento.png)

#### Access security with RLS

A second security line was applied through **Row-Level Security (RLS)** to segment data access according to each user's profile and responsibility.

The implementation allows:

- controlling which records each user can see;
- restricting access by area, process or responsibility;
- letting managers see their teams' information;
- preventing a user from accessing records outside their scope;
- applying the principle of least privilege;
- centralising access rules in the semantic model;
- preserving a personalised analysis experience per profile.

RLS does not replace platform access controls. It works as an additional security layer applied at the row level of the data, complementing workspace, dataset, report and environment permissions.

### 6. Dashboards and monitoring

The consumption layer delivers 44 dashboards for different audiences and needs, including:

- executive tracking;
- controls and remediation;
- audits and testing;
- risks and exceptions;
- key risk indicators;
- key performance indicators;
- awareness campaigns;
- overdue items and data quality;
- team and manager level tracking.

![Process flowchart](assets/architecture/02_Integracao_ServiceNow.png)

### Executive report evolution

Previously, the executive report was assembled as static PowerPoint slides. The team had to check different dashboards, locate updated percentages and figures, and transfer that information manually into the presentation.

Two fronts changed the process. The operational report became a governed dashboard with status views per discipline. And the executive presentation started embedding Power BI dashboards, so the main indicators refresh automatically from the dataset, reducing the time spent searching, checking and transcribing figures manually.

The executive narrative is still adjusted manually, since it depends on the context and interpretation of the period. To support this step, the text is kept in a SharePoint list connected to the dataset. This way, the dashboard presents refreshed indicators alongside the matching narrative, keeping the flexibility required for executive communication without losing data automation.

This flow combines:

- Power BI dashboards embedded in slides;
- automatic refresh of indicators from the datasets;
- reduced manual consolidation of percentages and figures;
- SharePoint list as the source of executive text;
- separation between automated data and management interpretation;
- greater consistency between the dashboard and the presentation used with leadership.

![Process flowchart](assets/improvements/04_Paineis_Status_Report.png)

## Data model

The model was organised into generic analytical entities, such as:

- control facts;
- action plan facts;
- audit facts;
- policy exception facts;
- awareness campaign facts;
- date dimensions;
- process dimensions;
- owner dimensions;
- risk dimensions;
- status dimensions;
- origin dimensions;
- quality results;
- metric definitions;
- auxiliary security and access tables.

Each table or entity was documented with:

- business purpose;
- granularity;
- primary key;
- main foreign keys;
- refresh frequency;
- data owner;
- quality rules;
- security application;
- known limitations.

## Operational impact

The gains below were measured in the project environment, across four initiatives.

| Initiative | Annual gain | FTE recovered |
| --- | --- | --- |
| Governance status report consolidation | 312 h | 0.15 |
| Phishing campaign consolidation | 47 h | 0.024 |
| Policy exception tracking | 40 h | 0.02 |
| Web-only model consumption | 21 h | 0.011 |
| **Total** | **420 h** | **0.205** |

The values represent hours of operational work returned to the team. They are not a financial metric or an audited gain.

## Technologies and tools

- Power Query;
- Power Automate;
- Microsoft Power BI;
- DAX;
- SharePoint;
- OneDrive;
- semantic models;
- star schema;
- Row-Level Security (RLS);
- refresh automations;
- tabular sources and structured lists.

## Repository scope

This is a documentation repository. It contains architecture description, technical decisions and visual records.

It does not include executable source code, `.pbix` files, connection definitions, credentials, datasets, extracts or any operational data. The environment is proprietary and is not distributed.

## Limitations

- The implementation runs entirely on low-code tools, without a version-controlled pipeline in code.
- There is no dedicated storage layer with history, partitioning or data versioning.
- The operating model is manual: no CI/CD, automated tests or instrumented observability.
- The environment is proprietary/institutional, which prevents a public demonstration of the solution running.

## Next steps

- adopt a dedicated database for the analytics layer;
- version the transformation layer in code, with declarative tests and continuous integration;
- build a dedicated storage layer with history and partitioning;
- instrument observability to monitor runs, failures and volumes.

## Data, privacy and security

No real corporate data is published in this repository. All information is fictitious, synthetic, generalised or recreated for portfolio purposes.

Images were censored or rebuilt to prevent exposure of personal data, employee names, real identifiers, internal URLs, credentials, corporate environment names, proprietary rules and confidential organisational information.

## Repository structure

```text
.
├── README.md
├── README.pt-BR.md
├── .gitignore
└── assets/
    ├── architecture/
    │   ├── 01_Modelo_Semantico_1.png      # Initial model
    │   ├── 01_Modelo_Semantico_2.png      # Reorganised model
    │   ├── 01_Modelo_Semantico_3.png      # Final model
    │   ├── 01_Modelo_Semantico_4.png      # Model grouped by purpose
    │   ├── 02_Integracao_ServiceNow.png   # GRC platform integration
    │   ├── 03_Fluxograma.png              # Full architecture flowchart
    │   └── 03_Fluxograma_Zoom_1.png       # Detail of the first layers
    └── improvements/
        ├── 01_Ambiente_DEV_PROD.png       # Environment parameter
        ├── 02_Automacoes_1.png            # Automation flow
        ├── 03_Automacoes_2_Monitoramento.png  # Quality panels
        └── 04_Paineis_Status_Report.png   # Status dashboards
```

## Author

Bruno P. Brito

Data generalist focused on analytics engineering, data governance, Power BI, semantic modelling, data quality and decision-support solutions.
