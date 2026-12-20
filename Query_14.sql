-- 14. Assets that have telemetry records  [IN Subquery + ORDER BY]
SELECT asset_id,
       location_code,
       asset_type,
       condition_status
FROM infrastructure_assets
WHERE asset_id IN (
    SELECT asset_id
    FROM asset_telemetry
)
ORDER BY asset_id ASC;
