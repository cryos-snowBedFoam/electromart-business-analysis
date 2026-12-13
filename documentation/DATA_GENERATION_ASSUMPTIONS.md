# ElectroMart — Synthetic Data Generation Assumptions

## 1. Purpose

ElectroMart is a fictional UK online electronics retailer created as a synthetic business case study for practising SQL, Excel, Power BI and business data analysis.

The database was designed to simulate interconnected retail business operations and provide a realistic foundation for investigating business performance, identifying trends and developing management recommendations.

No real company or customer data is represented.

## 2. Dataset Scope and Structure

The dataset covers the period from 1 January 2024 to 31 December 2025 and consists of eight interconnected CSV datasets.

| Dataset | Records | Level of detail |
|---|---:|---|
| customers | 3,000 | One row per customer |
| products | 60 | One row per product |
| orders | 10,500 | One row per order |
| order_items | 16,901 | One row per order product line |
| supplier_cost_history | 1,440 | One row per product per month |
| marketing_campaigns | 144 | One row per campaign per month |
| inventory_snapshots | 43,860 | One row per product per day |
| customer_support | 4,200 | One row per customer enquiry |

The datasets use consistent identifiers and relationships to support relational database analysis.

The customer_support dataset also contains 16 records dated 1–6 January 2026. These records fall outside the main analysis period and are excluded from the 2024–2025 analysis.

## 3. Business and Data Design Assumptions

The synthetic database was designed around the following principles:

- **Realistic but manageable scale:** The dataset contains enough records to support meaningful analytical queries while remaining manageable for individual learning and portfolio work.
- **Relational consistency:** Customer, product, order and campaign identifiers connect the datasets and allow analysis across different business functions.
- **Multiple business functions:** The database represents sales, customers, products, supplier costs, marketing, inventory, delivery and customer support.
- **Time-based analysis:** Historical records support comparisons across months and years.
- **Analytical opportunities:** The data contains variations and business patterns that can be investigated rather than simply providing predetermined conclusions.
- **Data-quality considerations:** The dataset contains some data-quality imperfections that provide opportunities to practise data inspection, validation and preparation.

## 4. Key Modelling Assumptions

Several design choices support specific analytical activities:

- **Supplier costs:** Monthly purchase-cost records are available for each product. These provide a simplified basis for estimating cost of goods sold (COGS) and gross profit.
- **Marketing attribution:** Orders may be associated with marketing campaigns. Attributed revenue can be compared with campaign expenditure, but attribution does not establish incremental impact or causation.
- **Inventory:** Daily product-level inventory snapshots support stock availability and stockout analysis.
- **Delivery operations:** Order records contain delivery-related dates and operational fields for examining fulfilment and delivery performance.
- **Customer support:** Enquiry records support analysis of enquiry status and response times.

These are analytical modelling assumptions, not a complete representation of real-world retail accounting or operational systems.

## 5. Data Quality

The dataset contains observed data-quality issues, including missing operational fields and inconsistent region labels. The origin of these issues is not necessarily known.

These issues provide opportunities to practise:

- Identifying missing and inconsistent values.
- Checking primary and foreign key relationships.
- Validating dates and business rules.
- Distinguishing genuine business observations from data-entry or modelling issues.

The original source files should be retained as the raw datasets, with preparation and exclusions documented in the relevant analytical workflows.

## 6. Limitations

The following limitations should be considered when interpreting the results:

1. **Synthetic data:** The database does not represent actual transactions or the performance of a real UK retailer.
2. **No market representativeness:** Observed trends, customer behaviour and business metrics cannot be generalised to the UK electronics retail market.
3. **Simplified costing:** Monthly supplier purchase costs are used as a proxy for unit costs. This is not a full inventory valuation or accounting-based COGS methodology.
4. **Marketing attribution:** Campaign-attributed revenue does not demonstrate incremental revenue or profitability caused by marketing expenditure.
5. **Simulated operational patterns:** Delivery, inventory and customer support findings should be interpreted within the assumptions and limitations of the synthetic dataset.

## 7. Reproducibility Note

The project repository contains the generated CSV datasets, a database backup, analytical SQL scripts, an Excel workbook and a Power BI report.

The original detailed data-generation script and all record-level generation parameters are not currently available. Consequently, this document describes the confirmed dataset design principles and analytical assumptions rather than claiming to reproduce the exact record-generation process.