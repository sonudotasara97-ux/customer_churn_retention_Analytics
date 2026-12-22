-- ==========================================
-- PROJECT: CUSTOMER CHURN & RETENTION ANALYTICS
-- DATABASE: CUSTOMER_CHURN
-- TABLE: CUSTOMER_CHURN_DATA
-- TOTAL RECORDS: 7043
-- ==========================================


-- SECTION 1: DATA EXPLORATION
-- 1. View all customer records
SELECT *
FROM customer_churn_data;


-- 2. Total number of customers
SELECT COUNT(*) AS total_customers
FROM customer_churn_data;


-- 3. Check table columns and data
SELECT *
FROM customer_churn_data
LIMIT 10;


-- 4. Check customer gender distribution
SELECT gender, COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY gender;


-- 5. Check churn distribution
SELECT churn, COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY churn;

-- ==========================================
-- SECTION 2: OVERALL CHURN ANALYSIS
-- ==========================================

-- 1. Total customers, churned and retained customers

SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN churn = 'No' THEN 1 ELSE 0 END) AS retained_customers
FROM customer_churn_data;


-- 2. Overall churn rate

SELECT
    ROUND(
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customer_churn_data;


-- 3. Churn distribution with percentage

SELECT
    churn,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_churn_data), 2)
    AS percentage
FROM customer_churn_data
GROUP BY churn;

-- ==========================================
-- SECTION 3: GENDER & SENIOR CITIZEN ANALYSIS
-- ==========================================

-- 1. Gender-wise customer distribution

SELECT
    gender,
    COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY gender;


-- 2. Gender-wise churn analysis

SELECT
    gender,
    churn,
    COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY gender, churn
ORDER BY gender, churn;


-- 3. Senior citizen distribution

SELECT
    seniorcitizen,
    COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY seniorcitizen;


-- 4. Senior citizen churn analysis

SELECT
    seniorcitizen,
    churn,
    COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY seniorcitizen, churn
ORDER BY seniorcitizen, churn;


-- 5. Gender and senior citizen combined churn analysis

SELECT
    gender,
    seniorcitizen,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customer_churn_data
GROUP BY gender, seniorcitizen
ORDER BY churn_rate_percentage DESC;

-- ==========================================
-- SECTION 4: CONTRACT ANALYSIS
-- ==========================================

-- 4.1 Customer count by contract type

SELECT
    contract,
    COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY contract
ORDER BY total_customers DESC;


-- 4.2 Contract-wise churn analysis

SELECT
    contract,
    churn,
    COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY contract, churn
ORDER BY contract, churn;


-- 4.3 Contract-wise churn rate

SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customer_churn_data
GROUP BY contract
ORDER BY churn_rate_percentage DESC;


-- 4.4 Monthly revenue by contract type

SELECT
    contract,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_data
GROUP BY contract
ORDER BY monthly_revenue DESC;


-- 4.5 Average monthly charges and tenure by contract

SELECT
    contract,
    ROUND(AVG(monthlycharges), 2) AS average_monthly_charges,
    ROUND(AVG(tenure), 2) AS average_tenure_months
FROM customer_churn_data
GROUP BY contract;

-- ==========================================
-- SECTION 5: PAYMENT METHOD ANALYSIS
-- ==========================================

-- 5.1 Customer count by payment method

SELECT
    paymentmethod,
    COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY paymentmethod
ORDER BY total_customers DESC;


-- 5.2 Payment method-wise churn analysis

SELECT
    paymentmethod,
    churn,
    COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY paymentmethod, churn
ORDER BY paymentmethod, churn;


-- 5.3 Churn rate by payment method

SELECT
    paymentmethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customer_churn_data
GROUP BY paymentmethod
ORDER BY churn_rate_percentage DESC;


-- 5.4 Monthly revenue by payment method

SELECT
    paymentmethod,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_data
GROUP BY paymentmethod
ORDER BY monthly_revenue DESC;


