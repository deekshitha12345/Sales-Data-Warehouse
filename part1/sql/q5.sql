SELECT p.brand_name,p.category_name,d.year,SUM(s.total_sale_amt) as total_rev
FROM Sales s
JOIN Product p ON s.product_key = p.product_key
JOIN Date d ON s.date_key = d.date_key
GROUP BY CUBE(p.brand_name,p.category_name,d.year)
ORDER BY p.brand_name,p.category_name,d.year;