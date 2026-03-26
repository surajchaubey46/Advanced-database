INSERT INTO room_types (type_name, capacity, price_per_semester, has_attached_bathroom, has_ac, description) VALUES
('Single', 1, 25000.00, TRUE, TRUE, 'Single room with attached bathroom and AC'),
('Double', 2, 18000.00, TRUE, FALSE, 'Double sharing with attached bathroom'),
('Triple', 3, 15000.00, FALSE, FALSE, 'Triple sharing with common bathroom'),
('Dormitory', 6, 10000.00, FALSE, FALSE, 'Dormitory style with common facilities'),
('Deluxe Single', 1, 35000.00, TRUE, TRUE, 'Premium single room with all amenities');

-- ///////////////////////////////////////////////////////////////////////////////////////////////////

INSERT INTO rooms (room_number, block_name, floor, type_id, capacity, status) VALUES
('101', 'A', 1, 1, 1, 'available'),
('102', 'A', 1, 1, 1, 'available'),
('103', 'A', 1, 2, 2, 'available'),
('104', 'A', 1, 2, 2, 'occupied'),
('201', 'B', 2, 3, 3, 'available'),
('202', 'B', 2, 3, 3, 'available'),
('203', 'B', 2, 4, 6, 'available'),
('301', 'C', 3, 5, 1, 'available'),
('302', 'C', 3, 1, 1, 'maintenance'),
('303', 'C', 3, 2, 2, 'available'); 

-- ////////////////////////////////////////////////////////////////////////////////////////////////////

INSERT INTO students (student_number, first_name, last_name, email, phone, course, year_of_study, parent_name, parent_phone, address, status) VALUES
('S001', 'Aarav', 'Sharma', 'aarav.sharma@email.com', '9876543210', 'Computer Science', 1, 'Rajesh Sharma', '9876543211', 'Delhi', 'active'),
('S002', 'Vihaan', 'Verma', 'vihaan.verma@email.com', '9876543212', 'Mechanical Engineering', 2, 'Amit Verma', '9876543213', 'Mumbai', 'active'),
('S003', 'Ananya', 'Patel', 'ananya.patel@email.com', '9876543214', 'Electronics', 1, 'Sanjay Patel', '9876543215', 'Ahmedabad', 'active'),
('S004', 'Diya', 'Reddy', 'diya.reddy@email.com', '9876543216', 'Computer Science', 3, 'Suresh Reddy', '9876543217', 'Hyderabad', 'active'),
('S005', 'Kabir', 'Singh', 'kabir.singh@email.com', '9876543218', 'Civil Engineering', 2, 'Ranjit Singh', '9876543219', 'Jaipur', 'active'),
('S006', 'Ishita', 'Gupta', 'ishita.gupta@email.com', '9876543220', 'Computer Science', 1, 'Neha Gupta', '9876543221', 'Lucknow', 'active'),
('S007', 'Reyansh', 'Nair', 'reyansh.nair@email.com', '9876543222', 'Mechanical Engineering', 4, 'Mohan Nair', '9876543223', 'Chennai', 'active'),
('S008', 'Myra', 'Joshi', 'myra.joshi@email.com', '9876543224', 'Electronics', 2, 'Vikram Joshi', '9876543225', 'Pune', 'inactive'),
('S009', 'Advik', 'Khan', 'advik.khan@email.com', '9876543226', 'Computer Science', 3, 'Imran Khan', '9876543227', 'Bhopal', 'active'),
('S010', 'Anvi', 'Malhotra', 'anvi.malhotra@email.com', '9876543228', 'Civil Engineering', 1, 'Tarun Malhotra', '9876543229', 'Chandigarh', 'active');

-- ///////////////////////////////////////////////////////////////////////////////////////////////////////////////

INSERT INTO allocations (student_id, room_id, allocation_date, move_in_date, status) VALUES
(1, 1, '2025-01-15', '2025-01-20', 'active'),
(2, 3, '2025-01-20', '2025-01-25', 'active'),
(3, 5, '2025-02-01', '2025-02-05', 'active'),
(4, 7, '2025-02-10', '2025-02-15', 'active'),
(5, 9, '2025-02-15', '2025-02-20', 'cancelled'),
(6, 2, '2025-02-20', '2025-02-25', 'active'),
(7, 4, '2025-03-01', '2025-03-05', 'active'),
(8, 6, '2025-03-10', '2025-03-15', 'completed'),
(9, 8, '2025-03-15', '2025-03-20', 'active'),
(10, 10, '2025-03-20', '2025-03-25', 'active');

