-- 1. Wattage statistics by bulb type  [GROUP BY + COUNT / MIN / MAX / AVG / ROUND]
SELECT bulb_type,
       COUNT(*)               AS light_count,
       MIN(wattage)           AS min_wattage,
       MAX(wattage)           AS max_wattage,
       ROUND(AVG(wattage), 2) AS avg_wattage
FROM street_lights
GROUP BY bulb_type
ORDER BY avg_wattage DESC;
