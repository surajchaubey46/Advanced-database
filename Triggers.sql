-- Triggers

DELIMITER //

CREATE TRIGGER update_student_timestamp
BEFORE UPDATE ON students
FOR EACH ROW
BEGIN
    SET NEW.updated_at = CURRENT_TIMESTAMP;
END; //

DELIMITER ;