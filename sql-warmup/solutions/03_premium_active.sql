SELECT load_id, equipment, mileage, quoted_rate_usd
FROM loads
WHERE status IN ('open', 'booked')
  AND mileage >= 500
  AND quoted_rate_usd IS NOT NULL
ORDER BY quoted_rate_usd DESC, mileage ASC, load_id ASC
LIMIT 3;
