CREATE DATABASE smart_city_transport;
USE smart_city_transport;

show tables;
DESC vehicles;
DESC drivers;

CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY,
    registration_number VARCHAR(30) UNIQUE NOT NULL,
    vehicle_type VARCHAR(50),
    capacity INT NOT NULL,
    manufacture_year INT,
    driver_id INT,
    CONSTRAINT fk_vehicle_driver
        FOREIGN KEY (driver_id)
        REFERENCES drivers(driver_id)
);

CREATE TABLE drivers (
			driver_id INT PRIMARY KEY, driver_name VARCHAR(100) NOT NULL, license_number VARCHAR(50) UNIQUE NOT NULL, hire_date DATE NOT NULL, phone_number VARCHAR(20), 
            status VARCHAR(20) CHECK (status IN ('ACTIVE','INACTIVE')));
CREATE TABLE vehicles (vehicle_id INT PRIMARY KEY, registration_number VARCHAR(30) UNIQUE NOT NULL, vehicle_type VARCHAR(50), capacity INT NOT NULL, manufacture_year INT, driver_id INT, FOREIGN KEY (driver_id) REFERENCES drivers(driver_id));
CREATE TABLE routes (route_id INT PRIMARY KEY, route_name VARCHAR(100) NOT NULL, source_station VARCHAR(100), destination_station VARCHAR(100), distance_km DECIMAL(8,2));
CREATE TABLE trips (
		trip_id BIGINT PRIMARY KEY, 
        vehicle_id INT NOT NULL,
        route_id INT NOT NULL,
        driver_id INT NOT NULL,
        trip_start DATETIME,
        trip_end DATETIME,
        passengers_count INT,
        revenue_amount DECIMAL(12,2),
        FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id),FOREIGN KEY (route_id) REFERENCES routes(route_id),
        FOREIGN KEY (driver_id) REFERENCES drivers(driver_id));
        
CREATE TABLE payments (payment_id BIGINT PRIMARY KEY, trip_id BIGINT NOT NULL, payment_method VARCHAR(50), amount DECIMAL(10,2), payment_datetime DATETIME, FOREIGN KEY (trip_id) REFERENCES trips(trip_id));
CREATE TABLE traffic_incidents (
		incident_id BIGINT PRIMARY KEY,
        route_id INT,
        incident_type VARCHAR(100),
        severity_level VARCHAR(20),
        incident_time DATETIME,
        delay_minutes INT,
        FOREIGN KEY (route_id) REFERENCES routes(route_id));
        
SELECT VERSION();
CREATE TABLE passenger_feedback (
    feedback_id BIGINT PRIMARY KEY,
    trip_id BIGINT,
    rating INT,
    comments VARCHAR(500),
    feedback_date DATE,
    CONSTRAINT chk_rating
        CHECK (rating >= 1 AND rating <= 5),
    CONSTRAINT fk_feedback_trip
        FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id)
);

