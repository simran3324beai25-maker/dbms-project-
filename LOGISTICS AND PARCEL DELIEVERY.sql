CREATE DATABASE IF NOT EXISTS LogisticsDB;
USE LogisticsDB;
SELECT DATABASE();
USE LogisticsDB;
CREATE TABLE CUSTOMER (
    Customer_Id INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Registration_Date DATE NOT NULL
);
SHOW TABLES;
DESC CUSTOMER;
CREATE TABLE CUSTOMER_CONTACT (
    Customer_Id INT NOT NULL,
    Contact_Number VARCHAR(20) NOT NULL,

    PRIMARY KEY (Customer_Id, Contact_Number),

    FOREIGN KEY (Customer_Id)
    REFERENCES CUSTOMER(Customer_Id)
);
DESC CUSTOMER_CONTACT;
CREATE TABLE LOGISTICS_HUB (
    Hub_Id INT AUTO_INCREMENT PRIMARY KEY,
    Hub_Name VARCHAR(100) NOT NULL,
    Street VARCHAR(100),
    City VARCHAR(60),
    State VARCHAR(60),
    Pincode VARCHAR(12),
    Contact_Number VARCHAR(20),
    Hub_Type VARCHAR(40) NOT NULL
);
DESC LOGISTICS_HUB;
CREATE TABLE VEHICLE (
    Vehicle_Id INT AUTO_INCREMENT PRIMARY KEY,
    Registration_Number VARCHAR(30) NOT NULL UNIQUE,
    Vehicle_Type VARCHAR(40) NOT NULL,
    Capacity DECIMAL(10,2) NOT NULL CHECK (Capacity >= 0),
    Vehicle_Status VARCHAR(25) NOT NULL
);
DESC VEHICLE;
USE LogisticsDB;
CREATE TABLE VEHICLE (
    Vehicle_Id INT AUTO_INCREMENT PRIMARY KEY,
    Registration_Number VARCHAR(30) NOT NULL UNIQUE,
    Vehicle_Type VARCHAR(40) NOT NULL,
    Capacity DECIMAL(10,2) NOT NULL CHECK (Capacity >= 0),
    Vehicle_Status VARCHAR(25) NOT NULL
);
DESC VEHICLE;
CREATE TABLE DELIVERY_AGENT (
    Agent_Id INT AUTO_INCREMENT PRIMARY KEY,
    Agent_Name VARCHAR(100) NOT NULL,
    Contact_Number VARCHAR(20) NOT NULL,
    License_Number VARCHAR(40) UNIQUE,
    Agent_Status VARCHAR(25) NOT NULL
);
DESC DELIVERY_AGENT;
CREATE TABLE PARCEL (
    Parcel_Id INT AUTO_INCREMENT PRIMARY KEY,
    Customer_Id INT NOT NULL,
    Tracking_Number VARCHAR(50) NOT NULL UNIQUE,
    Parcel_Type VARCHAR(40) NOT NULL,
    Weight DECIMAL(10,2) NOT NULL CHECK (Weight >= 0),
    Booking_Date DATE NOT NULL,
    Expected_Delivery_Date DATE,
    Parcel_Status VARCHAR(25) NOT NULL CHECK (
        Parcel_Status IN (
            'Booked',
            'In_Transit',
            'Out_for_Delivery',
            'Delivered',
            'Returned'
        )
    ),
    FOREIGN KEY (Customer_Id) REFERENCES CUSTOMER(Customer_Id)
);
DESC PARCEL;
CREATE TABLE SHIPMENT (
    Shipment_Id INT AUTO_INCREMENT PRIMARY KEY,
    Parcel_Id INT NOT NULL,
    Vehicle_Id INT NOT NULL,
    Shipment_Date DATE NOT NULL,
    Source_Hub INT,
    Destination_Hub INT,
    Shipment_Status VARCHAR(25) NOT NULL,
    Estimated_Arrival DATETIME,
    FOREIGN KEY (Parcel_Id) REFERENCES PARCEL(Parcel_Id),
    FOREIGN KEY (Vehicle_Id) REFERENCES VEHICLE(Vehicle_Id),
    FOREIGN KEY (Source_Hub) REFERENCES LOGISTICS_HUB(Hub_Id),
    FOREIGN KEY (Destination_Hub) REFERENCES LOGISTICS_HUB(Hub_Id)
);
DESC SHIPMENT;
CREATE TABLE SHIPMENT_HUB (
    Shipment_Id INT NOT NULL,
    Hub_Id INT NOT NULL,
    Arrival_Date DATETIME,
    Departure_Date DATETIME,
    PRIMARY KEY (Shipment_Id, Hub_Id),
    FOREIGN KEY (Shipment_Id) REFERENCES SHIPMENT(Shipment_Id),
    FOREIGN KEY (Hub_Id) REFERENCES LOGISTICS_HUB(Hub_Id),
    CHECK (
        Departure_Date IS NULL
        OR Arrival_Date IS NULL
        OR Departure_Date >= Arrival_Date
    )
);
DESC SHIPMENT_HUB;
CREATE TABLE DELIVERY (
    Delivery_Id INT AUTO_INCREMENT PRIMARY KEY,
    Parcel_Id INT NOT NULL UNIQUE,
    Agent_Id INT NOT NULL,
    Delivery_Date DATE NOT NULL,
    Delivery_Time TIME,
    Delivery_Status VARCHAR(25) NOT NULL,
    Recipient_Name VARCHAR(100),
    Proof_of_Delivery VARCHAR(255),
    FOREIGN KEY (Parcel_Id) REFERENCES PARCEL(Parcel_Id),
    FOREIGN KEY (Agent_Id) REFERENCES DELIVERY_AGENT(Agent_Id)
);
DESC DELIVERY;
CREATE TABLE PAYMENT (
    Payment_Id INT AUTO_INCREMENT PRIMARY KEY,
    Delivery_Id INT NOT NULL UNIQUE,
    Payment_Date DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount >= 0),
    Payment_Method VARCHAR(30) NOT NULL,
    Payment_Status VARCHAR(25) NOT NULL,
    FOREIGN KEY (Delivery_Id) REFERENCES DELIVERY(Delivery_Id)
);
DESC PAYMENT;
USE LogisticsDB;

