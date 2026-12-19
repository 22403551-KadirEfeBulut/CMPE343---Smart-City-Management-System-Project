-- CMPE343 Smart City DB - Queries (Part 1)

-- 1. assets with uppercase code, lowercase status and district prefix
SELECT
    asset_id,
    UPPER(location_code) AS location_upper,
    LOWER(condition_status) AS status_lower,
    LENGTH(location_code) AS code_length,
    SUBSTR(location_code, 5, 3) AS district_code,
    installed_date
FROM infrastructure_assets
ORDER BY asset_id ASC;

-- 2. asset age in days and review flag for assets older than 3 years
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

-- 3. asset count per district (keeps districts with 0 assets)
SELECT
    d.district_name,
    d.population,
    COUNT(ia.asset_id) AS assets_count
FROM districts AS d
LEFT JOIN infrastructure_assets AS ia ON d.district_id = ia.district_id
GROUP BY d.district_id, d.district_name, d.population
ORDER BY assets_count ASC;

-- 4. teams with at least 2 work orders and their total labor cost
SELECT
    ft.team_name,
    ft.specialization,
    COUNT(wo.work_order_id) AS order_count,
    COALESCE(SUM(wo.labor_cost), 0) AS total_labor_cost
FROM field_teams AS ft
INNER JOIN work_orders AS wo ON ft.team_id = wo.team_id
GROUP BY ft.team_id, ft.team_name, ft.specialization
HAVING COUNT(wo.work_order_id) >= 2
ORDER BY total_labor_cost DESC;

-- 5. citizens who haven't reported any incident
SELECT
    c.citizen_id,
    c.full_name,
    c.email
FROM citizens AS c
LEFT JOIN service_incidents AS si ON c.citizen_id = si.citizen_id
WHERE si.incident_id IS NULL
ORDER BY c.full_name ASC;

-- 6. work orders with labor cost above average
SELECT
    work_order_id,
    incident_id,
    team_id,
    labor_cost
FROM work_orders
WHERE labor_cost > (SELECT AVG(labor_cost) FROM work_orders)
ORDER BY labor_cost DESC;

-- 7. incident categories with avg labor cost above overall average
SELECT
    si.category,
    COUNT(wo.work_order_id) AS orders,
    ROUND(AVG(wo.labor_cost), 2) AS avg_labor_cost
FROM service_incidents AS si
INNER JOIN work_orders AS wo ON si.incident_id = wo.incident_id
GROUP BY si.category
HAVING AVG(wo.labor_cost) > (SELECT AVG(labor_cost) FROM work_orders)
ORDER BY avg_labor_cost DESC;

-- 8. assets that are faulty/in maintenance or exceeded telemetry limit
SELECT asset_id
FROM infrastructure_assets
WHERE condition_status IN ('FAULTY', 'MAINTENANCE')
UNION
SELECT asset_id
FROM asset_telemetry
WHERE is_threshold_exceeded = TRUE
ORDER BY asset_id;
