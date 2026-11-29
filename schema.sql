DROP DATABASE IF EXISTS energy_db;
CREATE DATABASE energy_db;
USE energy_db;

CREATE TABLE grid_zones (
    zone_id INT AUTO_INCREMENT PRIMARY KEY,
    zone_name VARCHAR(10) NOT NULL UNIQUE,
    region VARCHAR(50) NOT NULL
);

CREATE TABLE cities (
    city_id INT AUTO_INCREMENT PRIMARY KEY,
    city_name VARCHAR(50) NOT NULL,
    zone_id INT NOT NULL,
    FOREIGN KEY (zone_id) REFERENCES grid_zones(zone_id) ON DELETE RESTRICT
);

CREATE TABLE appliances (
    appliance_id INT AUTO_INCREMENT PRIMARY KEY,
    appliance_name VARCHAR(100) NOT NULL,
    avg_wattage INT NOT NULL,
    category VARCHAR(100)
);

CREATE TABLE energy_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    log_date DATETIME NOT NULL,
    energy_kwh DECIMAL(10, 2) NOT NULL,
    city_id INT NOT NULL,
    appliance_id INT NOT NULL,
    FOREIGN KEY (city_id) REFERENCES cities(city_id) ON DELETE RESTRICT,
    FOREIGN KEY (appliance_id) REFERENCES appliances(appliance_id) ON DELETE RESTRICT
);

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE user_appliances (
    user_id INT NOT NULL,
    appliance_id INT NOT NULL,
    PRIMARY KEY (user_id, appliance_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (appliance_id) REFERENCES appliances(appliance_id) ON DELETE CASCADE
);
