-- CMPE343 Smart City DB - Queries (Part 1)

--Query  1. assets with uppercase code, lowercase status and district prefix
SELECT
    asset_id,
    UPPER(location_code) AS location_upper,
    LOWER(condition_status) AS status_lower,
    LENGTH(location_code) AS code_length,
    SUBSTR(location_code, 5, 3) AS district_code,
    installed_date
FROM infrastructure_assets
ORDER BY asset_id ASC;



