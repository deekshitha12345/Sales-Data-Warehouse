SELECT 
    d.year,
    d.quarter,
    d.month,
    SUM(s.total_sale_amt) as total_rev
FROM 
    Sales s
JOIN 
    Date d ON s.date_key = d.date_key
GROUP BY 
    ROLLUP(d.year,d.quarter,d.month)
ORDER BY
    d.year,
    d.quarter,
    d.month;
