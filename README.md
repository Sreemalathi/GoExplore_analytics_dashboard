# GoExplore_DataStudio_analytics_dashboard

A business intelligence project analyzing sales performance and market expansion opportunities for **GoExplore**, a camping and hiking equipment supplier, using **Google BigQuery**, **Google Sheets**, and **Looker Studio (Data Studio)**.

---

## Project Overview

GoExplore sells outdoor/camping equipment through a network of retailers across 21+ countries. This project turns raw transactional data into an interactive BI dashboard that supports two core business questions:

1. **Retailer & product performance** — Which retailer types, products, and regions drive the most revenue and profit?
2. **Market expansion** — Which new countries should GoExplore prioritize for growth?

The dataset spans **January 2015 – July 2018** and covers **562 retailers**.

---

## Tools & Tech Stack

| Tool | Purpose |
|---|---|
| **Google BigQuery** | Data warehousing, SQL joins/aggregation across sales, retailer, product, and payment method tables |
| **Google Sheets** | Ad-hoc analysis for market expansion metrics (GDP, HDI, Gini Index, labour cost) external data |
| **Looker Studio** | Interactive dashboard build, blending BigQuery + Sheets sources |

**Core tables:** `dailysales`, `retailers`, `products`, `methods`

---

## Dashboard Pages

### 1. Retailer Overview
KPI scorecards (Total Revenue, Avg Order Value, Total Orders, Active Retailers) with year-over-year comparison by retailer type and a country-level quantity vs. revenue breakdown.

### 2. Product Overview
Revenue and profit margin by product line, plus top 10 performing product brands.

### 3. Performance Overview
Store-level efficiency metrics (Average Order Value, Orders per Store, Revenue per Store) and a full-year revenue trend line.

### 4. Market Expansion Analysis
Evaluates four target countries — **Norway, Portugal, Czechia, Poland** — against macroeconomic indicators (GDP per capita, HDI, Gini Index, household consumption, labour cost) to produce a tiered strategic recommendation for expansion.

---

## Key Findings

- **Outdoors Shops** delivered the strongest YoY growth (+47.3% quantity, +62.4% revenue), outpacing traditional Department Stores.
- **Personal Accessories** and **Golf Equipment** are the top-grossing product lines by revenue.
- The **United States, United Kingdom, and Germany** are the top three markets by combined quantity and revenue.
- Revenue trend shows seasonal dips (e.g., around July) with recovery into Q3/Q4.

---

## Methodology

1. **Extract & join** — Combined `dailysales`, `retailers`, `products`, and `methods` tables in BigQuery using `LEFT JOIN`s (retailers as base table) to preserve zero-sale retailers for accurate active-retailer counts.
2. **Supplement** — Pulled macroeconomic indicators (GDP, HDI, Gini Index, labour cost) into Google Sheets, external data from Worldbank records
3. **Visualize** — Connected both sources to Looker Studio; validated KPI consistency between the Sheets and BigQuery calculations before publishing.

---

## Repository Structure

```
├── README.md
├── sql/                  # BigQuery queries used for KPI and blended tables
├── sheets/                # Market expansion indicator data
└── dashboard/             # Looker Studio dashboard link / exported PDF
```

---

## Author

Sree Malathi — [LinkedIn](https://linkedin.com/in/sree-malathik)
