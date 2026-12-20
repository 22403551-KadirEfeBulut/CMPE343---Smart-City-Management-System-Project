INSERT INTO districts (district_name, area_sq_km, population) VALUES
('Lefkosa Kuzey', 28.50, 85000),
('Girne', 69.00, 78000),
('Gazimagusa', 45.20, 69000),
('Lapta', 51.40, 14200),
('Alsancak', 19.60, 16800);

INSERT INTO citizens (district_id, full_name, email, phone) VALUES
(1, 'Ahmet Yilmaz', 'ahmet.yilmaz@example.com', '+90-533-111-2233'),
(2, 'Merve Kaya', 'merve.kaya@example.com', '+90-542-444-5566'),
(3, 'Emre Demir', 'emre.demir@example.com', '+90-548-777-8899'),
(1, 'Deniz Ozkan', 'deniz.ozkan@example.com', '+90-533-222-3344'),
(2, 'Zeynep Arslan', 'zeynep.arslan@example.com', '+90-542-555-6677'),
(4, 'Can Yildirim', 'can.yildirim@example.com', '+90-548-888-9900');

INSERT INTO infrastructure_assets (district_id, asset_type, location_code, installed_date, condition_status) VALUES
(1, 'STREET_LIGHT', 'LOC-LEF-01', '2024-02-10', 'OPERATIONAL'),
(2, 'STREET_LIGHT', 'LOC-GIR-02', '2023-11-05', 'FAULTY'),
(1, 'TRAFFIC_SENSOR', 'LOC-LEF-03', '2024-05-18', 'OPERATIONAL'),
(3, 'TRAFFIC_SENSOR', 'LOC-GAZ-04', '2024-01-12', 'MAINTENANCE'),
(4, 'STREET_LIGHT', 'LOC-LAP-05', '2024-03-14', 'OPERATIONAL'),
(5, 'STREET_LIGHT', 'LOC-ALS-06', '2023-09-22', 'FAULTY'),
(2, 'TRAFFIC_SENSOR', 'LOC-GIR-07', '2024-06-01', 'OPERATIONAL'),
(5, 'TRAFFIC_SENSOR', 'LOC-ALS-08', '2024-04-19', 'MAINTENANCE');

INSERT INTO street_lights (asset_id, asset_type, wattage, bulb_type, auto_dimming) VALUES
(1, 'STREET_LIGHT', 110, 'LED', TRUE),
(2, 'STREET_LIGHT', 150, 'SODIUM_VAPOR', FALSE),
(5, 'STREET_LIGHT', 120, 'LED', TRUE),
(6, 'STREET_LIGHT', 160, 'HALOGEN', FALSE);

INSERT INTO traffic_sensors (asset_id, asset_type, road_name, lane_count, detection_range_m, has_accident_detection) VALUES
(3, 'TRAFFIC_SENSOR', 'Sehit Ismail Beybolat Cd', 4, 95.00, TRUE),
(4, 'TRAFFIC_SENSOR', 'Salamis Yolu', 6, 120.50, FALSE),
(7, 'TRAFFIC_SENSOR', 'Karaoglanoglu Cd', 4, 105.00, TRUE),
(8, 'TRAFFIC_SENSOR', 'Ataturk Cd Alsancak', 2, 75.50, FALSE);

INSERT INTO asset_telemetry (asset_id, metric_name, metric_value, unit, is_threshold_exceeded) VALUES
(1, 'voltage', 230.10, 'V', FALSE),
(2, 'voltage', 148.00, 'V', TRUE),
(3, 'vehicle_count', 64.00, 'veh/h', FALSE),
(4, 'temperature', 82.50, 'C', TRUE),
(5, 'voltage', 229.40, 'V', FALSE),
(6, 'voltage', 142.00, 'V', TRUE),
(7, 'vehicle_count', 92.00, 'veh/h', TRUE),
(8, 'temperature', 54.00, 'C', FALSE);

INSERT INTO field_teams (team_name, specialization, member_count, is_available) VALUES
('Lefkosa Lighting Crew', 'LIGHTING', 4, TRUE),
('Girne Traffic Unit', 'TRAFFIC_SYSTEMS', 3, TRUE),
('Gazimagusa Rapid Response', 'EMERGENCY_RESPONSE', 5, TRUE),
('North Coast Lighting Team', 'LIGHTING', 3, TRUE),
('General City Maintenance', 'GENERAL_MAINTENANCE', 4, FALSE);

INSERT INTO service_incidents (citizen_id, asset_id, report_source, category, priority, description, status) VALUES
(1, 2, 'CITIZEN', 'POWER_OUTAGE', 'HIGH', 'Street light is not turning on at night', 'OPEN'),
(NULL, 4, 'SENSOR', 'SENSOR_MALFUNCTION', 'MEDIUM', 'High internal temperature alert from sensor', 'IN_PROGRESS'),
(2, 3, 'CITIZEN', 'ACCIDENT', 'CRITICAL', 'Traffic slowdown reported near intersection', 'OPEN'),
(4, 6, 'CITIZEN', 'POWER_OUTAGE', 'HIGH', 'Street light flickering along coastal road', 'OPEN'),
(NULL, 7, 'SENSOR', 'NETWORK_DROP', 'MEDIUM', 'Temporary packet loss from traffic sensor', 'RESOLVED'),
(5, 8, 'CITIZEN', 'PHYSICAL_DAMAGE', 'LOW', 'Minor bracket wear on sensor mount', 'CLOSED');

INSERT INTO work_orders (incident_id, team_id, assigned_at, completed_at, labor_cost, work_notes) VALUES
(1, 1, '2026-12-10 08:30:00', NULL, 95.00, 'Lighting crew assigned to inspect faulty lamp'),
(2, 2, '2026-12-10 10:00:00', '2026-12-10 12:45:00', 160.00, 'Replaced cooling module and verified sensor'),
(3, 3, '2026-12-11 14:15:00', NULL, 240.00, 'Emergency response dispatched to road segment'),
(4, 4, '2026-12-11 09:15:00', NULL, 110.00, 'Scheduled inspection of street light LOC-ALS-06'),
(5, 2, '2026-12-11 11:00:00', '2026-12-11 13:30:00', 145.00, 'Reset network gateway and verified telemetry'),
(6, 5, '2026-12-12 07:45:00', '2026-12-12 09:20:00', 80.00, 'Tightened mounting bracket and closed ticket');

INSERT INTO work_order_materials (work_order_id, material_name, quantity, unit_cost) VALUES
(1, 'Sodium Vapor Lamp 150W', 1, 35.00),
(2, 'Thermal Sensor Module', 1, 75.00),
(3, 'Warning Cones Set', 6, 18.00),
(4, 'Halogen Bulb 160W', 2, 22.00),
(5, 'Ethernet Patch Cable', 3, 12.50),
(6, 'Stainless Mounting Bolt Kit', 4, 9.50);