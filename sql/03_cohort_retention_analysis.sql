WITH customer_cohorts AS (
    SELECT 
        "CustomerID",
        DATE_TRUNC('month', MIN("InvoiceDate"::date))::DATE AS cohort_month  -- ✅ fixed
    FROM transactions  -- ✅ fixed table name
    GROUP BY "CustomerID"
),
customer_monthly_activity AS (
    SELECT DISTINCT
        "CustomerID",
        DATE_TRUNC('month', "InvoiceDate"::date)::DATE AS activity_month  -- ✅ fixed
    FROM transactions  -- ✅ fixed table name
),
cohort_size AS (
    SELECT 
        cohort_month,
        COUNT(DISTINCT "CustomerID") AS cohort_customers
    FROM customer_cohorts
    GROUP BY cohort_month
),
retention_data AS (
    SELECT 
        c.cohort_month,
        a.activity_month,
        EXTRACT(YEAR FROM AGE(a.activity_month, c.cohort_month)) * 12 +
        EXTRACT(MONTH FROM AGE(a.activity_month, c.cohort_month)) AS months_since_cohort,
        COUNT(DISTINCT c."CustomerID") AS active_customers
    FROM customer_cohorts c
    JOIN customer_monthly_activity a ON c."CustomerID" = a."CustomerID"
    GROUP BY c.cohort_month, a.activity_month
)
SELECT 
    r.cohort_month,
    r.months_since_cohort,
    cs.cohort_customers AS cohort_size,
    r.active_customers,
    ROUND((r.active_customers::NUMERIC / cs.cohort_customers * 100), 2) AS retention_rate_pct
FROM retention_data r
JOIN cohort_size cs ON r.cohort_month = cs.cohort_month
WHERE r.months_since_cohort <= 12
ORDER BY r.cohort_month, r.months_since_cohort;