SHOW TABLES;
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'LogisticsDB'
AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME;
INSERT INTO CUSTOMER
(First_Name, Last_Name, Email, Registration_Date)
VALUES
('Aarav', 'Sharma', 'aarav@gmail.com', '2026-01-10'),
('Meera', 'Verma', 'meera@gmail.com', '2026-01-12'),
('Rohan', 'Singh', 'rohan@gmail.com', '2026-02-01'),
('Priya', 'Kaur', 'priya@gmail.com', '2026-02-10');
SELECT * FROM CUSTOMER;
INSERT INTO CUSTOMER_CONTACT
(Customer_Id, Contact_Number)
VALUES
(1, '9876500001'),
(1, '9876500002'),
(2, '9876500003'),
(3, '9876500004'),
(4, '9876500005');
SELECT * FROM CUSTOMER_CONTACT;
INSERT INTO LOGISTICS_HUB
(Hub_Name, Street, City, State, Pincode, Contact_Number, Hub_Type)
VALUES
('Chandigarh Central Hub', 'Industrial Area', 'Chandigarh', 'Chandigarh', '160002', '01725000001', 'Sorting'),
('Ludhiana Delivery Hub', 'Focal Point', 'Ludhiana', 'Punjab', '141010', '01615000002', 'Delivery'),
('Delhi Main Hub', 'Connaught Place', 'Delhi', 'Delhi', '110001', '01125000003', 'Sorting');
SELECT * FROM LOGISTICS_HUB;
INSERT INTO VEHICLE
(Registration_Number, Vehicle_Type, Capacity, Vehicle_Status)
VALUES
('PB10AB1234', 'Truck', 5000.00, 'Active'),
('CH01CD5678', 'Van', 1200.00, 'Active'),
('DL05EF9012', 'Mini Truck', 2500.00, 'Active');
SELECT * FROM VEHICLE;
INSERT INTO DELIVERY_AGENT
(Agent_Name, Contact_Number, License_Number, Agent_Status)
VALUES
('Karan Gill', '9876511111', 'DL-PB-1001', 'Active'),
('Rohan Malhotra', '9876522222', 'DL-PB-1002', 'Active'),
('Simran Kaur', '9876533333', 'DL-PB-1003', 'Active');
SELECT * FROM DELIVERY_AGENT;
INSERT INTO PARCEL
(Customer_Id, Tracking_Number, Parcel_Type, Weight,
 Booking_Date, Expected_Delivery_Date, Parcel_Status)
VALUES
(1, 'TRK10001', 'Document', 0.50, '2026-11-01', '2026-11-04', 'Delivered'),
(2, 'TRK10002', 'Electronics', 3.25, '2026-11-02', '2026-11-06', 'In_Transit'),
(3, 'TRK10003', 'Clothing', 2.00, '2026-11-03', '2026-11-07', 'Delivered'),
(1, 'TRK10004', 'Books', 4.50, '2026-11-05', '2026-11-09', 'Booked'),
(4, 'TRK10005', 'Furniture', 15.00, '2026-11-06', '2026-11-12', 'In_Transit');
SELECT * FROM PARCEL;
INSERT INTO SHIPMENT
(Parcel_Id, Vehicle_Id, Shipment_Date, Source_Hub,
 Destination_Hub, Shipment_Status, Estimated_Arrival)
