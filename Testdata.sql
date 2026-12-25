CREATE DATABASE IF NOT EXISTS holiday_maker;
USE holiday_maker;

CREATE TABLE IF NOT EXISTS Hotels (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    rating DECIMAL(2,1) DEFAULT 0.0,
    pool TINYINT(1) DEFAULT 0,
    restaurant TINYINT(1) DEFAULT 0,
    distance_to_beach INT DEFAULT NULL,
    distance_to_center INT DEFAULT NULL
);

CREATE TABLE IF NOT EXISTS Rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hotels_id INT NOT NULL,
    room_number VARCHAR(10) NOT NULL,
    capacity INT NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (hotels_id) REFERENCES Hotels(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20) DEFAULT NULL
);

CREATE TABLE IF NOT EXISTS Bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    room_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    amount_guests INT NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES Rooms(id) ON DELETE CASCADE
);

INSERT INTO Hotels
    (id, name, city, rating, pool, restaurant, distance_to_beach, distance_to_center)
VALUES
    (1, 'Grand Stockholm', 'Stockholm', 4.5, 1, 1, 1200, 500),
    (2, 'City Stay', 'Stockholm', 3.8, 0, 1, 8000, 300),
    (3, 'Hamnutsikten', 'Göteborg', 4.2, 1, 1, 900, 700),
    (4, 'Vastkustens Hotell', 'Göteborg', 3.6, 0, 0, 1500, 1100),
    (5, 'Malmö Strandhotell', 'Malmö', 4.7, 1, 1, 250, 900);

INSERT INTO Rooms (id, hotels_id, room_number, capacity, price_per_night)
VALUES
    (101, 1, '101', 1, 850.00),
    (102, 1, '102', 2, 1100.00),
    (103, 1, '201', 3, 1450.00),
    (104, 1, '202', 4, 1800.00),
    (105, 2, '11', 1, 600.00),
    (106, 2, '12', 2, 750.00),
    (107, 2, '21', 3, 950.00),
    (108, 2, '22', 4, 1200.00),
    (109, 3, 'A1', 1, 700.00),
    (110, 3, 'A2', 2, 950.00),
    (111, 3, 'B1', 3, 1250.00),
    (112, 3, 'B2', 4, 1550.00),
    (113, 4, '301', 1, 500.00),
    (114, 4, '302', 2, 650.00),
    (115, 4, '401', 3, 850.00),
    (116, 4, '402', 4, 1050.00),
    (117, 5, '1', 1, 1000.00),
    (118, 5, '2', 2, 1400.00),
    (119, 5, '3', 3, 1800.00),
    (120, 5, '4', 4, 2200.00);

INSERT INTO Customers (id, name, email, phone_number)
VALUES
    (1, 'Anna Andersson', 'anna@example.com', '0701111111'),
    (2, 'Erik Eriksson', 'erik@example.com', '0702222222'),
    (3, 'Sara Svensson', 'sara@example.com', '0703333333'),
    (4, 'Oskar Olsson', 'oskar@example.com', '0704444444'),
    (5, 'Maja Karlsson', 'maja@example.com', '0705555555');

INSERT INTO Bookings
    (id, customer_id, room_id, check_in, check_out, amount_guests, total_price)
VALUES
    -- Adjacent stays: check-out and next check-in are the same day.
    (1, 1, 101, '2027-04-01', '2027-04-04', 1, 2550.00),
    (2, 2, 101, '2027-04-04', '2027-04-07', 1, 2550.00),
    -- Intentional overlap fixture: a long stay encloses a shorter stay.
    (3, 3, 102, '2027-04-01', '2027-04-12', 2, 12100.00),
    (4, 4, 102, '2027-04-04', '2027-04-06', 2, 2200.00),
    (5, 5, 103, '2027-05-10', '2027-05-12', 3, 2900.00),
    (6, 1, 105, '2027-04-01', '2027-04-03', 1, 1200.00),
    (7, 2, 106, '2027-04-01', '2027-04-03', 2, 1500.00),
    (8, 3, 107, '2027-04-01', '2027-04-03', 3, 1900.00),
    (9, 4, 108, '2027-04-01', '2027-04-03', 4, 2400.00),
    (10, 5, 105, '2027-04-03', '2027-04-05', 1, 1200.00),
    (11, 1, 109, '2027-04-01', '2027-04-05', 1, 2800.00),
    (12, 2, 110, '2027-04-01', '2027-04-05', 2, 3800.00),
    (13, 3, 111, '2027-04-01', '2027-04-05', 3, 5000.00),
    (14, 4, 112, '2027-04-01', '2027-04-05', 4, 6200.00),
    (15, 5, 112, '2027-05-01', '2027-05-03', 4, 3100.00),
    (16, 1, 113, '2027-05-10', '2027-05-15', 1, 2500.00),
    (17, 2, 114, '2027-05-10', '2027-05-15', 2, 3250.00),
    (18, 3, 115, '2027-05-10', '2027-05-15', 3, 4250.00),
    (19, 4, 116, '2027-05-10', '2027-05-15', 4, 5250.00),
    (20, 5, 113, '2027-05-15', '2027-05-17', 1, 1000.00),
    -- All four rooms at Malmö Strandhotell are occupied June 1-5.
    (21, 1, 117, '2027-06-01', '2027-06-05', 1, 4000.00),
    (22, 2, 118, '2027-06-01', '2027-06-05', 2, 5600.00),
    (23, 3, 119, '2027-06-01', '2027-06-05', 3, 7200.00),
    (24, 4, 120, '2027-06-01', '2027-06-05', 4, 8800.00),
    (25, 5, 117, '2027-06-05', '2027-06-07', 1, 2000.00);
