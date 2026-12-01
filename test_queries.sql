USE energy_db;

SELECT 
    e.log_date,
    c.city_name,
    g.zone_name,
    a.appliance_name,
    e.energy_kwh
FROM energy_logs e
JOIN cities c ON e.city_id = c.city_id
JOIN grid_zones g ON c.zone_id = g.zone_id
JOIN appliances a ON e.appliance_id = a.appliance_id;

INSERT INTO appliances (appliance_name, avg_wattage, category ) 
VALUES ('gaming computer', 1000, 'electronics');

UPDATE appliances
SET avg_wattage = 950
WHERE appliance_name = 'gaming computer';

DELETE FROM appliances 
WHERE appliance_name ='gaming computer';