VALUES
(1, 1, '2026-11-02', 1, 2, 'Completed', '2026-11-03 18:00:00'),
(2, 2, '2026-11-03', 2, 3, 'In_Transit', '2026-11-05 12:00:00'),
(3, 3, '2026-11-04', 1, 3, 'Completed', '2026-11-06 10:00:00'),
(4, 1, '2026-11-06', 3, 2, 'Pending', '2026-11-09 15:00:00'),
(5, 3, '2026-11-07', 2, 1, 'In_Transit', '2026-11-10 12:00:00');
SELECT * FROM SHIPMENT;
INSERT INTO SHIPMENT_HUB
(Shipment_Id, Hub_Id, Arrival_Date, Departure_Date)
VALUES
(1, 1, '2026-11-02 09:00:00', '2026-11-02 11:00:00'),
(1, 2, '2026-11-03 10:00:00', '2026-11-03 12:00:00'),
(2, 2, '2026-11-03 14:00:00', '2026-11-03 16:00:00'),
(2, 3, '2026-11-04 10:00:00', NULL),
(3, 1, '2026-11-04 09:00:00', '2026-11-04 11:00:00'),
(3, 3, '2026-11-05 10:00:00', '2026-11-05 12:00:00');
SELECT * FROM SHIPMENT_HUB;
INSERT INTO DELIVERY
(Parcel_Id, Agent_Id, Delivery_Date, Delivery_Time,
 Delivery_Status, Recipient_Name, Proof_of_Delivery)
VALUES
(1, 1, '2026-11-04', '15:30:00',
 'Delivered', 'Aarav Sharma', 'POD/TRK10001.jpg'),

(3, 2, '2026-11-07', '16:00:00',
 'Delivered', 'Rohan Singh', 'POD/TRK10003.jpg');
 SELECT * FROM DELIVERY;
 INSERT INTO PAYMENT
(Delivery_Id, Payment_Date, Amount, Payment_Method, Payment_Status)
VALUES
(1, '2026-11-04', 250.00, 'UPI', 'Paid'),
(2, '2026-11-07', 450.00, 'Card', 'Paid');
SELECT * FROM PAYMENT;
SELECT * FROM CUSTOMER;
SELECT * FROM CUSTOMER_CONTACT;
SELECT * FROM LOGISTICS_HUB;
SELECT * FROM VEHICLE;
SELECT * FROM DELIVERY_AGENT;
SELECT * FROM PARCEL;
SELECT * FROM SHIPMENT;
SELECT * FROM SHIPMENT_HUB;
SELECT * FROM DELIVERY;
SELECT * FROM PAYMENT;
SELECT 'CUSTOMER' AS Table_Name, COUNT(*) AS Total_Records FROM CUSTOMER
UNION ALL
SELECT 'CUSTOMER_CONTACT', COUNT(*) FROM CUSTOMER_CONTACT
UNION ALL
SELECT 'LOGISTICS_HUB', COUNT(*) FROM LOGISTICS_HUB
UNION ALL
SELECT 'VEHICLE', COUNT(*) FROM VEHICLE
UNION ALL
SELECT 'DELIVERY_AGENT', COUNT(*) FROM DELIVERY_AGENT
UNION ALL
SELECT 'PARCEL', COUNT(*) FROM PARCEL
UNION ALL
SELECT 'SHIPMENT', COUNT(*) FROM SHIPMENT
UNION ALL
SELECT 'SHIPMENT_HUB', COUNT(*) FROM SHIPMENT_HUB
UNION ALL
SELECT 'DELIVERY', COUNT(*) FROM DELIVERY
UNION ALL
SELECT 'PAYMENT', COUNT(*) FROM PAYMENT;
--
-- PART 4: BASIC SQL QUERIES
--
SELECT * FROM CUSTOMER;
SELECT *
FROM CUSTOMER
WHERE First_Name = 'Aarav';
SELECT Tracking_Number, Parcel_Type, Weight
FROM PARCEL
WHERE Weight > 3;
SELECT Tracking_Number, Parcel_Type, Weight
FROM PARCEL
ORDER BY Weight ASC;
SELECT DISTINCT Parcel_Status
FROM PARCEL;
--
-- PART 5: AGGREGATE FUNCTIONS
--
SELECT COUNT(*) AS Total_Customers
FROM CUSTOMER;

SELECT SUM(Weight) AS Total_Parcel_Weight
FROM PARCEL;

SELECT AVG(Weight) AS Average_Parcel_Weight
FROM PARCEL;

SELECT MAX(Weight) AS Maximum_Weight
FROM PARCEL;

SELECT MIN(Weight) AS Minimum_Weight
FROM PARCEL;

SELECT COUNT(*) AS Total_Customers
FROM CUSTOMER;

SELECT SUM(Weight) AS Total_Parcel_Weight
FROM PARCEL;

SELECT AVG(Weight) AS Average_Parcel_Weight
FROM PARCEL;
SELECT MAX(Weight) AS Maximum_Weight
FROM PARCEL;

