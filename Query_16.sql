-- 16. Pairs of traffic sensors on roads with the same lane count  [SELF JOIN]
SELECT ts1.road_name AS road_1,
       ts2.road_name AS road_2,
       ts1.lane_count
FROM traffic_sensors AS ts1
INNER JOIN traffic_sensors AS ts2
        ON ts1.lane_count = ts2.lane_count
       AND ts1.asset_id < ts2.asset_id;
