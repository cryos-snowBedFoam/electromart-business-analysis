# ElectroMart – End-to-End Business Data Analysis (2024–2025)

**A portfolio project by Mahdi Jafari | SQL Server · Power BI · Business Analytics**

## 1. Project Overview

ElectroMart is a fictional UK electronics retailer. This project analyses its business performance over two years (January 2024–December 2025), using SQL Server for data analysis and Power BI for interactive reporting.

The objective is to turn business data into actionable insights for four key stakeholders: the CEO, Finance Manager, Marketing Manager and Operations Manager.

The project originated from a management concern: despite revenue growth of 23.08% between 2024 and 2025, gross profit declined by 25.82% and gross profit margin fell from 21.23% to 12.80%. Management requested an investigation into the factors behind this deterioration and recommendations to support sustainable, profitable growth.

The analysis covers:

- Sales performance and revenue trends
- Product profitability and gross margins
- Customer behaviour and repeat purchasing
- Marketing campaign performance
- Delivery operations and customer support

## 2. Tools and Technologies

| Tool | Application |
|---|---|
| SQL Server / SSMS | Database management and analytical queries |
| SQL | Data analysis, aggregations, joins and business metrics |
| Power BI | Data modelling, DAX measures and interactive dashboards |
| Excel | Power Query data preparation, PivotTables, PivotCharts and business analysis |
| Git / GitHub | Version control and project documentation |

## 3. Power BI Dashboard

The Power BI report contains six pages:

1. Executive Overview
2. Sales Performance
3. Profitability
4. Customer Analytics
5. Marketing Analytics
6. Operations & Delivery

### Dashboard previews

**Executive Overview**

![Executive Overview](power_bi/screenshots/executive_overview.png)

**Profitability**

![Profitability](power_bi/screenshots/profitability.png)

**Operations & Delivery**

![Operations and Delivery](power_bi/screenshots/operations_delivery.png)

The complete Power BI files are available here:

- [Power BI report (.pbix)](power_bi/ElectroMart_Dashboard.pbix)
- [Dashboard export (.pdf)](power_bi/ElectroMart_Dashboard.pdf)

The supporting Excel analysis workbook is also available:

- [Excel analysis workbook (.xlsx)](excel/ElectroMart_Excel_Analysis.xlsx)

### Excel Analysis

Excel was introduced as an additional analytical tool, extending the project beyond SQL Server and Power BI. Power Query was used to combine multiple source tables into a consolidated item-level `Sales_Analysis` table and prepare the data for further analysis.

The Excel workbook currently covers financial performance and customer analytics, using PivotTables, PivotCharts and an interactive dashboard. Further analysis of marketing, operations, inventory and customer support is planned.

## 4. Key Business Findings

The analysis identified several important changes between 2024 and 2025.

| KPI | 2024 | 2025 | Change |
|---|---:|---:|---:|
| Revenue | £2.30m | £2.83m | +23.08% |
| Orders | 4,498 | 6,002 | +33.48% |
| Average Order Value | £511.41 | £471.72 | -7.76% |
| Gross Profit | £488,476 | £362,368 | -25.81% |
| Gross Profit Margin | 21.23% | 12.80% | -8.44 pp |
| Repeat Purchase Rate | 71.12% | 65.49% | -5.63 pp |
| Late Delivery Rate | 9.46% | 20.38% | +10.92 pp |

### Main observations

- **Sales growth:** Revenue increased by 23.08%, supported by a 33.48% increase in order volume, while average order value declined.
- **Profitability:** Gross profit and gross profit margin deteriorated despite revenue growth. Higher discounting, increased supplier costs and weak product-level margins warrant further investigation.
- **Customer behaviour:** The repeat purchase rate declined, indicating a potential customer retention concern.
- **Marketing:** Marketing expenditure increased by approximately 29%, while ROAS remained broadly stable at 4.29–4.31.
- **Delivery operations:** Delivery performance deteriorated. The analysis suggests that delays were more concentrated after dispatch, making courier performance an important area for investigation.

