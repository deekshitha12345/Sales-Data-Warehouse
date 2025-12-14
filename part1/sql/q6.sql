SELECT c.first_name,c.last_name,SUM(s.total_sale_amt) AS total_rev
FROM Sales s
JOIN Customer c ON s.customer_key = c.customer_key
GROUP BY c.customer_key, c.first_name, c.last_name
ORDER BY total_rev DESC
LIMIT 5;