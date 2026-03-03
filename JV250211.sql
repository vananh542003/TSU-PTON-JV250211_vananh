use TSU-PTON-JV250211_ vananh ;
CREATE TABLE Customer (
    customer_id VARCHAR(5) NOT NULL,
    customer_full_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL UNIQUE,
    customer_phone VARCHAR(15) NOT NULL,
    customer_address VARCHAR(255) NOT NULL,
    PRIMARY KEY (customer_id)
); 
CREATE TABLE Room (
    room_id VARCHAR(5) NOT NULL,
    room_type VARCHAR(50) NOT NULL,
    room_price DECIMAL(10,2) NOT NULL,
    room_status VARCHAR(20) NOT NULL,
    room_area INT NOT NULL,
    PRIMARY KEY (room_id)
);
CREATE TABLE Booking (
    booking_id INT NOT NULL AUTO_INCREMENT,
    customer_id VARCHAR(5) NOT NULL,
    room_id VARCHAR(5) NOT NULL,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    total_amount DECIMAL(10,2),
    PRIMARY KEY (booking_id),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (room_id) REFERENCES Room(room_id)
);
CREATE TABLE Payment (
    payment_id INT NOT NULL AUTO_INCREMENT,
    booking_id INT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_date DATE NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (payment_id),
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);
INSERT INTO Customer 
(customer_id, customer_full_name, customer_email, customer_phone, customer_address)
VALUES
('C001', 'Nguyen Anh Tu', 'tu.nguyen@example.com', '0912345678', 'Hanoi, Vietnam'),
('C002', 'Tran Thi Mai', 'mai.tran@example.com', '0923456789', 'Ho Chi Minh, Vietnam'),
('C003', 'Le Minh Hoang', 'hoang.le@example.com', '0934567890', 'Danang, Vietnam'),
('C004', 'Pham Hoang Nam', 'nam.pham@example.com', '0945678901', 'Hue, Vietnam'),
('C005', 'Vu Minh Thu', 'thu.vu@example.com', '0956789012', 'Hai Phong, Vietnam'),
('C006', 'Nguyen Thi Lan', 'lan.nguyen@example.com', '0956789012', 'Quang Ninh, Vietnam'),
('C007', 'Bui Minh Tuan', 'tuan.bui@example.com', '0978901234', 'Bac Giang, Vietnam'),
('C008', 'Pham Quang Hieu', 'hieu.pham@example.com', '0989012345', 'Quang Nam, Vietnam'),
('C009', 'Le Thi Lan', 'lan.le@example.com', '0990123456', 'Da Lat, Vietnam'),
('C010', 'Nguyen Thi Mai', 'mai.nguyen@example.com', '0990123456', 'Da Lat, Vietnam');

INSERT INTO Room 
(room_id, room_type, room_price, room_status, room_area)
VALUES
('R001', 'Single', 100.00, 'Available', 25),
('R002', 'Double', 150.00, 'Booked', 40),
('R003', 'Suite', 250.00, 'Available', 60),
('R004', 'Single', 120.00, 'Booked', 30),
('R005', 'Double', 160.00, 'Available', 35);

INSERT INTO Booking
(booking_id, customer_id, room_id, check_in_date, check_out_date, total_amount)
VALUES
(1, 'C001', 'R001', '2025-03-01', '2025-03-05', 400.00),
(2, 'C002', 'R002', '2025-03-02', '2025-03-06', 600.00),
(3, 'C003', 'R003', '2025-03-03', '2025-03-07', 1000.00),
(4, 'C004', 'R004', '2025-03-04', '2025-03-08', 480.00),
(5, 'C005', 'R005', '2025-03-05', '2025-03-09', 800.00),
(6, 'C006', 'R001', '2025-03-06', '2025-03-10', 400.00),
(7, 'C007', 'R002', '2025-03-07', '2025-03-11', 600.00),
(8, 'C008', 'R003', '2025-03-08', '2025-03-12', 1000.00),
(9, 'C009', 'R004', '2025-03-09', '2025-03-13', 480.00),
(10, 'C010', 'R005', '2025-03-10', '2025-03-14', 800.00);

INSERT INTO Payment (booking_id, payment_method, payment_date, payment_amount) VALUES
(1, 'Cash', '2025-03-05', 400.0),
(2, 'Credit Card', '2025-03-06', 600.0),
(3, 'Bank Transfer', '2025-03-07', 1000.0),
(4, 'Cash', '2025-03-08', 480.0),
(5, 'Credit Card', '2025-03-09', 800.0),
(6, 'Bank Transfer', '2025-03-10', 400.0),
(7, 'Cash', '2025-03-11', 600.0),
(8, 'Credit Card', '2025-03-12', 1000.0),
(9, 'Bank Transfer', '2025-03-13', 480.0),
(10, 'Cash', '2025-03-14', 800.0);

UPDATE Booking b
JOIN Room r ON b.room_id = r.room_id
SET b.total_amount = r.room_price * DATEDIFF(b.check_out_date, b.check_in_date)
WHERE r.room_status = 'Booked'
  AND b.check_in_date < CURDATE();
  
