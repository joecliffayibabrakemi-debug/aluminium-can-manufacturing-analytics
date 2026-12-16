
Manufacturing performance analysis using SQL Server and Power Bi, covering production efficiency, quality, downtime, OEE and sustainability opportunities

<h1 align="center">Aluminium Can Manufacturing Analytics</h1>

<p align="center">
  <img src="https://img.shields.io/badge/SQL%20Server-CC2927?logo=microsoftsqlserver&logoColor=white" alt="SQL Server">
  <img src="https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black" alt="Power BI">
  <img src="https://img.shields.io/badge/Excel-217346?logo=microsoftexcel&logoColor=white" alt="Excel">
  <img src="https://img.shields.io/badge/Data-Synthetic-blue" alt="Synthetic data">
</p>

<p align="center">
  <b>SQL Server | Power BI | Manufacturing Performance | Sustainability Analytics</b>
</p>

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Business Objectives](#2-business-objectives)
3. [Tools and Technologies](#3-tools-and-technologies)
4. [Dataset Description](#4-dataset-description)
5. [Key Performance Indicators](#5-key-performance-indicators-kpis)
6. [Key Findings](#6-key-findings)
7. [Sustainability and UN SDGs](#7-sustainability-and-un-sustainable-development-goals)
8. [Business Recommendations](#8-business-recommendations)
9. [Power BI Dashboard](#9-power-bi-dashboard)
10. [Project Structure](#10-project-structure)
11. [Skills Demonstrated](#11-skills-demonstrated)
12. [Project Disclaimer](#12-project-disclaimer)

---

## 1. Project Overview

This project analyses aluminium can manufacturing operations using **SQL Server** and **Power BI** to evaluate production performance, product quality, equipment effectiveness, downtime and material efficiency.

The objective is to transform manufacturing data into actionable business insights that support operational efficiency, continuous improvement and sustainable production.

> [!NOTE]
> The project uses a **synthetic manufacturing dataset** created for learning and portfolio development. It does not contain actual operational records from GZ Industries or any other manufacturing company.

---

## 2. Business Objectives

The analysis focuses on the following objectives:

- [x] Evaluate production performance against planned targets
- [x] Monitor product rejection rates and quality performance
- [x] Identify major contributors to production downtime
- [x] Calculate Overall Equipment Effectiveness (OEE)
- [x] Analyse aluminium material consumption and opportunities for waste reduction
- [x] Develop interactive dashboards for manufacturing performance monitoring
- [x] Recommend data-driven improvements aligned with sustainable manufacturing

---

## 3. Tools and Technologies

| Tool | Application |
|------|-------------|
| **Microsoft Excel** | Data inspection and preparation |
| **SQL Server** | Data querying, transformation and analysis |
| **Power BI** | Data modelling, DAX and interactive dashboards |
| **Power Query** | Data cleaning and transformation |
| **DAX** | KPI calculations and performance measures |

---

## 4. Dataset Description

The project contains five related datasets covering **90 days** of simulated manufacturing operations across **two production lines** and **three shifts**.

| Dataset | Records | Description |
|---------|--------:|-------------|
| Production | 540 | Production targets, output, rejects, operating hours and aluminium consumption |
| Quality Inspections | 1,090 | Inspection samples, defects and quality measurements |
| Downtime Events | 295 | Equipment failures, changeovers, quality holds and other downtime events |
| Material Transactions | 360 | Material receipts, consumption, stock and estimated costs |
| Machine Master | 2 | Production line and rated machine capacity information |
| **Total** | **2,287** | |

---

## 5. Key Performance Indicators (KPIs)

The following manufacturing KPIs were calculated:

- Total Production
- Production Target
- Production Achievement %
- Rejected Cans
- Rejection Rate %
- First Pass Yield (FPY)
- Production Downtime Hours
- Availability %
- Performance %
- Quality %
- Overall Equipment Effectiveness (OEE)
- Aluminium Consumption

### KPI Calculations

| KPI | Formula |
|-----|---------|
| Production Achievement | `(Total Production / Production Target) × 100` |
| Rejection Rate | `(Rejected Cans / Total Production) × 100` |
| Availability | `(Actual Run Hours / Planned Run Hours) × 100` |
| Performance | `(Actual Production / Ideal Production) × 100` |
| Quality | `(Good Cans / Total Production) × 100` |
| OEE | `Availability × Performance × Quality` |

---

## 6. Key Findings

The analysis produced the following results from the synthetic dataset:

| KPI | Result |
|-----|-------:|
| Total Production | 28.49 million cans |
| Production Achievement | 94.28% |
| Rejected Cans | 442,720 |
| Rejection Rate | 1.55% |
| First Pass Yield | 98.45% |
| Production Downtime | 269.99 hours |
| Overall OEE | 30.11% |

### Operational Insights

#### 1. Production Performance
Production achievement was **94.28%**, indicating a gap between planned and actual production. This highlights an opportunity to investigate production constraints and improve output.

#### 2. Product Quality and Material Waste
The rejection rate was **1.55%**, representing **442,720 rejected cans**. Reducing defects at source could improve material efficiency and reduce manufacturing waste.

#### 3. Equipment Effectiveness
Overall OEE was **30.11%**. Performance was the weakest of the three OEE components, suggesting a need to validate machine capacity assumptions and investigate production speed losses.

#### 4. Downtime Analysis
Production downtime totalled **269.99 hours**. The recorded event analysis identified mechanical failure as the largest displayed downtime category, followed by changeover and quality hold.

| Rank | Downtime Category | Hours |
|-----:|-------------------|------:|
| 1 | Mechanical failure | 25 |
| 2 | Changeover | 18 |
| 3 | Quality hold | 16 |

> [!WARNING]
> Event-level downtime records should be reconciled with production-level downtime before treating the category breakdown as a complete explanation of total downtime.

---

> **Note:** Event-level downtime records should be reconciled with production-level downtime before treating the category breakdown as a complete explanation of total downtime.

---

## 7. Sustainability and UN Sustainable Development Goals

This project supports the exploration of manufacturing improvements aligned with the following SDGs:

| SDG | Focus Area | How This Project Contributes |
|-----|------------|------------------------------|
| **SDG 9** – Industry, Innovation and Infrastructure | Performance analytics | Identify production inefficiencies, monitor OEE and operational KPIs, and support continuous improvement through data-driven decisions |
| **SDG 12** – Responsible Consumption and Production | Waste reduction | Identify opportunities to reduce rejected cans and aluminium waste, recommend controlled scrap recovery and recycling, and monitor material consumption and production efficiency |
| **SDG 7** – Affordable and Clean Energy | Energy efficiency | Recommend energy-efficiency monitoring across production lines and establish energy consumption per 1,000 good cans as a potential KPI |
| **SDG 13** – Climate Action | Emissions monitoring | Recommend monitoring production-related energy consumption and associated emissions, and support future initiatives to reduce the environmental footprint of manufacturing |

> [!IMPORTANT]
> Energy consumption, carbon emissions and actual recycling performance were **not measured** in this dataset. These are proposed areas for future analysis.

---

## 8. Business Recommendations

Based on the findings, the following actions are recommended:

| # | Recommendation | Action |
|---|----------------|--------|
| 1 | **Improve production efficiency** | Investigate production shortfalls and machine performance losses to improve output |
| 2 | **Strengthen preventive maintenance** | Analyse recurring mechanical failures and establish maintenance priorities |
| 3 | **Reduce product rejection** | Investigate defect patterns by production line, shift and product |
| 4 | **Improve material utilisation** | Measure aluminium scrap generation and implement controlled recycling processes |
| 5 | **Monitor energy efficiency** | Introduce energy consumption KPIs to assess resource efficiency |
| 6 | **Strengthen performance monitoring** | Use interactive dashboards to track manufacturing KPIs and support continuous improvement |

---

## 9. Power BI Dashboard

The Power BI dashboard provides an interactive overview of manufacturing performance, including:

- Production versus target
- Production performance by line and shift
- Rejection rate analysis
- Downtime by event category
- OEE and its individual components
- Time-based performance trends

<img width="605" height="337" alt="Screenshot 2026-12-16 145537" src="https://github.com/user-attachments/assets/9276879d-b78a-45d0-ad4a-eee955dfedb6" />


---

## 10. Project Structure

```text
aluminium-can-manufacturing-analytics/
│
├── README.md
│
├── data/
│   ├── production.csv
│   ├── quality_inspections.csv
│   ├── downtime_events.csv
│   ├── material_transactions.csv
│   └── machine_master.csv
│
├── sql/
│   └── SQL_Exercises_and_Solutions.sql
│
├── power-bi/
│   ├── Aluminium_Can_Manufacturing.pbix
│   └── PowerBI_DAX_Measures.txt
│
├── documentation/
│   └── PowerBI_Guide.md
│
└── screenshots/
    └── dashboard_overview.png
```

---

## 11. Skills Demonstrated

- SQL querying and data analysis
- Data cleaning and transformation
- Relational data modelling
- Power BI dashboard development
- DAX calculations and KPI monitoring
- Manufacturing performance analysis
- Root-cause investigation
- Business insight generation
- Sustainability-focused recommendations

---

## 12. Project Disclaimer

> [!NOTE]
> This is an independent portfolio project developed using **synthetic manufacturing data** for educational and professional development purposes.
>
> The findings are illustrative and should not be interpreted as actual performance figures or operational insights from GZ Industries.

---

## Author

**Joecliff Ayibabrakemi Wilson**

**Project:** Aluminium Can Manufacturing Analytics

**Tools:** ![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?logo=microsoftsqlserver&logoColor=white) ![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black) ![Excel](https://img.shields.io/badge/Excel-217346?logo=microsoftexcel&logoColor=white)
