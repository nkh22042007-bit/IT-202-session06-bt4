CREATE DATABASE BookingManagement;
USE BookingManagement;

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100)
);

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    total_price DECIMAL(18, 2),
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

INSERT INTO Users (user_id, user_name) VALUES 
(101, 'User A'), (102, 'User B');

INSERT INTO Hotels (hotel_id, hotel_name) VALUES 
(501, 'Hotel Luxury'), (502, 'Hotel Standard');

INSERT INTO Bookings (booking_id, user_id, hotel_id, total_price, status) VALUES
(1, 101, 501, 4000000, 'CANCELLED'),
(2, 101, 501, 4500000, 'CANCELLED'),
(3, 101, 501, 3500000, 'CANCELLED'),
(4, 101, 501, 5000000, 'CANCELLED'),
(5, 101, 501, 4200000, 'CANCELLED'),
(6, 101, 501, 3800000, 'CANCELLED'),
(7, 101, 501, 4100000, 'COMPLETED'),
(8, 101, 501, 3900000, 'COMPLETED'),
(9, 101, 501, 4300000, 'COMPLETED'),
(10, 101, 501, 4000000, 'COMPLETED'),
(11, 102, 502, 2500000, 'COMPLETED');

SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_count
FROM 
    Bookings
GROUP BY 
    user_id
HAVING 
    COUNT(*) >= 10 
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;

SELECT 
    hotel_id,
    COUNT(booking_id) AS total_completed,
    AVG(total_price) AS avg_revenue
FROM 
    Bookings
WHERE 
    status = 'COMPLETED'
GROUP BY 
    hotel_id
HAVING 
    COUNT(booking_id) >= 50 
    AND AVG(total_price) > 3000000;