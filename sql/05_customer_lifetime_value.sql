WITH customer_transactions AS (
    SELECT 
        "CustomerID",
        MIN("InvoiceDate"::date) AS first_purchase_date,        -- ✅ fixed
        MAX("InvoiceDate"::date) AS last_purchase_date,         -- ✅ fixed
        COUNT(DISTINCT "InvoiceNo") AS total_transactions,
        COUNT(DISTINCT DATE_TRUNC('month', "InvoiceDate"::date)) AS active_months,  -- ✅ fixed
        SUM("Revenue") AS total_revenue,                        -- ✅ fixed
        AVG("Revenue") AS avg_transaction_value                 -- ✅ fixed
    FROM transactions                                           -- ✅ fixed
    GROUP BY "CustomerID"
),
customer_lifespan AS (
    SELECT 
        "CustomerID",
        first_purchase_date,
        last_purchase_date,
        total_transactions,
        active_months,
        total_revenue,
        avg_transaction_value,
        (last_purchase_date - first_purchase_date) AS lifespan_days,  -- ✅ already dates, no EXTRACT needed
        CASE 
            WHEN total_transactions > 1 
            THEN (last_purchase_date - first_purchase_date) / (total_transactions - 1)
            ELSE NULL
        END AS avg_days_between_orders,
        CASE 
            WHEN active_months > 0 
            THEN total_revenue / active_months
            ELSE total_revenue
        END AS avg_monthly_revenue
    FROM customer_transactions
),
customer_segments_data AS (
    SELECT 
        cl.*,
        COALESCE(ca."Segment", 'Unknown') AS rfm_segment
    FROM customer_lifespan cl
    LEFT JOIN customer_analysis ca ON cl."CustomerID" = ca."CustomerID"  -- ✅ fixed table + alias
),
clv_calculations AS (
    SELECT 
        "CustomerID",
        first_purchase_date,
        last_purchase_date,
        total_transactions,
        active_months,
        lifespan_days,
        ROUND(avg_transaction_value::NUMERIC, 2) AS avg_transaction_value,
        ROUND(avg_days_between_orders::NUMERIC, 1) AS avg_days_between_orders,
        ROUND(avg_monthly_revenue::NUMERIC, 2) AS avg_monthly_revenue,
        ROUND(total_revenue::NUMERIC, 2) AS actual_clv,
        rfm_segment,
        ROUND((avg_monthly_revenue * 12)::NUMERIC, 2) AS predicted_annual_value,
        CASE 
            WHEN total_revenue >= 10000 THEN 'VIP (>$10K)'
            WHEN total_revenue >= 5000 THEN 'High Value ($5K-$10K)'
            WHEN total_revenue >= 1000 THEN 'Medium Value ($1K-$5K)'
            ELSE 'Low Value (<$1K)'
        END AS clv_tier,
        CASE 
            WHEN (CURRENT_DATE - last_purchase_date) > 180 THEN 'Churned'  -- ✅ fixed
            WHEN (CURRENT_DATE - last_purchase_date) > 90 THEN 'At Risk'   -- ✅ fixed
            ELSE 'Active'
        END AS customer_status
    FROM customer_segments_data
)
SELECT 
    "CustomerID",
    first_purchase_date,
    last_purchase_date,
    lifespan_days,
    total_transactions,
    active_months,
    avg_transaction_value,
    avg_days_between_orders,
    avg_monthly_revenue,
    actual_clv,
    predicted_annual_value,
    clv_tier,
    rfm_segment,
    customer_status
FROM clv_calculations
WHERE actual_clv > 0
ORDER BY actual_clv DESC
LIMIT 100;