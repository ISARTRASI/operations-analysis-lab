SELECT load_id, pickup_date, quoted_rate_usd
FROM loads
WHERE pickup_date BETWEEN '2030-07-01' AND '2030-07-07'
  AND quoted_rate_usd IS NOT NULL
  AND quoted_rate_usd >= 1200
ORDER BY pickup_date, load_id;