INSERT INTO drivers VALUES(1,'John Smith','L1001','2020-01-01','9001111111','ACTIVE'),(2,'David Roy','L1002','2020-02-01','9001111112','ACTIVE'),(3,'Alex Kumar','L1003','2021-01-15','9001111113','ACTIVE'),(4,'Brian Lee','L1004','2021-03-20','9001111114','ACTIVE'),(5,'Rahul Mehta','L1005','2022-01-01','9001111115','ACTIVE'),(6,'Vikram Shah','L1006','2022-05-01','9001111116','ACTIVE'),(7,'Karan Patel','L1007','2022-07-01','9001111117','ACTIVE'),(8,'Amit Singh','L1008','2023-01-01','9001111118','ACTIVE'),(9,'Arjun Jain','L1009','2023-03-01','9001111119','ACTIVE'),(10,'Manoj Das','L1010','2024-01-01','9001111120','ACTIVE');
INSERT INTO vehicles VALUES(101,'BUS1001','BUS',50,2018,1),(102,'BUS1002','BUS',45,2018,2),(103,'BUS1003','BUS',40,2019,3),(104,'BUS1004','BUS',55,2020,4),(105,'BUS1005','BUS',60,2020,5),(106,'BUS1006','BUS',50,2021,6),(107,'BUS1007','BUS',52,2021,7),(108,'BUS1008','BUS',48,2022,8),(109,'BUS1009','BUS',55,2022,9),(110,'BUS1010','BUS',60,2023,10);
INSERT INTO routes VALUES(1,'R1','Central','Airport',25),(2,'R2','Airport','Downtown',30),(3,'R3','Downtown','University',15),(4,'R4','University','Tech Park',20),(5,'R5','Central','Mall',12),(6,'R6','Mall','Airport',22),(7,'R7','Airport','Central',25),(8,'R8','Harbor','Downtown',18),(9,'R9','Stadium','Airport',27),(10,'R10','Metro Hub','Central',16);
INSERT INTO trips VALUES(10001,101,1,1,'2025-01-01 08:00:00','2025-01-01 09:00:00',40,1500),(10002,102,2,2,'2025-01-01 09:00:00','2025-01-01 10:00:00',35,1400),(10003,103,3,3,'2025-01-01 10:00:00','2025-01-01 11:00:00',42,1700),(10004,104,4,4,'2025-01-01 11:00:00','2025-01-01 12:00:00',25,900),(10005,105,5,5,'2025-01-01 12:00:00','2025-01-01 13:00:00',32,1250),(10006,106,6,6,'2025-01-01 13:00:00','2025-01-01 14:00:00',46,1780),(10007,107,7,7,'2025-01-01 14:00:00','2025-01-01 15:00:00',30,1150),(10008,108,8,8,'2025-01-01 15:00:00','2025-01-01 16:00:00',48,1900),(10009,109,9,9,'2025-01-01 16:00:00','2025-01-01 17:00:00',39,1500),(10010,110,10,10,'2025-01-01 17:00:00','2025-01-01 18:00:00',50,2000);
INSERT INTO payments VALUES(1,10001,'CARD',1500,'2025-01-01 09:05:00'),(2,10002,'CARD',1400,'2025-01-01 10:05:00'),(3,10003,'UPI',1700,'2025-01-01 11:05:00'),(4,10004,'CASH',900,'2025-01-01 12:05:00'),(5,10005,'UPI',1250,'2025-01-01 13:05:00'),(6,10006,'CARD',1780,'2025-01-01 14:05:00'),(7,10007,'UPI',1150,'2025-01-01 15:05:00'),(8,10008,'CARD',1900,'2025-01-01 16:05:00'),(9,10009,'UPI',1500,'2025-01-01 17:05:00'),(10,10010,'CARD',2000,'2025-01-01 18:05:00');
INSERT INTO traffic_incidents VALUES(1,1,'ACCIDENT','HIGH','2025-01-01 08:30:00',20),(2,2,'CONGESTION','MEDIUM','2025-01-01 09:30:00',15),(3,3,'ROAD_WORK','LOW','2025-01-01 10:30:00',5),(4,4,'ACCIDENT','HIGH','2025-01-01 11:30:00',30),(5,5,'EVENT','LOW','2025-01-01 12:30:00',3),(6,6,'CONGESTION','MEDIUM','2025-01-01 13:30:00',12),(7,7,'ROAD_WORK','LOW','2025-01-01 14:30:00',4),(8,8,'ACCIDENT','HIGH','2025-01-01 15:30:00',25),(9,9,'CONGESTION','MEDIUM','2025-01-01 16:30:00',14),(10,10,'WEATHER','HIGH','2025-01-01 17:30:00',35);
INSERT INTO passenger_feedback VALUES(1,10001,5,'Excellent service','2025-01-01'),(2,10002,4,'Good trip','2025-01-01'),(3,10003,5,'Very comfortable','2025-01-01'),(4,10004,2,'Delayed trip','2025-01-01'),(5,10005,4,'Clean vehicle','2025-01-01'),(6,10006,5,'Great experience','2025-01-01'),(7,10007,3,'Average','2025-01-01'),(8,10008,5,'Excellent','2025-01-01'),(9,10009,4,'Satisfied','2025-01-01'),(10,10010,5,'Best ride','2025-01-01');

SHOW TABLES;

SELECT COUNT(*) FROM drivers;
SELECT COUNT(*) FROM vehicles;
SELECT COUNT(*) FROM routes;
SELECT COUNT(*) FROM trips;
SELECT COUNT(*) FROM payments;
SELECT COUNT(*) FROM traffic_incidents;
SELECT COUNT(*) FROM passenger_feedback;

CREATE INDEX idx_trip_start
ON trips(trip_start);

CREATE INDEX idx_route_tripstart
ON trips(route_id, trip_start);

ALTER TABLE trips
ADD trip_status VARCHAR(20);

