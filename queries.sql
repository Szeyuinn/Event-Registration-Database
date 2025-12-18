-- Update completed activity count per person
-- Counts only participations with an end time
UPDATE person p
SET completed_count = (
    SELECT COUNT(*)
    FROM participation pa
    WHERE pa.person_id = p.person_id
      AND pa.end_time IS NOT NULL
);

COMMIT;

-- Sample reporting query
-- Lists participation details with duration
SELECT
    p.first_name || ' ' || p.last_name AS person_name,
    a.activity_name,
    pa.start_time,
    pa.end_time,
    pa.elapsed_time
FROM participation pa
JOIN person p
    ON pa.person_id = p.person_id
JOIN activity a
    ON pa.activity_id = a.activity_id
ORDER BY pa.start_time;
