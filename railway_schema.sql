-- ============================================================
-- 1. DATABASE AND TABLES CREATION (DDL)
-- ============================================================

CREATE DATABASE IF NOT EXISTS railway_db; [cite: 247]
USE railway_db; [cite: 247]

-- Table 1: Station [cite: 245, 247]
CREATE TABLE Station (
    station_id INT AUTO_INCREMENT PRIMARY KEY, [cite: 247]
    station_name VARCHAR(100) NOT NULL, [cite: 247]
    city VARCHAR(100) NOT NULL, [cite: 247]
    state VARCHAR(100) NOT NULL, [cite: 247]
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP [cite: 247]
);

-- Table 2: Train [cite: 248]
CREATE TABLE Train (
    train_id INT AUTO_INCREMENT PRIMARY KEY, [cite: 248]
    train_name VARCHAR(100) NOT NULL, [cite: 248]
    train_type ENUM('Express', 'Superfast', 'Passenger', 'Rajdhani', 'Shatabdi') NOT NULL, [cite: 248]
    total_seats INT NOT NULL CHECK (total_seats > 0), [cite: 248]
    status ENUM('Active', 'Inactive', 'Under Maintenance') DEFAULT 'Active', [cite: 248]
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP [cite: 248]
);

-- Table 3: Route [cite: 249]
CREATE TABLE Route (
    route_id INT AUTO_INCREMENT PRIMARY KEY, [cite: 249]
    source_station_id INT NOT NULL, [cite: 249]
    dest_station_id INT NOT NULL, [cite: 249]
    distance_km DECIMAL(8,2) NOT NULL CHECK (distance_km > 0), [cite: 249]
    CONSTRAINT fk_route_source FOREIGN KEY (source_station_id) REFERENCES Station(station_id) ON DELETE RESTRICT, [cite: 249]
    CONSTRAINT fk_route_dest FOREIGN KEY (dest_station_id) REFERENCES Station(station_id) ON DELETE RESTRICT, [cite: 249]
    CONSTRAINT chk_diff_stations CHECK (source_station_id <> dest_station_id) [cite: 249]
);

-- Table 4: Schedule [cite: 250, 251]
CREATE TABLE Schedule (
    schedule_id INT AUTO_INCREMENT PRIMARY KEY, [cite: 251]
    train_id INT NOT NULL, [cite: 251]
    route_id INT NOT NULL, [cite: 251]
    departure_time DATETIME NOT NULL, [cite: 251]
    arrival_time DATETIME NOT NULL, [cite: 251]
    available_seats INT NOT NULL, [cite: 251]
    CONSTRAINT fk_schedule_train FOREIGN KEY (train_id) REFERENCES Train(train_id) ON DELETE CASCADE, [cite: 251]
    CONSTRAINT fk_schedule_route FOREIGN KEY (route_id) REFERENCES Route(route_id) ON DELETE RESTRICT, [cite: 251]
    CONSTRAINT chk_times CHECK (arrival_time > departure_time) [cite: 251]
);

-- Table 5: Seat [cite: 252, 253]
CREATE TABLE Seat (
    seat_id INT AUTO_INCREMENT PRIMARY KEY, [cite: 253]
    train_id INT NOT NULL, [cite: 253]
    seat_number VARCHAR(10) NOT NULL, [cite: 253]
    class ENUM('Sleeper', '3AC', '2AC', '1AC', 'General') NOT NULL, [cite: 253]
    status ENUM('Available', 'Booked', 'Reserved') DEFAULT 'Available', [cite: 253]
    CONSTRAINT fk_seat_train FOREIGN KEY (train_id) REFERENCES Train(train_id) ON DELETE CASCADE, [cite: 253]
    UNIQUE KEY uq_seat (train_id, seat_number) [cite: 253]
);

-- Table 6: Passenger [cite: 254]
CREATE TABLE Passenger (
    passenger_id INT AUTO_INCREMENT PRIMARY KEY, [cite: 254]
    name VARCHAR(100) NOT NULL, [cite: 254]
    email VARCHAR(150) NOT NULL UNIQUE, [cite: 254]
    phone VARCHAR(15) NOT NULL, [cite: 254]
    address TEXT, [cite: 254]
    date_of_birth DATE, [cite: 254]
    gender ENUM('Male', 'Female', 'Other'), [cite: 254]
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP [cite: 254]
);

