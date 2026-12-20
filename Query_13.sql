-- 13. Traffic sensors on main avenues within target range  [BETWEEN + LIKE + ORDER BY]
SELECT road_name,
       lane_count,
       detection_range_m
FROM traffic_sensors
WHERE detection_range_m BETWEEN 80 AND 125
  AND road_name LIKE '%Cd%'
ORDER BY detection_range_m DESC;
