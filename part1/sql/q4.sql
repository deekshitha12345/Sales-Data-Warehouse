SELECT category_name,product_name, total_rev
FROM(
    SELECT p.category_name,p.product_name,SUM(s.total_sale_amt) AS total_rev,
    RANK() OVER(PARTITION BY p.category_name ORDER BY SUM(s.total_sale_amt) DESC) as rn
    FROM Sales s
    JOIN Product p ON s.product_key = p.product_key
    GROUP BY category_name,product_name 
) ranked
WHERE rn = 1
ORDER BY total_rev DESC;
