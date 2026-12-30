# Warehouse Data Quality & Governance Monitoring System

An end-to-end portfolio project demonstrating how SQL, Python, MySQL and Power BI can be used to audit warehouse inventory data, identify data quality issues, prioritise findings, reconcile inconsistent values and communicate results through an interactive dashboard.

> **Project scope:** This is a portfolio simulation using an FMCG inventory dataset. It demonstrates warehouse data quality practices; it is not an implementation of an AWS warehouse management system.

## Project Overview

Reliable inventory reporting depends on accurate, consistent and complete data. This project builds a practical workflow to profile inventory records, define data quality rules, execute SQL and Python checks, investigate exceptions, create a validated reporting table and present findings in Power BI.

The source table is preserved. Remediation is performed in a separate validated table so that original values remain available for comparison and traceability.

## Objectives

- Profile the source inventory dataset and understand its structure.
- Create SQL-based data quality audit checks.
- Store data quality rules and audit results in MySQL.
- Automate validation checks using Python and Pandas.
- Prioritise data quality issues for investigation and remediation.
- Reconcile source inventory values against a defined calculation.
- Build a Power BI dashboard for inventory and data quality monitoring.

## Tools & Technologies

- **Database:** MySQL 8.4
- **Querying:** SQL
- **Programming:** Python, Pandas
- **Notebook environment:** Jupyter Notebook
- **Visualisation:** Power BI, DAX
- **Version control:** GitHub

## Workflow

1. **Data preparation and profiling** — inspect the dataset, review columns and data types, and load the source data into MySQL.
2. **SQL data auditing** — check duplicate identifiers, missing values, supplier and warehouse consistency, date logic, quantity rules, inventory values and valid categories/statuses.
3. **Data quality framework** — define 12 rules and store execution results in dedicated MySQL tables; expose a summary view and stored procedure.
4. **Python automation and investigation** — run the validation rules with Pandas, compare results with SQL outputs and prioritise exceptions by severity.
5. **Reconciliation and remediation** — compare the original inventory value with a recalculated value and preserve the original source table.
6. **Power BI reporting** — present inventory KPIs, warehouse and category analysis, audit status, affected records and remediation results.

## Data Quality Findings

The dataset contains **999 inventory records**. The audit framework includes 12 rules.

Key findings from the audit include:

| Check | Finding | Treatment |
|---|---:|---|
| Duplicate SKU identifiers | 0 | Pass |
| Missing values in checked fields | 0 | Pass |
| Supplier ID/name consistency | 0 exceptions | Pass |
| Warehouse ID/location consistency | 0 exceptions | Pass |
| Audit date earlier than received date | 250 records | Investigate |
| Reserved plus committed quantity exceeds on-hand quantity | 28 records | Investigate; business definitions may overlap |
| Damaged quantity exceeds on-hand quantity | 5 records | Investigate; stock definition needs confirmation |
| Inventory value differs from quantity × unit cost | 960 records | Recalculated in validated reporting table |

The findings labelled **Investigate** are not automatically treated as confirmed errors because the underlying business definitions require clarification.

## Reconciliation & Remediation

The original `raw_inventory` table was not overwritten.

A separate `validated_inventory` table was created with the additional field:

```sql
recalculated_inventory_value_usd =
    ROUND(Quantity_On_Hand * Unit_Cost_USD, 2)
```

For the 999 records:

- 39 original inventory values matched the calculation within the defined tolerance.
- 960 records did not match.
- The recalculated value was added to the validated table for reporting.
- A remediation log records the action and the 960 affected records.

This calculation is an explicit project rule for the reporting dataset. It should be confirmed against an organisation's inventory valuation policy before being used in a real operational system.

## Power BI Dashboard

The dashboard brings together:

- Total inventory value, SKU count and inventory quantity.
- Inventory value by warehouse and category.
- Overall and latest audit status distributions.
- Latest audit issues by data quality rule.
- Affected record counts.
- Remediation metrics.
- Warehouse and category slicers.

**Power BI Dashboard Preview**

![Power BI Dashboard](https://raw.githubusercontent.com/erhankurnaz26/warehouse-data-quality-governance/main/dashboard_preview.jpg)

[Open the Power BI report file](dashboard.pbix)

## Repository Structure

```text
warehouse-data-quality-governance/
├── data/
├── notebooks/
├── sql/
├── powerbi/
├── screenshots/
├── README.md
└── .gitignore
```

The folders will contain the project source files, notebook(s), Power BI report and dashboard evidence.

## How to Run

1. Install MySQL 8.4 and create a database named `warehouse_data_quality`.
2. Import the inventory source data into the `raw_inventory` table using the supplied schema and import process.
3. Run the SQL scripts in sequence to create the data quality rules, results tables, audit views/procedures and reconciliation tables.
4. Configure the MySQL connection in the Python notebook using your own local credentials. Do not commit credentials.
5. Run the notebook to profile data, execute validation checks and record audit results.
6. Connect Power BI to the MySQL database and load the reporting tables used by the dashboard.

Exact script names and execution order may be adjusted to match the final files committed to this repository.

## Limitations & Notes

- The dataset is an FMCG inventory dataset and does not represent cloud infrastructure or server asset records.
- Some business rules require domain confirmation before exceptions can be classified as definitive errors.
- The inventory value recalculation uses on-hand quantity multiplied by unit cost as the project's reporting assumption.
- The project demonstrates a repeatable workflow, but it does not claim production scheduling, SLA enforcement or AWS service deployment.
- Do not commit database passwords, private connection strings or other secrets.

## Skills Demonstrated

SQL auditing and validation · MySQL data modelling · Python and Pandas · Data profiling · Data quality rule design · Root cause investigation · Issue prioritisation · Data reconciliation · Controlled remediation · Power BI · DAX · KPI reporting
