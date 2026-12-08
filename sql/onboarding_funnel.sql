WITH mature_applicants AS (
  SELECT applicant_id, source, vehicle_segment, submitted_on
  FROM applicants
  WHERE DATE(submitted_on, '+14 days') <= DATE(:as_of)
), completed AS (
  SELECT m.applicant_id, m.source, m.vehicle_segment,
         EXISTS (
           SELECT 1 FROM loads l
           WHERE l.applicant_id = m.applicant_id
             AND l.status = 'delivered'
             AND DATE(l.event_on) BETWEEN DATE(m.submitted_on) AND DATE(m.submitted_on, '+14 days')
         ) AS converted
  FROM mature_applicants m
)
SELECT source, vehicle_segment, COUNT(*) AS applicants,
       SUM(converted) AS completed_first_load,
       ROUND(100.0 * AVG(converted), 2) AS conversion_pct
FROM completed GROUP BY source, vehicle_segment ORDER BY source, vehicle_segment;
