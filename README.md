
# Ambulance Emergency Response Analytics

## Project Overview

An end-to-end data engineering and analytics portfolio project designed to simulate ambulance emergency response operations across Western Australia.

The project demonstrates how raw operational data can be ingested, transformed, validated and delivered through an automated Microsoft Fabric pipeline to an interactive Power BI report.

**Author:** Kelvin Ayere  
**Location:** Perth, Western Australia  
**Analysis Period:** January – June 2026

## Live Interactive Report

[View Power BI Report](https://app.fabric.microsoft.com/view?r=eyJrIjoiODJhNmE1NGItZDYwOC00ZjNhLTlhM2YtNzUxMmQyZWQzMzcwIiwidCI6Ijk1OWQ2YmJlLTI5NzItNGQzYS04ZDI0LThkNWU3N2ZjY2JjZiJ9)

## Business Objectives

- Analyse ambulance emergency response times.
- Compare operational performance across stations.
- Evaluate response times by incident priority.
- Identify monthly and hourly demand patterns.
- Monitor ambulance vehicle assignments.
- Assess data quality and identify invalid or missing records.

## Technology Stack

| Technology | Application |
|---|---|
| Microsoft Fabric | Unified data analytics platform |
| OneLake | Centralised data storage |
| Apache Spark | Data processing |
| Python / PySpark | Data ingestion and transformation |
| Delta Lake | Structured table storage |
| SQL | Data validation and analytical queries |
| Fabric Data Factory | Pipeline orchestration |
| Direct Lake | Semantic modelling |
| DAX | Business intelligence calculations |
| Power BI | Interactive data visualisation |
| GitHub | Version control and documentation |

## Data Engineering Architecture

```mermaid
flowchart TD
    A[Simulated CSV Datasets] --> B[Bronze Layer]
    B --> C[Silver Layer]
    C --> D[Gold Layer]
    D --> E[SQL Analytics Endpoint]
    D --> F[Direct Lake Semantic Model]
    F --> G[Power BI Report]
    H[Fabric Data Factory Pipeline] -. Orchestrates .-> B
    H -. Orchestrates .-> C
    H -. Orchestrates .-> D
```

## Medallion Architecture

### Bronze Layer
- Ingested raw ambulance incident, station and vehicle datasets.
- Stored source records in Delta tables.

### Silver Layer
- Removed duplicate incident records.
- Standardised data formats.
- Validated arrival timestamps.
- Calculated ambulance response times.
- Classified valid, missing and invalid response records.

### Gold Layer
- Integrated incident, station and vehicle datasets.
- Created an analytics-ready table.
- Generated date, month and hour attributes for reporting.

## Key Results

| Performance Indicator | Result |
|---|---:|
| Raw incident records | 3,012 |
| Duplicate records removed | 12 |
| Total processed incidents | 3,000 |
| Ambulance stations | 8 |
| Ambulance vehicles | 24 |
| Average response time | 17.31 minutes |
| Valid response records | 2,963 |
| Missing arrival records | 26 |
| Invalid arrival records | 11 |
| Valid response data percentage | 98.77% |

## Power BI Report

The interactive report contains two analytical pages:

1. Executive Overview
2. Operational Performance

The report enables filtering by station, region, incident priority and month.

## Technical Challenges Resolved

- Spark capacity and session management.
- Data cleansing and duplicate removal.
- Missing and invalid timestamp handling.
- DAX circular dependency troubleshooting.
- Direct Lake authentication configuration.
- OAuth 2.0 cloud connections.
- Power BI public report deployment.

## Skills Demonstrated

- ETL pipeline development
- Data engineering
- Medallion architecture
- Data quality management
- Relational SQL joins
- Common table expressions and window functions
- Semantic modelling
- Business intelligence and reporting
- Cloud authentication and troubleshooting

## Data Disclaimer

This project uses entirely simulated ambulance operational data for educational and portfolio purposes. It does not represent actual ambulance service performance, patient records or official St John WA operational data.

## Dashboard Preview

### Executive Overview

![Executive Overview](screenshots/Executive_Overview.png)

### Operational Performance

![Operational Performance](screenshots/Operational_Performance.png)

## Microsoft Fabric Pipeline

The pipeline orchestrates Bronze ingestion, Silver transformation and Gold analytics using sequential notebook activities.

![Pipeline Orchestration](screenshots/Fabric_Pipeline_Orchestration.png)

### Successful Pipeline Execution

The complete pipeline executed successfully in 2 minutes and 32 seconds.

| Activity | Duration | Status |
|---|---|---|
| Bronze Ingestion | 55 seconds | Succeeded |
| Silver Transformation | 50 seconds | Succeeded |
| Gold Analytics | 35 seconds | Succeeded |

![Pipeline Execution](screenshots/Fabric_Pipeline_Execution.png)