ALTER TABLE drivers
MODIFY COLUMN driver_name VARCHAR(150) NOT NULL;
INSERT INTO drivers
VALUES (
    11,
    'Rohan Gupta',
    'L1011',
    '2024-05-01',
    '9001111121',
    'ACTIVE'
);

INSERT INTO vehicles
VALUES (
    111,
    'BUS1011',
    'BUS',
    55,
    2024,
    11
);

INSERT INTO trips
VALUES
(
10011,
111,
1,
11,
'2025-02-01 08:00:00',
'2025-02-01 09:00:00',
45,
1800,
'COMPLETED'
);


---

## Step 5: Solve Join Queries

### Trip + Vehicle + Driver + Route

SELECT
    t.trip_id,
    d.driver_name,
    v.registration_number,
    r.route_name,
    t.revenue_amount
FROM trips t
JOIN drivers d
ON t.driver_id=d.driver_id
JOIN vehicles v
ON t.vehicle_id=v.vehicle_id
JOIN routes r
ON t.route_id=r.route_id;

-- trips with payment
SELECT
t.trip_id,
p.payment_method,
p.amount
FROM trips t
JOIN payments p
ON t.trip_id=p.trip_id;

## Step 6: Aggregation Queries

### Total Revenue By Route

SELECT
r.route_name,
SUM(t.revenue_amount) AS total_revenue
FROM routes r
JOIN trips t
ON r.route_id=t.route_id
GROUP BY r.route_name;

-- Top 5 Drivers

SELECT
d.driver_name,
SUM(t.revenue_amount) AS revenue
FROM drivers d
JOIN trips t
ON d.driver_id=t.driver_id
GROUP BY d.driver_name
ORDER BY revenue DESC
LIMIT 5;

INSERT INTO vehicles
VALUES
(111,'BUS1011','BUS',55,2024,11);

ALTER TABLE trips
ADD trip_status VARCHAR(20);

ALTER TABLE drivers MODIFY  driver_name VARCHAR(150);

ALTER TABLE drivers
CHANGE COLUMN ` driver_name` driver_name VARCHAR(150) NOT NULL;

desc drivers;

SHOW CREATE TABLE drivers;

ALTER TABLE drivers
CHANGE COLUMN ` driver_name` driver_name VARCHAR(100) NOT NULL,
CHANGE COLUMN ` license_number` license_number VARCHAR(50) NOT NULL,
CHANGE COLUMN ` hire_date` hire_date DATE NOT NULL,
CHANGE COLUMN ` phone_number` phone_number VARCHAR(20);

DROP TABLE IF EXISTS vehicles;
DROP TABLE IF EXISTS trips;
DROP TABLE IF EXISTS drivers;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS passenger_feedback;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS traffic_incidents;
DROP TABLE IF EXISTS trips;
DROP TABLE IF EXISTS vehicles;
DROP TABLE IF EXISTS routes;
DROP TABLE IF EXISTS drivers;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(100) NOT NULL,
    license_number VARCHAR(50) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    phone_number VARCHAR(20),
    status VARCHAR(20),
    CONSTRAINT chk_driver_status
    CHECK (status IN ('ACTIVE','INACTIVE'))
);

CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY,
    registration_number VARCHAR(30) UNIQUE NOT NULL,
    vehicle_type VARCHAR(50),
    capacity INT NOT NULL,
    manufacture_year INT,
    driver_id INT,
    CONSTRAINT fk_vehicle_driver
    FOREIGN KEY (driver_id)
    REFERENCES drivers(driver_id)
);

CREATE TABLE routes (
    route_id INT PRIMARY KEY,
    route_name VARCHAR(100) NOT NULL,
    source_station VARCHAR(100),
    destination_station VARCHAR(100),
    distance_km DECIMAL(8,2)
);

CREATE TABLE trips (
    trip_id BIGINT PRIMARY KEY,
    vehicle_id INT NOT NULL,
    route_id INT NOT NULL,
    driver_id INT NOT NULL,
    trip_start DATETIME,
    trip_end DATETIME,
    passengers_count INT,
    revenue_amount DECIMAL(12,2),

    CONSTRAINT fk_trip_vehicle
    FOREIGN KEY (vehicle_id)
    REFERENCES vehicles(vehicle_id),

    CONSTRAINT fk_trip_route
    FOREIGN KEY (route_id)
    REFERENCES routes(route_id),

    CONSTRAINT fk_trip_driver
    FOREIGN KEY (driver_id)
    REFERENCES drivers(driver_id)
);

