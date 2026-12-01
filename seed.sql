INSERT INTO grid_zones (zone_name, region) VALUES
('SE4', 'Malmö'),
('SE3', 'Stockholm');

INSERT INTO cities (city_name, zone_id) VALUES
('Malmö', 1),
('Stockholm', 2);

INSERT INTO appliances (appliance_name, avg_wattage, category) VALUES
('Elbilsladdare', 11000, 'Transport'),
('Bergvärmepump', 2500, 'Uppvärmning');

INSERT INTO energy_logs (log_date, energy_kwh, city_id, appliance_id) VALUES
('2026-11-30 08:00:00', 8.50, 1, 1),
('2026-11-30 09:00:00', 4.20, 2, 2);

INSERT INTO users (username, email) VALUES
('test_user', 'user@example.com');

INSERT INTO user_appliances (user_id, appliance_id) VALUES
(1, 1),
(1, 2);