## 5. Management Recommendations

Based on the findings, the following actions are proposed:

- **CEO:** Prioritise profitable growth and monitor revenue, gross margin, customer retention and delivery performance together.
- **Finance Manager:** Investigate low- and negative-margin products, particularly within the smartphone category, and review pricing, discounting and supplier costs.
- **Marketing Manager:** Evaluate marketing channels using ROAS as an initial indicator, while investigating their contribution to incremental revenue and profit. Strengthen customer retention initiatives.
- **Operations Manager:** Investigate delivery delays by courier and region, distinguishing between dispatch and post-dispatch performance.

These recommendations identify areas for management action and further investigation; they should not be interpreted as proof of causation.

## 6. Data and Methodology

The project uses a synthetic relational dataset representing a fictional UK electronics retailer. It covers January 2024 to December 2025 and consists of eight interconnected datasets:

- Customers
- Products
- Orders
- Order items
- Supplier cost history
- Marketing campaigns
- Inventory snapshots
- Customer support

The SQL analysis is organised into 29 scripts covering sales, profitability, customers, marketing and operations.

The Power BI model uses relationships between dimension and fact tables, with DAX measures for key business metrics.

The dataset was designed to support practical business analysis, including time-based comparisons, profitability analysis, marketing performance and operational monitoring.

For further details, see:

- [Data Dictionary](documentation/README_data_dictionary.md)
- [Synthetic Data Generation Assumptions](documentation/DATA_GENERATION_ASSUMPTIONS.md)

## 7. Data Quality and Limitations

The dataset was inspected and minor preparation was carried out before analysis.

Important considerations include:

- Records with invalid delivery dates were excluded from relevant delivery performance calculations.
- Some courier and customer support response-time fields contain missing values.
- Customer support records outside the analysis period were excluded.
- Marketing ROAS measures attributed revenue relative to campaign expenditure; it does not establish incremental revenue or profit.
- The analysis identifies business trends and relationships, but does not establish causality.

All data in this project is fictional and created for portfolio and learning purposes.

## 8. Repository Structure

```text
electromart-business-analysis/
├── data/                 # Source CSV datasets
├── database/             # SQL Server database backup
├── documentation/
│   ├── DATA_GENERATION_ASSUMPTIONS.md
│   └── README_data_dictionary.md
├── excel/                # Excel analysis workbook
├── power_bi/
│   ├── screenshots/      # Dashboard previews
│   ├── ElectroMart_Dashboard.pbix
│   └── ElectroMart_Dashboard.pdf
├── report/               # Business performance report
├── sql/                  # 29 analytical SQL scripts
├── .gitignore
└── README.md
```

## 9. Business Performance Report

The accompanying report summarises the main findings, management recommendations and analytical limitations.

- [Business Performance Report (PDF)](report/ElectroMart_Business_Performance_Report.pdf)
- [Business Performance Report (Word)](report/ElectroMart_Business_Performance_Report.doc)

## 10. Reproducing the Analysis

The repository includes the CSV datasets, a SQL Server database backup, analytical SQL scripts and the Power BI report.

A typical workflow is:

1. Import the `ElectroMart.bacpac` database backup into SQL Server using SQL Server Management Studio.
2. Explore the database structure and review the data dictionary.
3. Run the relevant SQL scripts to examine the business metrics and findings.
4. Open the Power BI `.pbix` file to explore the data model, measures and dashboard pages.

## 11. Project Collaboration

This project was developed by **Mahdi Jafari**, with assistance from **ChatGPT (GPT-6)**.

ChatGPT supported the learning process, analytical problem-solving, SQL and DAX development, interpretation of results, and preparation of the documentation. The project implementation, analytical decisions, validation of results and final recommendations were reviewed and carried out by Mahdi.