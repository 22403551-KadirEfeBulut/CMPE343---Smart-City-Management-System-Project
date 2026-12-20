-- Query  2. asset age in days and review flag for assets older than 3 years
SELECT
    asset_id,
    location_code,
    installed_date,
    CURRENT_DATE - installed_date AS age_days,
    CASE
        WHEN CURRENT_DATE - installed_date >= 1095 THEN 'REVIEW_DUE'
        ELSE 'RECENT'
    END AS lifecycle_status
FROM infrastructure_assets
ORDER BY age_days DESC;