SELECT MIN(Weight) AS Minimum_Weight
FROM PARCEL;
-- PART 6: GROUP BY AND HAVING 
-- PART 6: GROUP BY AND HAVING

SELECT Parcel_Status, COUNT(*) AS Total_Parcels
FROM PARCEL
GROUP BY Parcel_Status;

SELECT Parcel_Status, COUNT(*) AS Total_Parcels
FROM PARCEL
GROUP BY Parcel_Status
HAVING COUNT(*) > 1;

SELECT Parcel_Status, COUNT(*) AS Total_Parcels
FROM PARCEL
GROUP BY Parcel_Status;
SELECT * FROM PARCEL;
SELECT Parcel_Status, COUNT(*) AS Total_Parcels
FROM PARCEL
GROUP BY Parcel_Status
HAVING COUNT(*) > 1;
SELECT Parcel_Id, Tracking_Number, Parcel_Status
FROM PARCEL;
SELECT Parcel_Status, COUNT(*) AS Total_Parcels
FROM PARCEL
GROUP BY Parcel_Status
ORDER BY Parcel_Status;
SELECT Parcel_Status, COUNT(*) AS Total_Parcels
FROM PARCEL
GROUP BY Parcel_Status
HAVING COUNT(*) > 1;
SELECT Parcel_Status, COUNT(*) AS Total_Parcels
FROM LogisticsDB.PARCEL
GROUP BY Parcel_Status;
SELECT COUNT(*) AS Booked_Count
FROM PARCEL
WHERE Parcel_Status = 'Booked';
SELECT Parcel_Status, COUNT(*) AS Total_Parcels
FROM PARCEL
GROUP BY Parcel_Status
ORDER BY Parcel_Status;

SELECT Parcel_Status, COUNT(*) AS Total_Parcels
FROM PARCEL
GROUP BY Parcel_Status
HAVING COUNT(*) > 1;

SELECT
    CUSTOMER.First_Name,
    CUSTOMER.Last_Name,
    PARCEL.Tracking_Number,
    PARCEL.Parcel_Type,
    PARCEL.Weight
FROM CUSTOMER
INNER JOIN PARCEL
ON CUSTOMER.Customer_Id = PARCEL.Customer_Id;

SELECT
    CUSTOMER.First_Name,
    CUSTOMER.Last_Name,
    PARCEL.Tracking_Number
FROM CUSTOMER
LEFT JOIN PARCEL
ON CUSTOMER.Customer_Id = PARCEL.Customer_Id;

SELECT
    CUSTOMER.First_Name,
    CUSTOMER.Last_Name,
    PARCEL.Tracking_Number,
    SHIPMENT.Shipment_Id,
    SHIPMENT.Shipment_Status
FROM CUSTOMER
INNER JOIN PARCEL
ON CUSTOMER.Customer_Id = PARCEL.Customer_Id
INNER JOIN SHIPMENT
ON PARCEL.Parcel_Id = SHIPMENT.Parcel_Id;

SELECT
    Shipment_Status,
    COUNT(*) AS Total_Parcels
FROM SHIPMENT
GROUP BY Shipment_Status;

SELECT Tracking_Number, Parcel_Type, Weight
FROM PARCEL
WHERE Weight > (
    SELECT AVG(Weight)
    FROM PARCEL
);

SELECT Tracking_Number, Parcel_Type, Weight
FROM PARCEL
WHERE Weight = (
    SELECT MAX(Weight)
    FROM PARCEL
);

SELECT First_Name, Last_Name
FROM CUSTOMER
WHERE Customer_Id IN (
    SELECT Customer_Id
    FROM PARCEL
    WHERE Weight > 3
);

SELECT First_Name, Last_Name
FROM CUSTOMER
WHERE Customer_Id NOT IN (
    SELECT Customer_Id
    FROM PARCEL
    WHERE Weight > 3
);

CREATE VIEW Customer_Parcel_View AS
SELECT
    C.First_Name,
    C.Last_Name,
    P.Tracking_Number,
    P.Parcel_Type,
    P.Weight,
    P.Parcel_Status
FROM CUSTOMER C
INNER JOIN PARCEL P
ON C.Customer_Id = P.Customer_Id;
SELECT * FROM Customer_Parcel_View;

CREATE VIEW Delivered_Parcels AS
SELECT
    Tracking_Number,
    Parcel_Type,
    Weight,
    Booking_Date,
    Parcel_Status
FROM PARCEL
WHERE Parcel_Status = 'Delivered';
SELECT * FROM Delivered_Parcels;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';
DROP VIEW Delivered_Parcels;
SHOW FULL TABLES
WHERE Table_type = 'VIEW';

-- PHASE 4: STORED PROCEDURES
-- PROCEDURE 1: PARCEL LIFECYCLE AND TRACKING REPORT
USE LogisticsDB;

DELIMITER $$

