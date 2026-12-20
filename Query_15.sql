-- 15. Earliest and latest installation date per asset type  [DATE function + MIN / MAX + GROUP BY]
SELECT asset_type,
       MIN(DATE(installed_date)) AS first_install_date,
       MAX(DATE(installed_date)) AS last_install_date
FROM infrastructure_assets
GROUP BY asset_type;
