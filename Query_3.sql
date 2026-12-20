--Query 3. asset count per district (keeps districts with 0 assets)
SELECT
    d.district_name,
    d.population,
    COUNT(ia.asset_id) AS assets_count
FROM districts AS d
LEFT JOIN infrastructure_assets AS ia ON d.district_id = ia.district_id
GROUP BY d.district_id, d.district_name, d.population
ORDER BY assets_count ASC;