DROP PROCEDURE IF EXISTS parcel_lifecycle_report$$

CREATE PROCEDURE parcel_lifecycle_report(
    IN p_tracking_number VARCHAR(50)
)
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM PARCEL
        WHERE Tracking_Number = p_tracking_number
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Tracking number not found';
    END IF;

    -- Parcel and customer details
    SELECT p.Parcel_Id, p.Tracking_Number, p.Parcel_Type, p.Weight,
           p.Booking_Date, p.Expected_Delivery_Date, p.Parcel_Status,
           c.Customer_Id,
           CONCAT(c.First_Name, ' ', c.Last_Name) AS Customer_Name,
           c.Email
    FROM PARCEL p
    INNER JOIN CUSTOMER c ON p.Customer_Id = c.Customer_Id
    WHERE p.Tracking_Number = p_tracking_number;

    -- Shipment and vehicle details
    SELECT s.Shipment_Id, s.Shipment_Date, s.Shipment_Status,
           s.Estimated_Arrival, v.Registration_Number, v.Vehicle_Type,
           sh.Hub_Id, h.Hub_Name, sh.Arrival_Date, sh.Departure_Date
    FROM PARCEL p
    INNER JOIN SHIPMENT s ON p.Parcel_Id = s.Parcel_Id
    INNER JOIN VEHICLE v ON s.Vehicle_Id = v.Vehicle_Id
    LEFT JOIN SHIPMENT_HUB sh ON s.Shipment_Id = sh.Shipment_Id
    LEFT JOIN LOGISTICS_HUB h ON sh.Hub_Id = h.Hub_Id
    WHERE p.Tracking_Number = p_tracking_number
    ORDER BY s.Shipment_Id, sh.Arrival_Date;

    -- Delivery and payment details
    SELECT d.Delivery_Id, d.Delivery_Date, d.Delivery_Time,
           d.Delivery_Status, d.Recipient_Name, a.Agent_Name,
           pay.Payment_Id, pay.Amount, pay.Payment_Method, pay.Payment_Status
    FROM PARCEL p
    LEFT JOIN DELIVERY d ON p.Parcel_Id = d.Parcel_Id
    LEFT JOIN DELIVERY_AGENT a ON d.Agent_Id = a.Agent_Id
    LEFT JOIN PAYMENT pay ON d.Delivery_Id = pay.Delivery_Id
    WHERE p.Tracking_Number = p_tracking_number;

END$$

DELIMITER ;
-- TEST PROCEDURE 1
CALL parcel_lifecycle_report('TRK10001');

-- STORED PROCEDURE 2
-- REGISTER SHIPMENT WITH VALIDATION
USE LogisticsDB;

DELIMITER $$

DROP PROCEDURE IF EXISTS register_shipment$$

