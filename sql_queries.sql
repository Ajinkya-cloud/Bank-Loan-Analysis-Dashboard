-- ============================================================================
-- Bank Loan Analysis Dashboard - SQL Validation Queries
-- Table: financial_loan (39,000+ bank loan records)
-- ============================================================================

-- 1. Overall Bank Loan KPIs
SELECT
    COUNT(id) AS total_loan_applications,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_amount_received,
    ROUND(AVG(int_rate) * 100, 2) AS avg_interest_rate_pct,
    ROUND(AVG(dti) * 100, 2) AS avg_dti_pct
FROM financial_loan;

-- 2. Good Loan vs. Bad Loan KPIs
SELECT
    CASE
        WHEN loan_status IN ('Fully Paid', 'Current') THEN 'Good Loan'
        WHEN loan_status = 'Charged Off' THEN 'Bad Loan'
        ELSE 'Other'
    END AS loan_category,
    COUNT(id) AS total_applications,
    ROUND(COUNT(id) * 100.0 / SUM(COUNT(id)) OVER (), 2) AS percentage_of_applications,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_amount_received
FROM financial_loan
GROUP BY
    CASE
        WHEN loan_status IN ('Fully Paid', 'Current') THEN 'Good Loan'
        WHEN loan_status = 'Charged Off' THEN 'Bad Loan'
        ELSE 'Other'
    END;

-- 3. Loan Status Summary
SELECT
    loan_status,
    COUNT(id) AS loan_count,
    SUM(total_payment) AS total_amount_received,
    SUM(loan_amount) AS total_funded_amount,
    ROUND(AVG(int_rate) * 100, 2) AS avg_interest_rate_pct,
    ROUND(AVG(dti) * 100, 2) AS avg_dti_pct
FROM financial_loan
GROUP BY loan_status
ORDER BY loan_count DESC;

-- 4. Monthly Trends (by Issue Date)
SELECT
    MONTH(issue_date) AS month_number,
    DATENAME(MONTH, issue_date) AS month_name,
    COUNT(id) AS total_loan_applications,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_amount_received
FROM financial_loan
GROUP BY MONTH(issue_date), DATENAME(MONTH, issue_date)
ORDER BY month_number;

-- 5. State-Wise Analysis
SELECT
    address_state AS state,
    COUNT(id) AS total_loan_applications,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_amount_received
FROM financial_loan
GROUP BY address_state
ORDER BY total_loan_applications DESC;
