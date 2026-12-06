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
WHERE appliance_name = 'gaming computer';

SELECT log_id, log_date, city_id, energy_kwh
FROM energy_logs
WHERE energy_kwh >= 10
  AND log_date LIKE '2026-11%'
ORDER BY energy_kwh DESC
LIMIT 5 OFFSET 0;

SELECT 
    c.city_name,
    COUNT(e.log_id) AS total_logs,
    SUM(e.energy_kwh) AS total_kwh,
    AVG(e.energy_kwh) AS avg_kwh
    
FROM energy_logs e
JOIN cities c ON e.city_id = c.city_id
GROUP BY c.city_id, c.city_name
HAVING SUM(e.energy_kwh) > 30
ORDER BY total_kwh DESC;

 