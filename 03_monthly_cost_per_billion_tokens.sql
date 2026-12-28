SELECT model,
       output_price,
       output_price * 1000 AS monthly_cost
FROM prices
ORDER BY monthly_cost DESC;
