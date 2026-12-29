# Bank Loan Analysis Dashboard

## Project Overview
An interactive **Bank Loan Analysis Dashboard** built using **Power BI**, **Power Query**, **DAX**, and **Excel** to analyze **39,000+ bank loan records**. This project provides comprehensive insights into loan performance, customer creditworthiness, portfolio health (Good Loan vs. Bad Loan), regional lending trends, and payment recovery metrics to support data-driven business reporting and risk management.

---

## Tech Stack
- **Power BI Desktop**: Interactive data modeling, visualizations, and executive dashboards
- **Power Query (M)**: Data extraction, cleaning, transformation, and standardization
- **DAX (Data Analysis Expressions)**: Dynamic KPIs, time intelligence, and custom loan status calculations
- **Microsoft Excel**: Raw dataset storage, initial data profiling, and ad-hoc validation
- **SQL**: Independent KPI, monthly trend, state-wise, and loan status validation queries (see `sql_queries.sql`)

---

## Key Performance Indicators (KPIs) Tracked
- **Total Loan Applications** (MTD & MoM tracking)
- **Total Funded Amount** (Total capital disbursed to borrowers)
- **Total Amount Received** (Total repayments collected from borrowers)
- **Average Interest Rate**
- **Average Debt-to-Income (DTI) Ratio**
- **Good Loan vs. Bad Loan Metrics**:
  - Good Loan Percentage & Applications (`Fully Paid` + `Current`)
  - Bad Loan Percentage & Applications (`Charged Off`)
  - Good Loan vs. Bad Loan Funded Amount
  - Good Loan vs. Bad Loan Amount Received

---

## Data Cleaning & Transformation (Power Query)
1. **Data Ingestion**: Imported the 39,000+ record bank loan dataset from Excel/CSV into Power Query.
2. **Data Type Standardization**: Converted `issue_date`, `last_credit_pull_date`, `last_payment_date`, and `next_payment_date` to proper Date types; formatted `loan_amount`, `total_payment`, `annual_income`, `int_rate`, and `dti` as numeric/decimal types.
3. **Handling Missing & Null Values**: Audited null values in `emp_title` and `emp_length`, replacing or categorizing blanks consistently for customer-wise reporting.
4. **Derived Columns**:
   - Extracted **Month**, **Month Number**, and **Year** from `issue_date` for time-series and MoM trend analysis.
   - Created a **Loan Status Category** column classifying `Fully Paid` and `Current` as **Good Loan**, and `Charged Off` as **Bad Loan**.
   - Standardized **Verification Status** (`Verified`, `Source Verified`, `Not Verified`) for customer verification analysis.
5. **Trimming & Formatting**: Cleaned whitespace and standardized text casing across `address_state`, `home_ownership`, `purpose`, and `grade` fields.

---

## DAX Measures & Business Logic
All reusable DAX formulas are available in [`dax_measures.dax`](./dax_measures.dax), covering:
- **Loan Amount & Payment Analysis**: `Total Loan Applications`, `Total Funded Amount`, `Total Amount Received`, `Average Interest Rate`, and `Average DTI`.
- **Loan Status Classification (Good Loan vs. Bad Loan)**: Dedicated measures calculating Good Loan and Bad Loan application counts, percentages, funded amounts, and amounts received.
- **Customer Verification**: Segmented measures and slicers evaluating loan performance across `Verified`, `Source Verified`, and `Not Verified` borrowers.

---

## Dashboard Visualizations & Business Reporting
- **Executive Summary View**: KPI cards for Total Applications, Funded Amount, Amount Received, Avg Interest Rate, and Avg DTI, alongside a Good Loan vs. Bad Loan donut/KPI breakdown.
- **State-Wise Analysis**: Filled map / regional bar charts highlighting funded amounts, application volumes, and repayment performance across U.S. states (`address_state`).
- **Customer-Wise & Profile Visualizations**:
  - Breakdown by **Customer Verification Status** (`Verified`, `Source Verified`, `Not Verified`)
  - **Employment Length** (`emp_length`) and **Home Ownership** (`home_ownership`) impact on loan approval and repayment
  - **Loan Purpose** (`purpose`) and **Term** (`36 months` vs. `60 months`) distribution
- **Monthly Trends**: Line/area charts tracking loan issuance and payment recovery trends over time.

---

## Setup Instructions
1. **Download or Clone the Repository**:
   - Clone this repository or download the project files locally.
2. **Prepare the Dataset**:
   - Place your bank loan dataset (Excel/CSV containing the 39,000+ loan records) in a local project folder.
3. **Open or Build the Power BI Report**:
   - Open **Power BI Desktop**.
   - If opening an existing `.pbix` file, update the data source path via **Transform Data > Data source settings** to point to your local dataset and click **Refresh**.
   - If building from scratch:
     1. Use **Get Data > Excel / Text/CSV** to load the dataset into **Power Query** and apply the cleaning steps listed above.
     2. Load the cleaned table (e.g., `financial_loan`) into the Power BI data model.
     3. Create a **Measures** table and copy the formulas from `dax_measures.dax`.
     4. Build the Executive Summary, State-Wise, and Customer-Wise report pages using the KPIs and dimensions.
4. **Optional SQL Validation**:
   - Run the queries in `sql_queries.sql` against your SQL database (`financial_loan` table) to cross-check all dashboard KPIs and aggregations.
