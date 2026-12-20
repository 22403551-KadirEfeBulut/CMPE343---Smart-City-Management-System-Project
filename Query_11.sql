-- 11. Threshold-exceeded telemetry summary by metric  [WHERE + GROUP BY + COUNT / AVG / MAX]
SELECT metric_name,
       unit,
       COUNT(*)                    AS violation_count,
       ROUND(AVG(metric_value), 2) AS avg_value,
       MAX(metric_value)           AS max_value
FROM asset_telemetry
WHERE is_threshold_exceeded = TRUE
GROUP BY metric_name, unit;
