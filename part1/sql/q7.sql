SELECT first_name,last_name,store_name, total_rev
FROM(
    SELECT sta.first_name,sta.last_name,sto.store_name,SUM(s.total_sale_amt) AS total_rev,
    RANK() OVER(PARTITION BY sto.store_name ORDER BY SUM(s.total_sale_amt) DESC) as rn
    FROM Sales s
    JOIN Staff sta ON s.staff_key = sta.staff_key
    JOIN Store sto ON s.store_key = sto.store_key
    GROUP BY sta.staff_key,sta.first_name,sta.last_name,sto.store_name
) ranked
WHERE rn = 1
ORDER BY total_rev DESC;