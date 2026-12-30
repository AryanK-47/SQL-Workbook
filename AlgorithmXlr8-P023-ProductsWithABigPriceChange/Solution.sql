SELECT
    product_id,
    name,
    round ((new_price - old_price) * 100.0 / old_price,2) AS change_pct
FROM Products
WHERE old_price != 0
AND (
    change_pct >= 20
    OR change_pct <= -20
)
ORDER BY change_pct DESC;