-- Table 7: Booking [cite: 255]
CREATE TABLE Booking (
    booking_id INT AUTO_INCREMENT PRIMARY KEY, [cite: 255]
    passenger_id INT NOT NULL, [cite: 255]
    schedule_id INT NOT NULL, [cite: 255]
    seat_id INT NOT NULL, [cite: 255]
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, [cite: 255]
    fare DECIMAL(10,2) NOT NULL CHECK (fare >= 0), [cite: 255]
    status ENUM('Confirmed', 'Cancelled', 'Pending', 'Waitlisted') DEFAULT 'Pending', [cite: 255]
    CONSTRAINT fk_booking_passenger FOREIGN KEY (passenger_id) REFERENCES Passenger(passenger_id) ON DELETE CASCADE, [cite: 255]
    CONSTRAINT fk_booking_schedule FOREIGN KEY (schedule_id) REFERENCES Schedule(schedule_id) ON DELETE RESTRICT, [cite: 255]
    CONSTRAINT fk_booking_seat FOREIGN KEY (seat_id) REFERENCES Seat(seat_id) ON DELETE RESTRICT, [cite: 255]
    UNIQUE KEY uq_booking_seat (schedule_id, seat_id) [cite: 255]
);

-- Table 8: Payment [cite: 256]
CREATE TABLE Payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY, [cite: 256]
    booking_id INT NOT NULL UNIQUE, [cite: 256]
    amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0), [cite: 256]
    method ENUM('Credit Card', 'Debit Card', 'UPI', 'Net Banking', 'Cash') NOT NULL, [cite: 256]
    status ENUM('Paid', 'Pending', 'Failed', 'Refunded') DEFAULT 'Pending', [cite: 256]
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, [cite: 256]
    transaction_ref VARCHAR(100), [cite: 256]
    CONSTRAINT fk_payment_booking FOREIGN KEY (booking_id) REFERENCES Booking(booking_id) ON DELETE CASCADE [cite: 256]
);

-- Table 9: Staff [cite: 257]
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY, [cite: 257]
    train_id INT NOT NULL, [cite: 257]
    name VARCHAR(100) NOT NULL, [cite: 257]
    role ENUM('Driver', 'Guard', 'TTE', 'Pantry', 'Cleaner', 'Security') NOT NULL, [cite: 257]
    contact VARCHAR(15) NOT NULL, [cite: 257]
    join_date DATE NOT NULL, [cite: 257]
    salary DECIMAL(10,2) CHECK (salary >= 0), [cite: 257]
    CONSTRAINT fk_staff_train FOREIGN KEY (train_id) REFERENCES Train(train_id) ON DELETE CASCADE [cite: 257]
);


-- ============================================================
-- 2. SAMPLE DATA INSERTION (DML)
-- ============================================================

-- Data for Station [cite: 259]
INSERT INTO Station (station_name, city, state) VALUES 
('New Delhi Railway Station', 'New Delhi', 'Delhi'), [cite: 259]
('Mumbai Central', 'Mumbai', 'Maharashtra'), [cite: 259]
('Chennai Central', 'Chennai', 'Tamil Nadu'), [cite: 259]
('Howrah Junction', 'Kolkata', 'West Bengal'), [cite: 259]
('Bengaluru City Junction', 'Bengaluru', 'Karnataka'), [cite: 259]
('Dehradun Railway Station', 'Dehradun', 'Uttarakhand'), [cite: 259]
('Lucknow Charbagh', 'Lucknow', 'Uttar Pradesh'); [cite: 259]

-- Data for Train [cite: 260]
INSERT INTO Train (train_name, train_type, total_seats, status) VALUES 
('Rajdhani Express', 'Rajdhani', 500, 'Active'), [cite: 260]
('Shatabdi Express', 'Shatabdi', 400, 'Active'), [cite: 260]
('Mumbai Mail', 'Superfast', 600, 'Active'), [cite: 260]
('Doon Express', 'Express', 450, 'Active'), [cite: 260]
('Kolkata Mail', 'Express', 550, 'Active'); [cite: 260]

-- Data for Route [cite: 268]
INSERT INTO Route (source_station_id, dest_station_id, distance_km) VALUES 
(1, 2, 1384.00),  -- Delhi -> Mumbai [cite: 268]
(1, 3, 2180.00),  -- Delhi -> Chennai [cite: 268]
(1, 4, 1528.00),  -- Delhi -> Kolkata [cite: 268]
(1, 6, 302.00),   -- Delhi -> Dehradun [cite: 268]
(6, 7, 305.00),   -- Dehradun -> Lucknow [cite: 268]
(2, 5, 984.00);   -- Mumbai -> Bengaluru [cite: 268]

