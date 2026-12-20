--Query 5. citizens who haven't reported any incident
SELECT
    c.citizen_id,
    c.full_name,
    c.email
FROM citizens AS c
LEFT JOIN service_incidents AS si ON c.citizen_id = si.citizen_id
WHERE si.incident_id IS NULL
ORDER BY c.full_name ASC;