DELETE FROM Payment
WHERE payment_method = 'Cash'
  AND payment_amount < 500;
  
  -- họ tên khách hàng tăng dần
SELECT 
    customer_id,
    customer_full_name,
    customer_email,
    customer_phone,
    customer_address
    
FROM Customer
ORDER BY customer_full_name COLLATE utf8mb4_unicode_ci;
-- giá phòng giảm dần
SELECT 
    room_id,
    room_type,
    room_price,
    room_area
FROM Room
ORDER BY room_price DESC;

-- số tiền thanh toán giảm dần
SELECT 
    c.customer_id,
    c.customer_full_name,
    p.payment_method,
    SUM(p.payment_amount) AS total_paid
FROM Customer c
JOIN Booking b ON c.customer_id = b.customer_id
JOIN Payment p ON b.booking_id = p.booking_id
GROUP BY 
    c.customer_id,
    c.customer_full_name,
    p.payment_method
ORDER BY total_paid DESC;

--  ngày nhận phòng và ngày trả phòng
SELECT 
    c.customer_id,
    c.customer_full_name,
    b.room_id,
    b.check_in_date,
    b.check_out_date
FROM Customer c
JOIN Booking b ON c.customer_id = b.customer_id 
ORDER BY b.check_in_date ASC;

-- xếp theo tên khách hàng

SELECT 
    customer_id,
    customer_full_name,
    customer_email,
    customer_phone,
    customer_address
FROM Customer
ORDER BY customer_full_name ASC
LIMIT 3 OFFSET 1;

-- họ tên khách hàng và số lượng phòng đã đặt.
SELECT 
    c.customer_id,
    c.customer_full_name,
    COUNT(DISTINCT b.room_id) AS total_rooms_booked
FROM Customer c
JOIN Booking b ON c.customer_id = b.customer_id
JOIN Payment p ON b.booking_id = p.booking_id
GROUP BY 
    c.customer_id,
    c.customer_full_name
HAVING 
    COUNT(DISTINCT b.room_id) >= 2
    AND SUM(p.payment_amount) > 1000;
    
-- tổng số tiền thanh toán lớn hơn 1000
SELECT 
    c.customer_id,
    c.customer_full_name,
    b.room_id,
    t.total_paid
FROM Customer c
JOIN Booking b ON c.customer_id = b.customer_id
JOIN (
    SELECT 
        b.customer_id,
        SUM(p.payment_amount) AS total_paid
    FROM Booking b
    JOIN Payment p ON b.booking_id = p.booking_id
    GROUP BY b.customer_id
    HAVING SUM(p.payment_amount) > 1000
) t ON c.customer_id = t.customer_id;

CREATE VIEW View_Room_Customer_Before_20250310 AS
SELECT 
    r.room_id,
    r.room_type,
    c.customer_id,
    c.customer_full_name
FROM Room r
JOIN Booking b ON r.room_id = b.room_id
JOIN Customer c ON b.customer_id = c.customer_id
WHERE b.check_in_date < '2025-03-10';

CREATE VIEW View_Customer_Room_Area_Over_30 AS
SELECT 
    c.customer_id,
    c.customer_full_name,
    r.room_id,
    r.room_area
FROM Customer c
JOIN Booking b ON c.customer_id = b.customer_id
JOIN Room r ON b.room_id = r.room_id
WHERE r.room_area > 30;

DELIMITER //

CREATE TRIGGER check_insert_booking
BEFORE INSERT ON Booking
FOR EACH ROW
BEGIN
    IF NEW.check_in_date > NEW.check_out_date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ngày đặt phòng không thể sau ngày trả phòng được !';
    END IF;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER update_room_status_on_booking
AFTER INSERT ON Booking
FOR EACH ROW
BEGIN
    UPDATE Room
    SET room_status = 'Booked'
    WHERE room_id = NEW.room_id;
END //

DELIMITER ;
 
-- pocedure thêm khách hàng
DELIMITER //

CREATE PROCEDURE add_customer (
    IN p_customer_id VARCHAR(10),
    IN p_customer_full_name VARCHAR(100),
    IN p_customer_email VARCHAR(100),
    IN p_customer_phone VARCHAR(20),
    IN p_customer_address VARCHAR(255)
)
BEGIN
    INSERT INTO Customer (
        customer_id,
        customer_full_name,
        customer_email,
        customer_phone,
        customer_address
    )
    VALUES (
        p_customer_id,
        p_customer_full_name,
        p_customer_email,
        p_customer_phone,
        p_customer_address
    );
END //

DELIMITER ;

-- thanh toán 
DELIMITER //

CREATE PROCEDURE add_payment (
    IN p_booking_id INT,
    IN p_payment_method VARCHAR(50),
    IN p_payment_amount DECIMAL(10,2),
    IN p_payment_date DATE
)
BEGIN
    INSERT INTO Payment (
        booking_id,
        payment_method,
        payment_amount,
        payment_date
    )
    VALUES (
        p_booking_id,
        p_payment_method,
        p_payment_amount,
        p_payment_date
    );
END //

DELIMITER ;