CREATE PROCEDURE register_shipment(
    IN p_parcel_id INT,
    IN p_vehicle_id INT,
    IN p_shipment_date DATE,
    IN p_source_hub INT,
    IN p_destination_hub INT,
    IN p_estimated_arrival DATETIME
)
BEGIN
    DECLARE v_weight DECIMAL(10,2);
    DECLARE v_capacity DECIMAL(10,2);
    DECLARE v_new_shipment_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF NOT EXISTS (
        SELECT 1 FROM PARCEL
        WHERE Parcel_Id = p_parcel_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid Parcel ID';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM VEHICLE
        WHERE Vehicle_Id = p_vehicle_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid Vehicle ID';
    END IF;

    IF p_source_hub IS NOT NULL
       AND NOT EXISTS (
           SELECT 1 FROM LOGISTICS_HUB
           WHERE Hub_Id = p_source_hub
       ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid Source Hub ID';
    END IF;

    IF p_destination_hub IS NOT NULL
       AND NOT EXISTS (
           SELECT 1 FROM LOGISTICS_HUB
           WHERE Hub_Id = p_destination_hub
       ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid Destination Hub ID';
    END IF;

    SELECT Weight INTO v_weight
    FROM PARCEL
    WHERE Parcel_Id = p_parcel_id;

    SELECT Capacity INTO v_capacity
    FROM VEHICLE
    WHERE Vehicle_Id = p_vehicle_id;

    IF v_weight > v_capacity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Parcel weight exceeds vehicle capacity';
    END IF;

    INSERT INTO SHIPMENT (
        Parcel_Id,
        Vehicle_Id,
        Shipment_Date,
        Source_Hub,
        Destination_Hub,
        Shipment_Status,
        Estimated_Arrival
    )
    VALUES (
        p_parcel_id,
        p_vehicle_id,
        p_shipment_date,
        p_source_hub,
        p_destination_hub,
        'In_Transit',
        p_estimated_arrival
    );

    SET v_new_shipment_id = LAST_INSERT_ID();

    COMMIT;

    SELECT
        v_new_shipment_id AS New_Shipment_Id,
        'Shipment registered successfully' AS Message;

END$$

DELIMITER ;
-- CHECK EXISTING SHIPMENTS
SELECT * FROM SHIPMENT
ORDER BY Shipment_Id;
CALL register_shipment(
    4,
    1,
    '2026-12-15',
    1,
    2,
    '2026-12-17 18:00:00'
);
SELECT *
FROM SHIPMENT
WHERE Shipment_Id = 6;

-- PHASE 4: STORED FUNCTIONS
-- FUNCTION 1: CALCULATE DELIVERY DELAY IN DAYS
USE LogisticsDB;

DELIMITER $$

DROP FUNCTION IF EXISTS calculate_delivery_delay_days$$

CREATE FUNCTION calculate_delivery_delay_days(p_parcel_id INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_expected_date DATE DEFAULT NULL;
    DECLARE v_actual_date DATE DEFAULT NULL;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        RETURN NULL;

    SELECT p.Expected_Delivery_Date, d.Delivery_Date
    INTO v_expected_date, v_actual_date
    FROM PARCEL p
    INNER JOIN DELIVERY d
        ON p.Parcel_Id = d.Parcel_Id
    WHERE p.Parcel_Id = p_parcel_id;

    IF v_expected_date IS NULL OR v_actual_date IS NULL THEN
        RETURN NULL;
    END IF;

    RETURN DATEDIFF(v_actual_date, v_expected_date);

END$$

DELIMITER ;

-- TEST FUNCTION 1
SELECT calculate_delivery_delay_days(1) AS Delay_Days;

-- FUNCTION 2: CALCULATE TOTAL WEIGHT ASSIGNED TO A VEHICLE

USE LogisticsDB;

DELIMITER $$

DROP FUNCTION IF EXISTS total_weight_for_vehicle$$

CREATE FUNCTION total_weight_for_vehicle(p_vehicle_id INT)
RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
    DECLARE v_total_weight DECIMAL(12,2) DEFAULT 0.00;

    SELECT COALESCE(SUM(p.Weight), 0.00)
    INTO v_total_weight
    FROM SHIPMENT s
    INNER JOIN PARCEL p
        ON s.Parcel_Id = p.Parcel_Id
    WHERE s.Vehicle_Id = p_vehicle_id;

    RETURN v_total_weight;
END$$

DELIMITER ;

-- TEST FUNCTION 2
SELECT total_weight_for_vehicle(1) AS Total_Weight;

-- PHASE 4: CURSOR PROGRAMS
-- CURSOR 1: SHIPMENT TRACKING REPORT

USE LogisticsDB;

DELIMITER $$

DROP PROCEDURE IF EXISTS shipment_tracking_cursor_report$$

CREATE PROCEDURE shipment_tracking_cursor_report()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_shipment_id INT;
    DECLARE v_tracking_number VARCHAR(50);
    DECLARE v_customer_name VARCHAR(101);
    DECLARE v_vehicle_number VARCHAR(30);
    DECLARE v_shipment_status VARCHAR(25);
    DECLARE v_hub_count INT DEFAULT 0;

    DECLARE shipment_cursor CURSOR FOR
        SELECT s.Shipment_Id,
               p.Tracking_Number,
               CONCAT(c.First_Name, ' ', c.Last_Name),
               v.Registration_Number,
               s.Shipment_Status
        FROM SHIPMENT s
        INNER JOIN PARCEL p ON s.Parcel_Id = p.Parcel_Id
        INNER JOIN CUSTOMER c ON p.Customer_Id = c.Customer_Id
        INNER JOIN VEHICLE v ON s.Vehicle_Id = v.Vehicle_Id
        ORDER BY s.Shipment_Id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DROP TEMPORARY TABLE IF EXISTS temp_shipment_tracking;

    CREATE TEMPORARY TABLE temp_shipment_tracking (
        Shipment_Id INT,
        Tracking_Number VARCHAR(50),
        Customer_Name VARCHAR(101),
        Vehicle_Number VARCHAR(30),
        Shipment_Status VARCHAR(25),
        Hubs_Visited INT
    );

    OPEN shipment_cursor;

    shipment_loop: LOOP

        FETCH shipment_cursor INTO
            v_shipment_id,
            v_tracking_number,
            v_customer_name,
            v_vehicle_number,
            v_shipment_status;

        IF v_done = 1 THEN
            LEAVE shipment_loop;
        END IF;

        SELECT COUNT(*) INTO v_hub_count
        FROM SHIPMENT_HUB
        WHERE Shipment_Id = v_shipment_id;

        INSERT INTO temp_shipment_tracking
        VALUES (
            v_shipment_id,
            v_tracking_number,
            v_customer_name,
            v_vehicle_number,
            v_shipment_status,
            v_hub_count
        );

    END LOOP;

    CLOSE shipment_cursor;

    SELECT *
    FROM temp_shipment_tracking
    ORDER BY Shipment_Id;

    DROP TEMPORARY TABLE IF EXISTS temp_shipment_tracking;

END$$

DELIMITER ;
CALL shipment_tracking_cursor_report();

-- CURSOR 2: DELIVERY AGENT PERFORMANCE REPORT

USE LogisticsDB;

DELIMITER $$

DROP PROCEDURE IF EXISTS delivery_agent_cursor_report$$

CREATE PROCEDURE delivery_agent_cursor_report()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_delivery_id INT;
    DECLARE v_agent_id INT;
    DECLARE v_agent_name VARCHAR(100);
    DECLARE v_delivery_status VARCHAR(25);
    DECLARE v_delivery_date DATE;
    DECLARE v_completed INT DEFAULT 0;

    DECLARE delivery_cursor CURSOR FOR
        SELECT d.Delivery_Id,
               a.Agent_Id,
               a.Agent_Name,
               d.Delivery_Status,
               d.Delivery_Date
        FROM DELIVERY d
        INNER JOIN DELIVERY_AGENT a
            ON d.Agent_Id = a.Agent_Id
        ORDER BY a.Agent_Id, d.Delivery_Id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DROP TEMPORARY TABLE IF EXISTS temp_agent_delivery;

    CREATE TEMPORARY TABLE temp_agent_delivery (
        Delivery_Id INT,
        Agent_Id INT,
        Agent_Name VARCHAR(100),
        Delivery_Status VARCHAR(25),
        Delivery_Date DATE,
        Is_Completed TINYINT
    );

    OPEN delivery_cursor;

    delivery_loop: LOOP

        FETCH delivery_cursor INTO
            v_delivery_id,
            v_agent_id,
            v_agent_name,
            v_delivery_status,
            v_delivery_date;

        IF v_done = 1 THEN
            LEAVE delivery_loop;
        END IF;

        SET v_completed =
            CASE
                WHEN LOWER(v_delivery_status) = 'delivered'
                THEN 1
                ELSE 0
            END;

        INSERT INTO temp_agent_delivery
        VALUES (
            v_delivery_id,
            v_agent_id,
            v_agent_name,
            v_delivery_status,
            v_delivery_date,
            v_completed
        );

    END LOOP;

    CLOSE delivery_cursor;

    SELECT Agent_Id,
           Agent_Name,
           COUNT(*) AS Total_Deliveries,
           SUM(Is_Completed) AS Completed_Deliveries,
           COUNT(*) - SUM(Is_Completed) AS Other_Deliveries
    FROM temp_agent_delivery
    GROUP BY Agent_Id, Agent_Name
    ORDER BY Agent_Id;

    DROP TEMPORARY TABLE IF EXISTS temp_agent_delivery;

END$$

DELIMITER ;
CALL delivery_agent_cursor_report();

-- TRIGGER
-- PHASE 4: TRIGGERS
-- TRIGGER 1: PREVENT DELIVERY BEFORE BOOKING

USE LogisticsDB;

DELIMITER $$

DROP TRIGGER IF EXISTS prevent_delivery_before_booking_insert$$

CREATE TRIGGER prevent_delivery_before_booking_insert
BEFORE INSERT ON DELIVERY
FOR EACH ROW
BEGIN
    DECLARE v_booking_date DATE;

    SELECT Booking_Date
    INTO v_booking_date
    FROM PARCEL
    WHERE Parcel_Id = NEW.Parcel_Id;

    IF NEW.Delivery_Date < v_booking_date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Delivery date cannot be earlier than booking date';
    END IF;

END$$

DELIMITER ;
-- TRIGGER 1B: PREVENT INVALID DELIVERY DATE DURING UPDATE

DELIMITER $$

DROP TRIGGER IF EXISTS prevent_delivery_before_booking_update$$

CREATE TRIGGER prevent_delivery_before_booking_update
BEFORE UPDATE ON DELIVERY
FOR EACH ROW
BEGIN
    DECLARE v_booking_date DATE;

    SELECT Booking_Date
    INTO v_booking_date
    FROM PARCEL
    WHERE Parcel_Id = NEW.Parcel_Id;

    IF NEW.Delivery_Date < v_booking_date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Delivery date cannot be earlier than booking date';
    END IF;

END$$

DELIMITER ;

INSERT INTO DELIVERY
(Parcel_Id, Agent_Id, Delivery_Date, Delivery_Time,
 Delivery_Status, Recipient_Name, Proof_of_Delivery)
VALUES
(2, 1, '2026-10-30', '14:00:00',
 'Delivered', 'Test Customer', 'TEST.jpg');
 UPDATE DELIVERY
SET Delivery_Date = '2026-11-01'
WHERE Delivery_Id = 1;
UPDATE DELIVERY
SET Delivery_Date = '2026-10-30'
WHERE Delivery_Id = 1;
-- TRIGGER 2: VEHICLE CAPACITY VALIDATION

USE LogisticsDB;

DELIMITER $$

DROP TRIGGER IF EXISTS check_vehicle_capacity_before_shipment_insert$$

CREATE TRIGGER check_vehicle_capacity_before_shipment_insert
BEFORE INSERT ON SHIPMENT
FOR EACH ROW
BEGIN
    DECLARE v_weight DECIMAL(10,2);
    DECLARE v_capacity DECIMAL(10,2);

    SELECT Weight
    INTO v_weight
    FROM PARCEL
    WHERE Parcel_Id = NEW.Parcel_Id;

    SELECT Capacity
    INTO v_capacity
    FROM VEHICLE
    WHERE Vehicle_Id = NEW.Vehicle_Id;

    IF v_weight > v_capacity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Shipment rejected: parcel weight exceeds vehicle capacity';
    END IF;

END$$

DELIMITER ;
-- TRIGGER 2B: CHECK VEHICLE CAPACITY BEFORE SHIPMENT UPDATE

DELIMITER $$

DROP TRIGGER IF EXISTS check_vehicle_capacity_before_shipment_update$$

CREATE TRIGGER check_vehicle_capacity_before_shipment_update
BEFORE UPDATE ON SHIPMENT
FOR EACH ROW
BEGIN
    DECLARE v_weight DECIMAL(10,2);
    DECLARE v_capacity DECIMAL(10,2);

    SELECT Weight
    INTO v_weight
    FROM PARCEL
    WHERE Parcel_Id = NEW.Parcel_Id;

    SELECT Capacity
    INTO v_capacity
    FROM VEHICLE
    WHERE Vehicle_Id = NEW.Vehicle_Id;

    IF v_weight > v_capacity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Shipment rejected: parcel weight exceeds vehicle capacity';
    END IF;

END$$

DELIMITER ;
SELECT Vehicle_Id, Registration_Number, Capacity
FROM VEHICLE
WHERE Vehicle_Id = 2;
UPDATE VEHICLE
SET Capacity = 1.00
WHERE Vehicle_Id = 2;
INSERT INTO SHIPMENT
(Parcel_Id, Vehicle_Id, Shipment_Date, Source_Hub,
 Destination_Hub, Shipment_Status, Estimated_Arrival)
VALUES
(5, 2, '2026-12-15', 1, 2, 'In_Transit', '2026-12-17 18:00:00');
UPDATE VEHICLE
SET Capacity = 1200.00
WHERE Vehicle_Id = 2;
UPDATE VEHICLE
SET Capacity = 1.00
WHERE Vehicle_Id = 2;
UPDATE SHIPMENT
SET Vehicle_Id = 2
WHERE Shipment_Id = 5;
UPDATE VEHICLE
SET Capacity = 1200.00
WHERE Vehicle_Id = 2;
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
    ROLLBACK;
    RESIGNAL;
END;
CALL register_shipment(
    999,
    1,
    '2026-12-15',
    1,
    2,
    '2026-12-17 18:00:00'
);

START TRANSACTION;
UPDATE CUSTOMER
SET First_Name = 'TestName'
WHERE Customer_Id = 1;
ROLLBACK;
SELECT Customer_Id, First_Name, Last_Name
FROM CUSTOMER
WHERE Customer_Id = 1;
START TRANSACTION;
UPDATE CUSTOMER
SET First_Name = 'AaravTest'
WHERE Customer_Id = 1;
COMMIT;
SELECT Customer_Id, First_Name, Last_Name
FROM CUSTOMER
WHERE Customer_Id = 1;
UPDATE CUSTOMER
SET First_Name = 'Aarav'
WHERE Customer_Id = 1;
UPDATE CUSTOMER
SET First_Name = 'Aarav'
WHERE Customer_Id = 1;
COMMIT;
SELECT Customer_Id, First_Name, Last_Name
FROM CUSTOMER
WHERE Customer_Id = 1;
-- INDEXING: CREATE INDEX ON PARCEL TRACKING NUMBER

CREATE INDEX idx_tracking_number
ON PARCEL(Tracking_Number);
SHOW INDEX FROM PARCEL;
DROP INDEX idx_tracking_number ON PARCEL;
EXPLAIN
SELECT *
FROM PARCEL
WHERE Tracking_Number = 'TRK10001';
SELECT Vehicle_Id, Capacity
FROM VEHICLE
WHERE Vehicle_Id = 2;

SELECT Customer_Id, First_Name
FROM CUSTOMER
WHERE Customer_Id = 1;
USE LogisticsDB;

SHOW TABLES;
USE LogisticsDB;

SHOW FULL TABLES;
SHOW PROCEDURE STATUS
WHERE Db = 'LogisticsDB';
SHOW FUNCTION STATUS
WHERE Db = 'LogisticsDB';
SHOW FULL TABLES
WHERE Table_type = 'VIEW';
SHOW TRIGGERS FROM LogisticsDB;
