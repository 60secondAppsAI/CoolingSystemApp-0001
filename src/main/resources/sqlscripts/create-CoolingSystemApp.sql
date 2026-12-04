CREATE DATABASE IF NOT EXISTS CoolingSystemApp;

CREATE TABLE CoolingSystemApp.cooling_systems (
    `cooling_system_id` INT AUTO_INCREMENT,
    `name` VARCHAR(255),
    `system_type` VARCHAR(255),
    `capacity_kw` DOUBLE,
    `status` VARCHAR(255),
PRIMARY KEY (cooling_system_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE CoolingSystemApp.cooling_units (
    `cooling_unit_id` INT AUTO_INCREMENT,
    `cooling_system_id` INT,
    `name` VARCHAR(255),
    `unit_type` VARCHAR(255),
    `status` VARCHAR(255),
PRIMARY KEY (cooling_unit_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE CoolingSystemApp.cooling_zones (
    `cooling_zone_id` INT AUTO_INCREMENT,
    `cooling_system_id` INT,
    `name` VARCHAR(255),
    `target_temperature` DOUBLE,
    `target_humidity` DOUBLE,
PRIMARY KEY (cooling_zone_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE CoolingSystemApp.cooling_readings (
    `cooling_reading_id` INT AUTO_INCREMENT,
    `cooling_unit_id` INT,
    `supply_temperature` DOUBLE,
    `return_temperature` DOUBLE,
    `recorded_at` DATETIME,
PRIMARY KEY (cooling_reading_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

USE drcvelocity;
