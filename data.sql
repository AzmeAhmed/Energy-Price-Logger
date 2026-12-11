USE energy_db;

INSERT INTO grid_zones (zone_name, region) VALUES
('SE1', 'Northern Sweden'),
('SE3', 'Central Sweden'),
('SE4', 'Southern Sweden');

INSERT INTO cities (city_name, zone_id) VALUES
('Luleå', 1),
('Stockholm', 2),
('Göteborg', 2),
('Malmö', 3);

INSERT INTO appliances (appliance_name, avg_wattage, category) VALUES
('EV Charger', 11000, 'Transport'),
('Geothermal Heat Pump', 2500, 'Heating'),
('Electric Sauna', 6000, 'Wellness'),
('3D Printer', 300, 'Hobby & Tech'),
('Gaming Computer', 750, 'Electronics'),
('Heated Hot Tub', 3500, 'Outdoor');

INSERT INTO energy_logs (log_date, energy_kwh, city_id, appliance_id) VALUES
('2026-11-30 08:00:00', 8.50, 1, 1),
('2026-11-30 09:00:00', 4.20, 2, 2),
('2026-11-28 07:30:00', 18.50, 1, 1),
('2026-11-28 09:00:00', 12.40, 1, 2),
('2026-11-28 18:15:00', 9.00, 1, 3),
('2026-11-28 20:00:00', 1.85, 2, 5),
('2026-11-28 22:30:00', 22.10, 4, 1),
('2026-11-29 06:45:00', 8.20, 2, 2),
('2026-11-29 10:15:00', 1.20, 3, 4),
('2026-11-29 14:00:00', 14.50, 3, 6),
('2026-11-29 17:30:00', 19.80, 2, 1),
('2026-11-29 19:45:00', 7.50, 1, 3),
('2026-11-29 21:00:00', 2.40, 4, 5),
('2026-11-30 08:00:00', 15.20, 4, 1),
('2026-11-30 09:30:00', 11.10, 1, 2),
('2026-11-30 13:20:00', 0.95, 2, 4),
('2026-11-30 16:45:00', 12.80, 3, 6),
('2026-11-30 20:15:00', 3.10, 3, 5),
('2026-12-01 07:00:00', 24.00, 1, 1),
('2026-12-01 11:30:00', 6.40, 4, 2),
('2026-12-01 18:00:00', 10.50, 2, 6),
('2026-12-01 22:00:00', 1.60, 1, 4);

INSERT INTO users (username, email) VALUES
('test_user', 'user@example.com'),
('Nasser Ali', 'nasser@energy.se'),
('Kristoffer Holm', 'kristoffer@energy.se'),
('Chloe Dubois', 'chloe@energy.se'),
('Layla Mansour', 'layla@energy.se');

INSERT INTO user_appliances (user_id, appliance_id) VALUES
(1, 1),
(1, 2),
(2, 5),
(3, 1),
(4, 6),
(4, 3),
(5, 4),
(5, 3),
(5, 2);