SELECT p.category_name,st.store_name,d.year,SUM(s.total_sale_amt) AS total_rev,
FROM Sales s
JOIN Product p ON s.product_key = p.product_key
JOIN Date d ON s.date_key = d.date_key
JOIN Store st ON s.store_key = st.store_key
GROUP BY CUBE(p.category_name,st.store_name,d.year)
ORDER BY p.category_name,st.store_name,d.year;