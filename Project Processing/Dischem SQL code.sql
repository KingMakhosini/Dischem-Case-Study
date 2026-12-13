SELECT
        c.customer_key, c.email_hash,c.tier,c.province,
        d.date_key,d.year,d.month,d.month_name,d.quarter,
        CASE 
            WHEN d.date_key BETWEEN '2025-01-01' AND '2025-06-30' THEN 'JAN2025-JUN2025'
            WHEN d.date_key BETWEEN '2025-07-01' AND '2025-12-31' THEN 'JUL2025-DEC2025'
            ELSE 'JAN2026-JUN2026'
        END AS half_year_ca,
        d.day_of_week,d.is_weekend,d.fiscal_year,
        d.fiscal_quarter,d.fiscal_period,d.fiscal_week,d.fiscal_period_label,
        CASE
            WHEN d.fiscal_period_label LIKE 'FY2025%' THEN 'FY2025'
            WHEN d.fiscal_period_label LIKE 'FY2026%' THEN 'FY2026'
            WHEN d.fiscal_period_label LIKE 'FY2027%' THEN 'FY2027'
            ELSE 'None'
         END AS fiscal_period_ca ,
         p.product_key,p.product_name,p.category,p.subcategory,p.is_script,p.list_price,
         sk.store_key, sk.store_name,sk.province,
         ca.campaign_id,ca.campaign_name,ca.audience_group,ca.sent_date,ca.customer_key,
         s.sales_line_key,s.transaction_id,s.quantity,s.gross_amount,s.discount_amount,s.discount_funder,
         s.dispensing_fee,s.net_amount,
         mk.month,mk.category,mk.sales_value,
         r.product_key,r.cost_price,r.as_of,
        ROUND(SUM(s.net_amount),2) AS total_revenue,
        COUNT(distinct c.email_hash) AS number_members, --true number of members with no duplicy because of the email address
        ROUND((sum(s.net_amount) /count(distinct c.email_hash) ),2) AS average_spending,
        ROUND(SUM(s.gross_amount)/SUM(s.quantity),2) AS unit_price,
        ROUND(SUM(s.gross_amount),2) AS gross_price,
        ROUND(SUM(s.quantity),2) AS total_qty,
        ROUND(SUM(mk.sales_value),2) AS total_mkt_sales_value,
        rf.report_id,rf.as_of,rf.measure,rf.dimension,rf.value,
        rs.report_name,rs.tool,rs.owner_team,rs.refresh
FROM brightlearn.dischem.fact_sales_line AS s
RIGHT JOIN brightlearn.dischem.dim_date AS d
ON s.date_key = d.date_key
RIGHT JOIN brightlearn.dischem.dim_product AS p
ON p.product_key = s.product_key
RIGHT JOIN brightlearn.dischem.dim_customer AS c
ON c.customer_key = s.customer_key
RIGHT JOIN brightlearn.dischem.dim_store AS sk
ON sk.store_key = s.store_key
INNER JOIN brightlearn.dischem.fact_campaign_audience AS ca
ON ca.customer_key = s.customer_key
RIGHT JOIN brightlearn.dischem.product_cost_greg AS r
ON r.product_key = s.product_key
RIGHT JOIN brightlearn.dischem.mkt_category_month AS mk
ON mk.month = s.date_key
CROSS JOIN brightlearn.dischem.legacy_report_figures AS rf
INNER JOIN brightlearn.dischem.legacy_reports AS rs
ON rs.report_id = rf.report_id
GROUP BY ALL;