-- Data for Schedule [cite: 261]
INSERT INTO Schedule (train_id, route_id, departure_time, arrival_time, available_seats) VALUES 
(1, 1, '2026-04-01 16:00:00', '2026-04-02 08:00:00', 480), [cite: 261]
(2, 2, '2026-04-01 06:00:00', '2026-04-02 04:00:00', 390), [cite: 261]
(3, 3, '2026-04-02 20:00:00', '2026-04-03 22:00:00', 580), [cite: 261]
(4, 4, '2026-04-01 22:15:00', '2026-04-02 06:45:00', 440), [cite: 261]
(5, 5, '2026-04-03 10:00:00', '2026-04-03 16:30:00', 530); [cite: 261]

-- Data for Seat [cite: 262]
INSERT INTO Seat (train_id, seat_number, class, status) VALUES 
(1, 'S1-01', 'Sleeper', 'Available'), [cite: 262]
(1, 'S1-02', 'Sleeper', 'Available'), [cite: 262]
(1, 'A1-01', '3AC', 'Available'), [cite: 262]
(1, 'A1-02', '3AC', 'Booked'), [cite: 262]
(1, 'B1-01', '2AC', 'Available'), [cite: 262]
(1, 'H1-01', '1AC', 'Available'), [cite: 262]
(2, 'S1-01', 'Sleeper', 'Available'), [cite: 262]
(2, 'A1-01', '3AC', 'Available'), [cite: 262]
(3, 'G1-01', 'General', 'Available'), [cite: 262]
(4, 'S1-01', 'Sleeper', 'Available'); [cite: 262]

-- Data for Passenger [cite: 263]
INSERT INTO Passenger (name, email, phone, address, date_of_birth, gender) VALUES 
('Aarav Sharma', 'aarav.sharma@email.com', '9876543210', '12 MG Road, Delhi', '1998-05-14', 'Male'), [cite: 263]
('Priya Singh', 'priya.singh@email.com', '9812345670', '45 Park Street, Kolkata', '2000-08-22', 'Female'), [cite: 263]
('Rohan Verma', 'rohan.verma@email.com', '9823456781', '7 Civil Lines, Dehradun', '1995-11-30', 'Male'), [cite: 263]
('Sneha Patel', 'sneha.patel@email.com', '9834567892', '22 Linking Rd, Mumbai', '2001-03-17', 'Female'), [cite: 263]
('Karan Mehta', 'karan.mehta@email.com', '9845678903', '5 Jubilee Hills, Hyderabad', '1997-07-09', 'Male'); [cite: 263]

-- Data for Booking [cite: 264]
INSERT INTO Booking (passenger_id, schedule_id, seat_id, fare, status) VALUES 
(1, 1, 1, 1450.00, 'Confirmed'), [cite: 264]
(2, 2, 7, 2200.00, 'Confirmed'), [cite: 264]
(3, 4, 10, 850.00, 'Confirmed'), [cite: 264]
(4, 1, 3, 1950.00, 'Pending'), [cite: 264]
(5, 3, 9, 650.00, 'Confirmed'); [cite: 264]

-- Data for Payment [cite: 265]
INSERT INTO Payment (booking_id, amount, method, status, transaction_ref) VALUES 
(1, 1450.00, 'UPI', 'Paid', 'UPI20260401001'), [cite: 265]
(2, 2200.00, 'Credit Card', 'Paid', 'CC20260401002'), [cite: 265]
(3, 850.00, 'Net Banking', 'Paid', 'NB20260401003'), [cite: 265]
(4, 1950.00, 'Debit Card', 'Pending', NULL), [cite: 265]
(5, 650.00, 'Cash', 'Paid', 'CASH20260403001'); [cite: 265]

-- Data for Staff [cite: 266, 267]
INSERT INTO Staff (train_id, name, role, contact, join_date, salary) VALUES 
(1, 'Ramesh Kumar', 'Driver', '9701234567', '2015-06-01', 55000.00), [cite: 267]
(1, 'Suresh Yadav', 'Guard', '9712345678', '2018-03-15', 42000.00), [cite: 267]
(1, 'Anjali Tiwari', 'TTE', '9723456789', '2020-07-01', 38000.00), [cite: 267]
(2, 'Manoj Dubey', 'Driver', '9734567890', '2012-01-20', 60000.00), [cite: 267]
(4, 'Deepak Rawat', 'Driver', '9745678901', '2019-09-10', 50000.00), [cite: 267]
(4, 'Pooja Negi', 'TTE', '9756789012', '2021-04-05', 36000.00); [cite: 267]