-- /////////////////////////////////////////////////////////////////////////////////////////////

INSERT INTO fees (student_id, amount, fee_type, semester, academic_year, payment_date, payment_method, receipt_number, status) VALUES
(1, 25000.00, 'hostel', 'Fall', '2025-2026', '2025-01-15', 'online', 'RCPT001', 'completed'),
(2, 18000.00, 'hostel', 'Fall', '2025-2026', '2025-01-20', 'credit_card', 'RCPT002', 'completed'),
(3, 15000.00, 'hostel', 'Fall', '2025-2026', '2025-02-01', 'bank_transfer', 'RCPT003', 'completed'),
(4, 10000.00, 'hostel', 'Fall', '2025-2026', '2025-02-10', 'cash', 'RCPT004', 'completed'),
(5, 25000.00, 'hostel', 'Fall', '2025-2026', '2025-02-15', 'online', 'RCPT005', 'completed'),
(6, 18000.00, 'mess', 'Fall', '2025-2026', '2025-02-20', 'credit_card', 'RCPT006', 'completed'),
(7, 15000.00, 'admission', 'Fall', '2025-2026', '2025-03-01', 'bank_transfer', 'RCPT007', 'completed'),
(8, 10000.00, 'hostel', 'Spring', '2024-2025', '2025-03-10', 'cash', 'RCPT008', 'completed'),
(9, 35000.00, 'hostel', 'Fall', '2025-2026', '2025-03-15', 'online', 'RCPT009', 'completed'),
(10, 18000.00, 'hostel', 'Fall', '2025-2026', '2025-03-20', 'credit_card', 'RCPT010', 'completed');  

 
 --  ///////////////////////////////////////////////////////////////////////////////////////////////////////////
 
 
INSERT INTO complaints (student_id, complaint_type, description, status, submitted_date, remarks) VALUES
(1, 'plumbing', 'Leaking tap in bathroom', 'resolved', '2025-02-10', 'Fixed on same day'),
(2, 'electrical', 'Fan not working', 'in_progress', '2025-02-15', 'Electrician assigned'),
(3, 'cleaning', 'Common area not cleaned', 'pending', '2025-02-20', NULL),
(4, 'furniture', 'Broken chair in room', 'resolved', '2025-02-25', 'Chair replaced'),
(5, 'noise', 'Loud music from next room', 'resolved', '2025-03-01', 'Advised the student'),
(6, 'plumbing', 'Clogged sink', 'pending', '2025-03-05', NULL),
(7, 'electrical', 'Power outage in room', 'in_progress', '2025-03-10', 'Checking wiring'),
(8, 'cleaning', 'Washroom not clean', 'pending', '2025-03-12', NULL),
(9, 'furniture', 'Table drawer broken', 'resolved', '2025-03-15', 'Repaired'),
(10, 'other', 'AC not cooling properly', 'pending', '2025-03-18', NULL);

-- //////////////////////////////////////////////////////////////////////////////////////////////////////////

INSERT INTO maintenance (room_id, issue_type, description, status, reported_date, staff_assigned, remarks) VALUES
(1, 'ac', 'AC not cooling', 'completed', '2025-01-20', 'Rajesh', 'Gas refilled'),
(2, 'plumbing', 'Leaking pipe', 'in_progress', '2025-01-25', 'Manoj', 'Parts ordered'),
(3, 'electrical', 'Light not working', 'pending', '2025-02-01', NULL, NULL),
(4, 'furniture', 'Bed frame loose', 'completed', '2025-02-10', 'Suresh', 'Tightened screws'),
(5, 'pest_control', 'Mosquito issue', 'assigned', '2025-02-15', 'Pest Control', 'Scheduled for Monday'),
(6, 'plumbing', 'Geyser not working', 'in_progress', '2025-02-20', 'Rajesh', 'Checking'),
(7, 'electrical', 'Fan making noise', 'pending', '2025-03-01', NULL, NULL),
(8, 'furniture', 'Wardrobe door broken', 'completed', '2025-03-05', 'Suresh', 'Door replaced'),
(9, 'ac', 'Water leaking from AC', 'assigned', '2025-03-10', 'Rajesh', 'Will check tomorrow'),
(10, 'other', 'Door lock jammed', 'pending', '2025-03-15', NULL, NULL);

 -- ////////////////////////////////////////////////////////////////////////////////////////////////////////////
 
 
