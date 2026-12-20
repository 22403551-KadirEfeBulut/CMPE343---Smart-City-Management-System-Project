--Query 8. assets that are faulty/in maintenance or exceeded telemetry limit
SELECT asset_id
FROM infrastructure_assets
WHERE condition_status IN ('FAULTY', 'MAINTENANCE')
UNION
SELECT asset_id
FROM asset_telemetry
WHERE is_threshold_exceeded = TRUE
ORDER BY asset_id;
