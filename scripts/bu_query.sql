Top 5 drugs by revenue in 2025:
SELECT d.drug_name, SUM(f.sales_amount) AS total_sales
FROM core.fact_prescription_sales f
JOIN core.dim_drug d ON f.drug_id = d.drug_id
JOIN core.dim_date dt ON f.date_id = dt.date_id
WHERE dt.year = 2025
GROUP BY d.drug_name
ORDER BY total_sales DESC
LIMIT 5;