-- ============================================================
-- 3. ANALYTICS & USEFUL QUERIES
-- ============================================================

-- Q1: Find all trains between two cities [cite: 272]
SELECT t.train_name, t.train_type, s.departure_time, s.arrival_time, s.available_seats [cite: 272]
FROM Schedule s [cite: 272]
JOIN Train t ON t.train_id = s.train_id [cite: 272]
JOIN Route r ON r.route_id = s.route_id [cite: 272]
JOIN Station src ON src.station_id = r.source_station_id [cite: 272]
JOIN Station dst ON dst.station_id = r.dest_station_id [cite: 272]
WHERE src.city = 'New Delhi' AND dst.city = 'Mumbai'; [cite: 272]

-- Q2: Get all bookings for a passenger [cite: 274]
SELECT b.booking_id, t.train_name, src.city AS from_city, dst.city AS to_city, [cite: 274]
       s.departure_time, b.fare, b.status [cite: 274]
FROM Booking b [cite: 274]
JOIN Schedule s ON s.schedule_id = b.schedule_id [cite: 274]
JOIN Train t ON t.train_id = s.train_id [cite: 274]
JOIN Route r ON r.route_id = s.route_id [cite: 274]
JOIN Station src ON src.station_id = r.source_station_id [cite: 274]
JOIN Station dst ON dst.station_id = r.dest_station_id [cite: 274]
WHERE b.passenger_id = 1; [cite: 274]

-- Q3: Available seats for a specific schedule [cite: 276]
SELECT seat_number, class, status [cite: 276]
FROM Seat [cite: 276]
WHERE train_id = (SELECT train_id FROM Schedule WHERE schedule_id = 1) [cite: 276]
  AND status = 'Available'; [cite: 276]

-- Q4: Total revenue per train [cite: 278]
SELECT t.train_name, SUM(p.amount) AS total_revenue [cite: 278]
FROM Payment p [cite: 278]
JOIN Booking b ON b.booking_id = p.booking_id [cite: 278]
JOIN Schedule s ON s.schedule_id = b.schedule_id [cite: 278]
JOIN Train t ON t.train_id = s.train_id [cite: 278]
WHERE p.status = 'Paid' [cite: 278]
GROUP BY t.train_name [cite: 278]
ORDER BY total_revenue DESC; [cite: 278]

-- Q5: Cancelled or pending bookings [cite: 280, 281]
SELECT b.booking_id, p.name, t.train_name, b.fare, b.status, b.booking_date [cite: 281]
FROM Booking b [cite: 281]
JOIN Passenger p ON p.passenger_id = b.passenger_id [cite: 281]
JOIN Schedule s ON s.schedule_id = b.schedule_id [cite: 281]
JOIN Train t ON t.train_id = s.train_id [cite: 281]
WHERE b.status IN ('Cancelled', 'Pending'); [cite: 281]

-- Q6: Fetch staff details ordered by train names and roles [cite: 283]
SELECT t.train_name, st.name, st.role, st.contact [cite: 283]
FROM Staff st [cite: 283]
JOIN Train t ON t.train_id = st.train_id [cite: 283]
ORDER BY t.train_name, st.role; [cite: 283]

-- Q7: Passenger count per schedule [cite: 285]
SELECT s.schedule_id, t.train_name, s.departure_time, COUNT(b.booking_id) AS passengers_booked [cite: 285]
FROM Schedule s [cite: 285]
JOIN Train t ON t.train_id = s.train_id [cite: 285]
LEFT JOIN Booking b ON b.schedule_id = s.schedule_id AND b.status = 'Confirmed' [cite: 285]
GROUP BY s.schedule_id, t.train_name, s.departure_time; [cite: 285]

-- Q8: Most booked train [cite: 287]
SELECT t.train_name, COUNT(b.booking_id) AS total_bookings [cite: 287]
FROM Booking b [cite: 287]
JOIN Schedule s ON s.schedule_id = b.schedule_id [cite: 287]
JOIN Train t ON t.train_id = s.train_id [cite: 287]
GROUP BY t.train_name [cite: 287]
ORDER BY total_bookings DESC [cite: 287]
LIMIT 1; [cite: 287]