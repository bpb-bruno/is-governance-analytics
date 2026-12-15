# Analytics Architecture for Information Security Governance

> End-to-end architecture for source integration, operational automation, dataset structuring, semantic modelling, access security and governed reporting.

[![Status](https://img.shields.io/badge/status-portfolio%20case%20study-blue)](#project-status)
[![Focus](https://img.shields.io/badge/focus-analytics%20engineering%20%7C%20data%20governance-green)](#what-this-project-demonstrates)
[![Technologies](https://img.shields.io/badge/technologies-power%20query%20%7C%20power%20bi%20%7C%20dax-orange)](#technologies-and-tools)

Portuguese version: [Português](README.pt-BR.md)

## Project status

This repository presents an anonymised portfolio version of an analytics architecture for Information Security Governance.

The project represents an end-to-end process made up of layers of sources, automations, transformation, datasets, semantic models, quality controls, access security, monitoring and dashboards. Power BI is one of the delivery and consumption layers of the architecture, not the entirety of the solution.

The published version contains no real corporate data. The data, names, examples and values shown are synthetic, fictional or generalised for demonstration purposes. The information shown in images has been censored or recreated to prevent the exposure of data, identifiers or internal references.

**About the volumes:** this document describes the architecture layers and patterns, not the exact scale of the source environment. Precise numbers of sources, flows, tables and artefacts have been deliberately generalised. The omission is intentional and is part of the publication criteria: what qualifies the work is the design of the solution and the technical decisions, not an inventory of the environment.

<p align="center">
  <img
    src="assets/architecture/03_Fluxograma.png"
    alt="Architecture and governance process flowchart"
    width="60%"
  >
</p>

## Intended audience

This document was written for four readers.

**Technical recruiters** who need to assess the scope and depth of the work quickly. For them, the sections "What this project demonstrates" and "Operational impact" hold the essentials.

**Data architects and engineers** who want to understand modelling decisions, dataset segmentation, environment control and quality handling. For them, the layers and data model sections go into the technical detail.

**Governance, risk and compliance managers** who want to understand what the solution delivers and how information is controlled. For them, the sources, quality and access security sections are the path.

**BI professionals moving into architecture**, who are looking for an example of layered organisation applied to a real GRC domain.

## What this project demonstrates

| Layer | Content |
| --- | --- |
| 1. Data sources | Multiple origins: GRC platform reports, CMDB and approval extracts, evidence library, governance lists and campaign data |
| 2. Automations | Monitoring, creation, update and deletion flows, Power Query consolidation and standalone monitoring |
| 3. Datasets | Main model plus additional datasets segmented by domain |
| 4. Report files | Navigation, executive, audit, control governance, indicator, GRC status, campaign and policy exception modules |
| 5. Primary views | Entry screen for each process |
| 6. Secondary views | Detail, audit and investigation |

The result is a set of governed dashboards fed by a single source, with gains measured in hours of operational effort returned to the team, detailed in the impact section.

## Business problem

Governance teams often manage controls, risks, audits, action plans, policy exceptions and awareness campaigns across multiple sources, systems and spreadsheets. When that information is consolidated manually, recurring problems appear:

- duplicate or inconsistent records;
- metrics that diverge between areas;
- incomplete or outdated information;
- poor traceability between a metric and its origin;
- repetitive consolidation and report preparation work;
- difficulty identifying pending items and quality problems;
- exposure of information to users who do not need access to it.

The architecture was structured to turn heterogeneous operational sources into governed analytical information, with controlled stages of ingestion, transformation, modelling, validation, security and consumption.

## Architecture goals

The main goals are:

- to organise an end-to-end analytical process;
- to standardise sources and transformation rules;
- to structure datasets by domain, audience and refresh requirement;
- to improve the semantic model and its relationships;
- to monitor pending items, inconsistencies and incomplete rows;
- to reduce manual consolidation of information;
- to control data access according to each user's responsibility;
- to provide executive and operational views that support decisions;
- to maintain a more consistent, traceable and governed source of information.

![Process Flowchart](assets/architecture/03_Fluxograma_Zoom_1.png)

## Solution overview

The solution is organised into six main layers:

```mermaid
flowchart LR
    A[1. Data sources] --> B[2. Automations and refreshes]
    B --> C[3. Transformation and standardisation]
    C --> D[4. Datasets and semantic models]
    D --> E[5. Quality and security controls]
    E --> F[6. Dashboards and monitoring]
    F --> G[Decision support and follow-up]
```

The architecture combines structured sources, refresh processes, Power Query, semantic models in Power BI, DAX measures, quality controls, Row-Level Security and dashboards for different audiences.

## Architecture layers

### 1. Data sources

The origins are organised into functional groups:

- GRC platform reports: controls, remediation tasks, application and component relationships, policy exception approval flow and affected configuration items;
- governance planning boards;
- evidence library: control documents and audit evidence, KRI and KPI;
- consolidated phishing campaign base and monthly raw data archive;
- direct extracts from CMDB, compliance, approvals and task–configuration item relationships;
- schedules and tasks extracted from the work planning tool;
- intermediate analysis and consolidation bases;
- governance lists, including action plans, risks, KRIs, KPIs, controls, exceptions, service accounts and audit scope.

### 2. Automations and refreshes

The flows connect the sources to the processing and consumption layers, divided by intent: **monitoring**, **creation**, **update**, **deletion**, **Power Query consolidation** and **standalone monitoring flows**.

Responsibilities include updating records, creating, changing and controlled deletion of items, identifying pending items, handling incomplete rows, consolidating files and maintaining the information the reports require.

Each process runs according to the needs of its domain, avoiding refreshing all information at the same frequency when that is not necessary. The highest-volume flows process more than a thousand records and update hundreds of items in a few minutes, writing only what changed — which represented a reduction of over 50% in execution time.

![Process Flowchart](assets/improvements/02_Automacoes_1.png)

### 3. Transformation and standardisation

The transformation layer was built with Power Query to:

- load structured and tabular sources;
- standardise column names and data types;
- handle missing and duplicate records;
- normalise status, risks and priorities;
- organise keys and references;
- consolidate related sources;
- prepare data for the semantic models;
- separate development and production loads.

Environment control was implemented with a single parameter, `Modo`, that switches between DEV and PROD. In DEV, loading is limited by a row-restriction expression, which reduces lockups during editing and shortens load time. The operating rule is simple: DEV while editing, PROD when publishing.

![Process Flowchart](assets/improvements/01_Ambiente_DEV_PROD.png)

### 4. Datasets and semantic models

The architecture uses three independent datasets, segmented by domain, audience and refresh requirement. That separation prevents every process from depending on a single refresh frequency and allows a more appropriate organisation of analytical consumption.

| Dataset | Main scope | Refresh frequency | Rationale |
| --- | --- | --- | --- |
| Dataset 1 — Operational governance | Controls, risks, action plans, audits and operational indicators | Every hour | Supports frequent follow-up of pending items and operational changes |
| Dataset 2 — Awareness campaigns | Results and indicators from security campaigns | Monthly | Refresh aligned with the campaign follow-up cycle |
| Dataset 3 — Policy exceptions | Policy exceptions and periodic consolidation information | Weekly | Data with lower refresh need, followed on a weekly cycle |

Dataset segmentation also helps to:

- reduce unnecessary refreshes;
- organise content by process and audience;
- simplify model administration;
- better control performance;
- apply access permissions more appropriately;
- align refresh frequencies with the real need of each domain.

#### Semantic model evolution

At an early stage, the semantic model did not follow a clear criterion for organising the relationships between tables. That structure made it hard to navigate the model, maintain the measures and understand the dependencies between facts, dimensions and auxiliary tables.

| Initial model |  | Reorganised model |  | Final model |
|---|:---:|---|:---:|---|
| <img src="assets/architecture/01_Modelo_Semantico_1.png" alt="Initial semantic model" width="240"> | **→** | <img src="assets/architecture/01_Modelo_Semantico_2.png" alt="Reorganised semantic model" width="240"> | **→** | <img src="assets/architecture/01_Modelo_Semantico_3.png" alt="Final semantic model" width="240"> |

As an evolution, the model was reorganised into a star schema, with tables grouped by purpose — facts, dimensions, portfolios, users and auxiliary tables — and new facts automatically associated with the corresponding dimension.

![Process Flowchart](assets/architecture/01_Modelo_Semantico_4.png)

This reorganisation delivered:

- clearer relationships;
- better separation of responsibilities between tables;
- a structure that is easier to navigate and maintain;
- greater coherence in how data is organised;
- better understanding of the model dependencies;
- a more suitable base for segmenting datasets by refresh frequency.

Next, two additional datasets were segmented from the main model to serve domains with different refresh requirements. The result was an architecture with three independent datasets, each tied to its own purpose, audience and periodicity.

### 5. Quality and security controls

The quality layer was structured to identify and track, in every cycle:

- empty mandatory fields;
- duplicate business keys;
- invalid or out-of-order dates;
- inconsistent status values or values outside the approved domain;
- orphan records without a valid reference in the dimensions;
- divergences between related sources;
- information that is outdated relative to the dataset's periodicity;
- pending items in governance processes;
- incomplete rows that should not reach analytical consumption;
- consistency between metric definitions and DAX measures.

The results of these checks feed two operational panels. The **Pending Items Panel** lists overdue items by governance list. The **Blank Rows Panel** applies a completeness filter and offers a direct correction action. Nothing incomplete reaches the dashboard.

![Process Flowchart](assets/improvements/03_Automacoes_2_Monitoramento.png)

#### Access security with RLS

A second security line was applied through **Row-Level Security (RLS)** to segment data access according to each user's profile and responsibility.

The implementation allows you to:

- control which records each user can see;
- restrict access by area, process or responsibility;
- let managers see information for their own teams;
- prevent a user from accessing records outside their scope;
- apply the principle of least privilege;
- centralise access rules in the semantic model;
- preserve a personalised analysis experience per profile.

RLS does not replace the platform's access controls. It works as an additional security layer applied at the row level of the data, complementing workspace, dataset, report and environment permissions.

### 6. Dashboards and monitoring

The consumption layer provides dashboards for different audiences and needs, including:

- executive follow-up;
- controls and remediation;
- audits and testing;
- risks and exceptions;
- key risk indicators;
- key performance indicators;
- awareness campaigns;
- pending items and data quality;
- team and manager follow-up.

![Process Flowchart](assets/architecture/02_Integracao_ServiceNow.png)

### Evolution of the executive report

The executive report used to be assembled in static PowerPoint slides. The team had to consult different dashboards, locate updated percentages and numbers, and transfer that information manually into the presentation.

The process changed on two fronts. The operational report became a governed dashboard, with status views by discipline. And the executive presentation began embedding Power BI dashboards, so the main indicators refresh automatically from the dataset, reducing the time spent searching for, checking and manually transcribing numbers.

The executive narrative is still adjusted by hand, because it depends on the context and the interpretation of the period. To support that step, the text is kept in a SharePoint list connected to the dataset. The dashboard then presents the updated indicators together with the corresponding narrative, keeping the flexibility executive communication needs without losing data automation.

This flow combines:

- Power BI dashboards embedded in slides;
- automatic indicator refresh from the datasets;
- less manual consolidation of percentages and numbers;
- a SharePoint list as the source of the executive text;
- separation between automated data and managerial interpretation;
- greater consistency between the dashboard and the presentation used with the board.

![Process Flowchart](assets/improvements/04_Paineis_Status_Report.png)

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
- source dimensions;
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

| Initiative | Annual gain |
| --- | --- |
| Consolidation of the governance status report | 312 h |
| Consolidation of phishing campaigns | 47 h |
| Follow-up of policy exceptions | 40 h |
| Consuming the model on the web only | 21 h |
| **Total** | **420 h** |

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

This repository is documentary. It contains architecture description, technical decisions and visual records.

It does not include executable source code, `.pbix` files, connection definitions, credentials, datasets, extracts or any operational data. The environment is proprietary and is not distributed.

## Limitations

- The implementation runs entirely on low-code tools, with no pipeline versioned in code.
- There is no dedicated storage layer with data history, partitioning or versioning.
- Operation is manual: there is no CI/CD, no automated tests and no instrumented observability.
- The environment is proprietary/institutional, which prevents a public demonstration of the solution running.

## Next steps

- adopt a dedicated database for the analytical layer;
- version the transformation layer in code, with declarative tests and continuous integration;
- create a dedicated storage layer with history and partitioning;
- instrument observability to monitor runs, failures and volumes.

## Data, privacy and security

No real corporate data is published in this repository. The information is fictional, synthetic, generalised or recreated for portfolio purposes.

The images were censored or rebuilt to avoid exposing personal data, employee names, real identifiers, internal URLs, credentials, corporate environment names, proprietary rules and confidential organisational information.

No audit service provider, client, supplier or institution is identified. References to third parties were replaced with generic labels, and the quantitative volumes of the source environment were intentionally generalised.

## Directory structure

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
    │   ├── 01_Modelo_Semantico_4.png      # Grouped by purpose
    │   ├── 02_Integracao_ServiceNow.png   # GRC platform integration
    │   ├── 03_Fluxograma.png              # Full architecture flowchart
    │   └── 03_Fluxograma_Zoom_1.png       # Detail of the first layers
    └── improvements/
        ├── 01_Ambiente_DEV_PROD.png       # Environment parameter
        ├── 02_Automacoes_1.png            # Automation flow
        ├── 03_Automacoes_2_Monitoramento.png  # Quality panels
        └── 04_Paineis_Status_Report.png   # Status panels
```

## Author

Bruno P. Brito

Data generalist with a focus on analytics engineering, data governance, Power BI, semantic modelling, data quality and decision-support solutions.
