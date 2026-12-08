WITH repetition AS (
  SELECT work_id,
         COUNT(*) OVER (PARTITION BY ticket_id, technician_id, work_code) AS row_count
  FROM work_lines
), flags AS (
  SELECT w.work_id, 'closed_ticket' AS issue
  FROM work_lines w JOIN tickets t ON t.ticket_id = w.ticket_id
  WHERE t.status = 'closed'
  UNION ALL
  SELECT work_id, 'duplicate_work' FROM repetition WHERE row_count > 1
  UNION ALL
  SELECT work_id, 'missing_record' FROM work_lines WHERE posted_hours IS NULL
  UNION ALL
  SELECT work_id, 'hours_mismatch' FROM work_lines
  WHERE posted_hours IS NOT NULL AND ABS(posted_hours - quantity * hours_per_unit) > 0.0001
)
SELECT work_id, issue FROM flags ORDER BY work_id, issue;