CREATE TABLE payments (
    payment_id BIGINT PRIMARY KEY,
    trip_id BIGINT NOT NULL,
    payment_method VARCHAR(50),
    amount DECIMAL(10,2),
    payment_datetime DATETIME,

    CONSTRAINT fk_payment_trip
    FOREIGN KEY (trip_id)
    REFERENCES trips(trip_id)
);

CREATE TABLE traffic_incidents (
    incident_id BIGINT PRIMARY KEY,
    route_id INT,
    incident_type VARCHAR(100),
    severity_level VARCHAR(20),
    incident_time DATETIME,
    delay_minutes INT,

    CONSTRAINT fk_incident_route
    FOREIGN KEY (route_id)
    REFERENCES routes(route_id)
);

CREATE TABLE passenger_feedback (
    feedback_id BIGINT PRIMARY KEY,
    trip_id BIGINT,
    rating INT,
    comments VARCHAR(500),
    feedback_date DATE,

    CONSTRAINT chk_rating
    CHECK (rating >= 1 AND rating <= 5),

    CONSTRAINT fk_feedback_trip
    FOREIGN KEY (trip_id)
    REFERENCES trips(trip_id)
);

DESC drivers;
DESC vehicles;
DESC routes;
DESC trips;
DESC payments;
DESC traffic_incidents;
DESC passenger_feedback;

-- Drop and recreate index with better naming

-- Create archive table
CREATE TABLE trips_archive (
    trip_id BIGINT PRIMARY KEY,
    vehicle_id INT,
    route_id INT,
    driver_id INT,
    trip_start DATETIME,
    trip_end DATETIME,
    passengers_count INT,
    revenue_amount DECIMAL(12,2),
    trip_status VARCHAR(20)
);

-- Add check constraint
ALTER TABLE payments
ADD CONSTRAINT chk_payment_amount
CHECK (amount > 0);

-- Update revenue for a specific trip.

UPDATE trips
SET revenue_amount = 1950
WHERE trip_id = 10011;

-- 14.	Update driver status to INACTIVE.

UPDATE drivers
SET status = 'INACTIVE'
WHERE driver_id = 11;

-- 15.	Delete duplicate records from passenger feedback.

SELECT
feedback_id,
COUNT(*)
FROM passenger_feedback
GROUP BY feedback_id
HAVING COUNT(*) > 1;

-- no duplicate records found
-- delete logic:

DELETE pf1
FROM passenger_feedback pf1
JOIN passenger_feedback pf2
ON pf1.feedback_id = pf2.feedback_id
AND pf1.feedback_id > pf2.feedback_id;

-- incremental load
CREATE TABLE staging_trips AS
SELECT * FROM trips WHERE 1=0;

INSERT INTO staging_trips
VALUES
(
10012,
101,
1,
1,
'2025-03-01 08:00:00',
'2025-03-01 09:00:00',
42,
1600,
'COMPLETED'
);

INSERT INTO trips
SELECT *
FROM staging_trips st
WHERE NOT EXISTS (
    SELECT 1
    FROM trips t
    WHERE t.trip_id = st.trip_id
);

-- perform upsert operation on routes

INSERT INTO routes
(
route_id,
route_name,
source_station,
destination_station,
distance_km
)
VALUES
(11,'R11','Central','Business Park',20)

ON DUPLICATE KEY UPDATE
route_name = VALUES(route_name),
distance_km = VALUES(distance_km);

-- Archive trips older than one year

INSERT INTO trips_archive
SELECT *
FROM trips
WHERE trip_start < DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

DELETE FROM payments
WHERE trip_id IN (
    SELECT trip_id
    FROM trips_archive
);
SET SQL_SAFE_UPDATES = 0;

DELETE FROM trips
WHERE trip_start < DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- Soft delete inactive vehicles

ALTER TABLE vehicles
ADD vehicle_status VARCHAR(20)
DEFAULT 'ACTIVE';

UPDATE vehicles
SET vehicle_status = 'INACTIVE'
WHERE driver_id IN
(
    SELECT driver_id
    FROM drivers
    WHERE status = 'INACTIVE'
);

-- Update trip status based on delay conditions

ALTER TABLE trips
ADD trip_status VARCHAR(20);

UPDATE trips t
JOIN traffic_incidents ti
ON t.route_id = ti.route_id
SET t.trip_status =
CASE
    WHEN ti.delay_minutes >= 20 THEN 'DELAYED'
    ELSE 'ON_TIME'
END;

SELECT
trip_id,
route_id,
trip_status
FROM trips;
