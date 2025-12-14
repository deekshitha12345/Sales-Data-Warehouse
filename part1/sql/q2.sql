SELECT year,month,total_rev
FROM (
    SELECT d.year,d.month,SUM(s.total_sale_amt) as total_rev, 
        RANK() OVER (PARTITION BY d.year ORDER BY SUM(s.total_sale_amt) DESC) AS rn
    FROM Sales s 
    JOIN DATE  d ON  s.date_key = d.date_key
    GROUP BY d.year,d.month
) ranked
WHERE rn = 1
ORDER BY year;