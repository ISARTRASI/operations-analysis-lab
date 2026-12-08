SELECT load_id, origin, destination, pickup_date
FROM loads
WHERE equipment = 'cargo_van' AND status = 'open'
ORDER BY pickup_date, load_id;
