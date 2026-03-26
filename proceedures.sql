-- Proceedures 

DELIMITER //

CREATE PROCEDURE allocate_room(
    IN p_student_id INT,
    IN p_room_id INT,
    IN p_move_in_date DATE
)
BEGIN
    DECLARE v_room_status VARCHAR(20);
    
    SELECT status INTO v_room_status
    FROM rooms WHERE room_id = p_room_id;
    
    IF v_room_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Room not found';
    END IF;
    
    IF v_room_status != 'available' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Room is not available';
    END IF;
    
    INSERT INTO allocations (student_id, room_id, move_in_date, status)
    VALUES (p_student_id, p_room_id, p_move_in_date, 'active');
    
    UPDATE rooms SET status = 'occupied' WHERE room_id = p_room_id;
    
    SELECT 'Allocation successful' AS message;
END //

DELIMITER ;


-- p2

DELIMITER //

CREATE PROCEDURE close_complaint(
    IN p_complaint_id INT
)
BEGIN
    UPDATE complaints 
    SET status = 'resolved', resolved_date = CURDATE() 
    WHERE complaint_id = p_complaint_id;
END //

DELIMITER ;

-- p3


DELIMITER //

CREATE PROCEDURE record_fee_payment(
    IN p_student_id INT,
    IN p_amount DECIMAL(10,2),
    IN p_fee_type VARCHAR(50),
    IN p_semester VARCHAR(20),
    IN p_academic_year VARCHAR(20),
    IN p_payment_method VARCHAR(20),
    IN p_receipt_number VARCHAR(50)
)
BEGIN
    INSERT INTO fees (student_id, amount, fee_type, semester, academic_year, payment_method, receipt_number, status)
    VALUES (p_student_id, p_amount, p_fee_type, p_semester, p_academic_year, p_payment_method, p_receipt_number, 'completed');
END //

DELIMITER ;