-- 5.5 Rank payment methods by churn rate (Window Function)

WITH payment_churn AS (
    SELECT
        paymentmethod,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
        ROUND(
            SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
            / COUNT(*), 2
        ) AS churn_rate_percentage
    FROM customer_churn_data
    GROUP BY paymentmethod
)

SELECT
    paymentmethod,
    total_customers,
    churned_customers,
    churn_rate_percentage,
    RANK() OVER (ORDER BY churn_rate_percentage DESC) AS churn_rank
FROM payment_churn
ORDER BY churn_rank;


-- ==========================================
-- SECTION 6: INTERNET SERVICE ANALYSIS
-- ==========================================

-- 6.1 Customer count by internet service

SELECT
    internetservice,
    COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY internetservice
ORDER BY total_customers DESC;


-- 6.2 Internet service-wise churn analysis

SELECT
    internetservice,
    churn,
    COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY internetservice, churn
ORDER BY internetservice, churn;


-- 6.3 Churn rate by internet service

SELECT
    internetservice,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customer_churn_data
GROUP BY internetservice
ORDER BY churn_rate_percentage DESC;


-- 6.4 Monthly revenue by internet service

SELECT
    internetservice,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_data
GROUP BY internetservice
ORDER BY monthly_revenue DESC;

-- ==========================================
-- SECTION 7: TENURE ANALYSIS
-- ==========================================

-- 7.1 Average tenure by churn status

SELECT
    churn,
    ROUND(AVG(tenure), 2) AS average_tenure_months
FROM customer_churn_data
GROUP BY churn;


-- 7.2 Customer count by tenure groups

SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 months'
        WHEN tenure BETWEEN 49 AND 72 THEN '49-72 months'
    END AS tenure_group,
    COUNT(*) AS total_customers
FROM customer_churn_data
GROUP BY tenure_group
ORDER BY tenure_group;


-- 7.3 Churn rate by tenure group

SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 months'
        WHEN tenure BETWEEN 49 AND 72 THEN '49-72 months'
    END AS tenure_group,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
    AS churned_customers,

    ROUND(
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage

FROM customer_churn_data
GROUP BY tenure_group
ORDER BY
    CASE tenure_group
        WHEN '0-12 months' THEN 1
        WHEN '13-24 months' THEN 2
        WHEN '25-48 months' THEN 3
        WHEN '49-72 months' THEN 4
    END;


-- 7.4 Average tenure by contract type

SELECT
    contract,
    ROUND(AVG(tenure), 2) AS average_tenure_months
FROM customer_churn_data
GROUP BY contract
ORDER BY average_tenure_months DESC;

-- ==========================================
-- SECTION 8: MONTHLY CHARGES & REVENUE ANALYSIS
-- ==========================================

-- 8.1 Average monthly charges by churn status

SELECT
    churn,
    ROUND(AVG(monthlycharges), 2) AS average_monthly_charges
FROM customer_churn_data
GROUP BY churn;


-- 8.2 Total monthly revenue by churn status

SELECT
    churn,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_data
GROUP BY churn;


-- 8.3 Monthly revenue by payment method

SELECT
    paymentmethod,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_data
GROUP BY paymentmethod
ORDER BY monthly_revenue DESC;


-- 8.4 Monthly revenue by internet service

SELECT
    internetservice,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_data
GROUP BY internetservice
ORDER BY monthly_revenue DESC;


-- 8.5 Monthly revenue by contract type

SELECT
    contract,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_data
GROUP BY contract
ORDER BY monthly_revenue DESC;


-- 8.6 Overall monthly revenue

SELECT
    ROUND(SUM(monthlycharges), 2) AS total_monthly_revenue
FROM customer_churn_data;

-- ==========================================
-- SECTION 9: ADD-ON SERVICES ANALYSIS
-- ==========================================

-- 9.1 Online Security analysis

SELECT
    onlinesecurity,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_data
GROUP BY onlinesecurity
ORDER BY total_customers DESC;


-- 9.2 Tech Support analysis

SELECT
    techsupport,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_data
GROUP BY techsupport
ORDER BY total_customers DESC;


-- 9.3 Device Protection analysis

SELECT
    deviceprotection,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_data
GROUP BY deviceprotection
ORDER BY total_customers DESC;


-- 9.4 Paperless Billing analysis

SELECT
    paperlessbilling,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue
FROM customer_churn_data
GROUP BY paperlessbilling
ORDER BY total_customers DESC;


-- 9.5 Online Security and Tech Support combined churn analysis

SELECT
    onlinesecurity,
    techsupport,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customer_churn_data
GROUP BY onlinesecurity, techsupport
ORDER BY churn_rate_percentage DESC;

-- ==========================================
-- SECTION 10: ADVANCED SQL ANALYSIS
-- ==========================================

-- 10.1 CTE: Contract-wise churn rate

WITH contract_churn AS (
    SELECT
        contract,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers
    FROM customer_churn_data
    GROUP BY contract
)
SELECT
    contract,
    total_customers,
    churned_customers,
    ROUND(
        churned_customers * 100.0 / total_customers, 2
    ) AS churn_rate_percentage
FROM contract_churn
ORDER BY churn_rate_percentage DESC;


-- 10.2 Subquery: Customers paying above average monthly charges

SELECT
    COUNT(*) AS customers_above_average_monthly_charges
FROM customer_churn_data
WHERE monthlycharges > (
    SELECT AVG(monthlycharges)
    FROM customer_churn_data
);


-- 10.3 Convert totalcharges from VARCHAR to NUMERIC

SELECT
    ROUND(
        AVG(NULLIF(TRIM(totalcharges), '')::NUMERIC), 2
    ) AS average_total_charges
FROM customer_churn_data;


-- 10.4 Average total charges by churn status

SELECT
    churn,
    COUNT(*) AS total_customers,
    ROUND(
        AVG(NULLIF(TRIM(totalcharges), '')::NUMERIC), 2
    ) AS average_total_charges
FROM customer_churn_data
GROUP BY churn;


-- 10.5 Rank customers by monthly charges (Window Function)

SELECT
    contract,
    monthlycharges,
    tenure,
    churn,
    RANK() OVER (
        ORDER BY monthlycharges DESC
    ) AS monthly_charge_rank
FROM customer_churn_data
ORDER BY monthly_charge_rank
LIMIT 10;


-- 10.6 Rank payment methods by churn rate

WITH payment_churn AS (
    SELECT
        paymentmethod,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
        ROUND(
            SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0
            / COUNT(*), 2
        ) AS churn_rate_percentage
    FROM customer_churn_data
    GROUP BY paymentmethod
)
SELECT
    paymentmethod,
    total_customers,
    churned_customers,
    churn_rate_percentage,
    RANK() OVER (
        ORDER BY churn_rate_percentage DESC
    ) AS churn_rank
FROM payment_churn
ORDER BY churn_rank;

-- ==========================================
-- SECTION 11: FINAL PROJECT SUMMARY
-- ==========================================

-- 11.1 Overall Customer Churn KPIs

SELECT
    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    SUM(CASE
        WHEN churn = 'No' THEN 1
        ELSE 0
    END) AS retained_customers,

    ROUND(
        SUM(CASE
            WHEN churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS overall_churn_rate_percentage

FROM customer_churn_data;


-- 11.2 Final Monthly Revenue Summary

SELECT
    ROUND(SUM(monthlycharges), 2) AS total_monthly_revenue,

    ROUND(
        SUM(CASE
            WHEN churn = 'Yes' THEN monthlycharges
            ELSE 0
        END), 2
    ) AS churned_customers_monthly_revenue,

    ROUND(
        SUM(CASE
            WHEN churn = 'No' THEN monthlycharges
            ELSE 0
        END), 2
    ) AS retained_customers_monthly_revenue

FROM customer_churn_data;


-- ==========================================
-- END OF CUSTOMER CHURN ANALYSIS PROJECT
-- ==========================================