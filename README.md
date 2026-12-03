# Telco Customer Churn Analysis

![Telco Customer Churn Dashboard](images/dashboard.png)

> **Note:** This is a business case built on the public *Telco Customer Churn* sample dataset (a fictional telecom provider, originally published by IBM and hosted on Kaggle). It is not data from a real company.

**Tools:** Python (Pandas) | SQL (SQLite) | Power Query | DAX | Power BI

---

## 1. Business problem

A telecom provider with **7,043 customers** (phone, internet and add-on services, on monthly or yearly contracts) is losing customers and cannot see where the losses come from.

- **1,869 customers have left**, a churn rate of **26.54%**.
- Those customers represent **$139,131 of monthly revenue (30.5% of the total)**.
- Without knowing which customers are leaving, retention spending is untargeted.

## 2. Objective

Find out **who is leaving, and how much revenue it costs**, so the company can target retention instead of guessing.

Questions answered:
1. Which customer groups churn the most (contract type, tenure, payment method, internet service)?
2. How much monthly revenue is at risk, and where is it concentrated?
3. What should the company do about it?

## 3. Tools and technologies

| Phase | Tool | What it was used for |
|---|---|---|
| 1. Data preparation | **Python (Pandas)** | Loaded the raw CSV, fixed blank `TotalCharges` values, checked duplicates, created tenure groups and a churn flag, printed validation checks, exported a clean file |
| 2. Analysis and validation | **SQL (SQLite, DB Browser)** | Loaded the clean data into a database and wrote 6 queries: KPIs, churn by contract, a CTE for tenure groups, a window function (`RANK`) for payment methods, worst segments, and data-quality checks |
| 3. Cleaning in the BI tool | **Power Query** | Re-did the cleaning on the raw CSV inside Power BI: data types, error and null handling, duplicates, readable labels, tenure group column |
| 4. Measures | **DAX** | `Total Customers`, `Churned Customers`, `Churn Rate %`, `Revenue at Risk` |
| 5. Visualisation | **Power BI** | Interactive dashboard with KPI cards, charts, slicers and written findings |
| 6. Publishing | **Git and GitHub** | Version control and this repository |

## 4. Approach, step by step

**Phase 1: Understand and prepare the data (Python)**
- *Problem:* `TotalCharges` loaded as text because 11 rows were blank.
- *Solution:* Converted it to numeric and filled the blanks with 0. All 11 are customers with tenure 0 who had not been billed yet, so no customers were dropped.
- Also checked for duplicates (0 found), grouped tenure into 0-12, 13-24, 25-48 and 49+ months, and created a numeric churn flag.
- *Check:* 7,043 rows, 0 missing values left, overall churn rate 26.54%.

**Phase 2: Analyse and validate (SQL)**
- *Problem:* Needed a second, independent check on the numbers before building the dashboard.
- *Solution:* Re-calculated churn rate, churn by contract, by tenure and by payment method in SQL. The results matched Python.
- Used a **CTE** to compare each tenure group with the overall churn rate and a **window function** to rank payment methods by risk.

**Phase 3: Clean in Power Query**
- Loaded the raw file and rebuilt the cleaning steps so they are visible in Applied Steps: fixed `TotalCharges`, removed duplicates, converted `SeniorCitizen` from 0/1 to No/Yes, and added the `TenureGroup` column.

**Phase 4: Build DAX measures**
- Created the four core measures, using `CALCULATE` to filter to churned customers and `DIVIDE` to avoid divide-by-zero errors.

**Phase 5: Build the dashboard (Power BI)**
- KPI cards, churn by contract, a churn-by-tenure line chart split by contract, revenue at risk by contract, churn by internet service, churn by payment method, filter panels, and a short findings and action panel.

## 5. Key findings

| Finding | Result |
|---|---|
| Overall churn | 1,869 of 7,043 customers (26.54%) |
| Revenue at risk | $139,131 per month (30.5% of monthly revenue) |
| Month-to-month contracts | 42.71% churn, against 11.27% (one year) and 2.83% (two year) |
| Share of churn from month-to-month | About 89% of churned customers |
| Share of lost revenue from month-to-month | $120.85K of $139.13K (86.86%) |
| First-year customers (0-12 months) | 47.44% churn; 51.35% for month-to-month customers in that period |
| Payment method | Electronic check 45.29%, against 15.24% to 19.11% for the others |
| Internet service | Fiber optic 41.89%, DSL 18.96%, no internet 7.40% |

## 6. Recommendations

1. **Move month-to-month customers onto yearly contracts** with a discount or bonus, especially in months 1-12.
2. **Run a 90-day onboarding programme** (welcome call, check-ins) for new customers.
3. **Encourage automatic payments** with a small bill credit for electronic check users.
4. **Investigate fiber optic service quality and pricing**, since it has the highest churn of any internet type.

*Illustrative impact (an assumption, not a measured result):* if a retention offer kept 10% of the month-to-month revenue that is currently lost, the company would retain roughly $12K per month, about $145K per year.

## 7. Challenges and how I solved them

| Challenge | Solution |
|---|---|
| `TotalCharges` blanks broke the numeric type | Converted to a number and replaced errors and nulls with 0 (customers with tenure 0) |
| Conditional column showed only text operators | Changed `tenure` to a Whole Number first, then built the tenure groups |
| `SUM(MonthlyCharges)` gave an error in Power BI | `MonthlyCharges` was stored as text; changed it to Decimal Number in Power Query |
| DAX circular dependency error | A new measure had overwritten an existing one; created each measure separately from a new measure |
| Cards showed numbers like "2K" | Added display measures using `FORMAT` so cards show full values |

## 8. Limitations

- The data is a single snapshot, so the findings show **correlation, not proven cause**.
- It is a fictional sample dataset with no cost or campaign data, so the impact estimate is illustrative.
- This is a descriptive analysis. A predictive churn model would be a sensible next step.

## 9. Repository contents

| File | Description |
|---|---|
| `Telco-Customer-Churn.csv` | Raw dataset |
| `telco_churn_clean.csv` | Output of the Python cleaning script |
| `clean_data.py` | Python data cleaning and validation |
| `load_sql.py` | Loads the clean data into a SQLite database |
| `queries.sql` | The 6 SQL queries |
| `churn_dashboard.pbix` | Power BI dashboard (open with Power BI Desktop) |
| `images/dashboard.png` | Dashboard screenshot |

## 10. How to reproduce

```
pip install pandas
python clean_data.py      # creates telco_churn_clean.csv
python load_sql.py        # creates churn.db
```
Open `churn.db` in DB Browser for SQLite and run `queries.sql`, then open `churn_dashboard.pbix` in Power BI Desktop.

## Data source

Telco Customer Churn sample dataset (IBM sample data, available on Kaggle).

## Author

**Lochan C** | [LinkedIn](https://linkedin.com/in/lochan9207) | [GitHub](https://github.com/lochan9207)
