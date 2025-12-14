SELECT p.category_name, SUM(s.total_sale_amt) AS  total_rev
FROM Sales s
JOIN Product p ON s.product_key = p.product_key
GROUP BY p.category_name
ORDER BY total_rev DESC;