SELECT lab,
       MAX(output_price) AS highest_price,
       MIN(output_price) AS lowest_price,
       MAX(output_price) / MIN(output_price) AS price_ratio
FROM prices
GROUP BY lab;
