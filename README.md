# aluminium-can-manufacturing-analytics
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
