# Solution Architecture

## Architecture Overview

The solution implements an end-to-end data engineering and analytics workflow using Microsoft Fabric and the Medallion Architecture.

## Data Flow

```mermaid
flowchart TD
    A[Simulated CSV Datasets] --> B[Microsoft Fabric OneLake]
    B --> C[PySpark Data Ingestion]
    C --> D[Bronze Layer - Raw Data]
    D --> E[PySpark Transformation]
    E --> F[Silver Layer - Cleaned Data]
    F --> G[PySpark Gold Processing]
    G --> H[Gold Layer - Analytics Ready Data]
    H --> I[SQL Analytics Endpoint]
    H --> J[Direct Lake Semantic Model]
    J --> K[Power BI Dashboard]
```

## Architecture Components

| Component | Technology |
|---|---|
| Data Source | Synthetic CSV datasets |
| Data Storage | Microsoft OneLake |
| Lakehouse | LH_Ambulance_Analytics |
| Data Processing | PySpark |
| Storage Format | Delta Lake |
| Data Architecture | Bronze, Silver and Gold |
| Pipeline Orchestration | Microsoft Fabric Data Factory |
| Analytical Queries | T-SQL |
| Semantic Model | Direct Lake |
| Business Intelligence | Power BI |
| Version Control | GitHub |

## Data Quality

- Duplicate incident removal
- Missing arrival timestamp identification
- Invalid response time identification
- Data transformation and validation
- Response time calculations
- Incident data quality classification

## Processing Outcomes

- 3,000 processed incidents
- 2,963 valid responses
- 37 invalid or missing responses
- 98.77% data quality
- 17.31 minutes average response time
- 8 ambulance stations
- 24 ambulance vehicles

## Disclaimer

This project uses simulated data for educational and professional portfolio purposes. It does not represent actual ambulance service performance.
