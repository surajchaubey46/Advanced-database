-- // crud 

INSERT INTO students (student_number, first_name, last_name, email, phone, course, year_of_study, status) 
VALUES ('S028', 'ALEX', 'PETER', 'PETER.student@email.com', '9999999999', 'Computer Science', 1, 'active');

select*from students;

UPDATE students SET phone = '1234567' WHERE student_id = 13;

DELETE FROM students WHERE student_id = 10;

-- /////////////////////////////////////////////////////////////////////////////////////////////////////

-- joins 

SELECT s.first_name, s.last_name, s.course, r.room_number, r.block_name, rt.type_name
FROM students s
JOIN allocations a ON s.student_id = a.student_id
JOIN rooms r ON a.room_id = r.room_id
JOIN room_types rt ON r.type_id = rt.type_id
WHERE a.status = 'active';


SELECT r.room_number, r.block_name, r.floor, rt.type_name, rt.capacity, rt.price_per_semester, r.status
FROM rooms r
JOIN room_types rt ON r.type_id = rt.type_id;


-- fess of students room wise 
SELECT s.first_name, s.last_name, s.student_number, SUM(f.amount) AS total_fees, COUNT(f.fee_id) AS payment_count
FROM students s
LEFT JOIN fees f ON s.student_id = f.student_id
GROUP BY s.student_id, s.first_name, s.last_name, s.student_number;


SELECT c.complaint_id, s.first_name, s.last_name, c.complaint_type, c.description, c.status, c.submitted_date
FROM complaints c
JOIN students s ON c.student_id = s.student_id;

-- ////////////////////

-- // /////////////////////////////////////////////////////////////////////////////////////////////////////

