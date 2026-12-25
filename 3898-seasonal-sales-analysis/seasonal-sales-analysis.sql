SELECT
    DISTINCT ON (season)
    CASE
        WHEN EXTRACT(MONTH FROM sale_date) IN (12, 1, 2) THEN 'Winter'
        WHEN EXTRACT(MONTH FROM sale_date) IN (3, 4, 5) THEN 'Spring'
        WHEN EXTRACT(MONTH FROM sale_date) IN (6, 7, 8) THEN 'Summer'
        ELSE 'Fall'
    END AS season,
    category,
    sum(quantity) AS total_quantity,
    sum(quantity * price) AS total_revenue
FROM sales INNER JOIN products ON sales.product_id = products.product_id
GROUP BY season, category
ORDER BY 1, 3 DESC, 4 DESC