CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_number VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    course VARCHAR(100),
    year_of_study INT CHECK (year_of_study IN (1, 2, 3, 4)),
    parent_name VARCHAR(100),
    parent_phone VARCHAR(20),
    address TEXT,
    join_date DATE DEFAULT (CURDATE()),
    status VARCHAR(20) DEFAULT 'active' 
        CHECK (status IN ('active', 'inactive', 'graduated', 'suspended')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Table 2

CREATE TABLE room_types (
    type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    price_per_semester DECIMAL(10,2) NOT NULL CHECK (price_per_semester > 0),
    has_attached_bathroom BOOLEAN DEFAULT FALSE,
    has_ac BOOLEAN DEFAULT FALSE,
    has_furniture BOOLEAN DEFAULT TRUE,
    description TEXT
);

-- Table 3
CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(20) NOT NULL,
    block_name VARCHAR(50) NOT NULL,
    floor INT NOT NULL,
    type_id INT,
    capacity INT NOT NULL CHECK (capacity > 0),
    status VARCHAR(20) DEFAULT 'available' 
        CHECK (status IN ('available', 'occupied', 'maintenance', 'reserved')),
    FOREIGN KEY (type_id) REFERENCES room_types(type_id)
);

-- Table 4

CREATE TABLE allocations (
    allocation_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    room_id INT,
    allocation_date DATE DEFAULT (CURDATE()),
    move_in_date DATE NOT NULL,
    move_out_date DATE,
    status VARCHAR(20) DEFAULT 'active' 
        CHECK (status IN ('active', 'completed', 'cancelled')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES rooms(room_id) ON DELETE CASCADE
);

-- Table 5

CREATE TABLE fees (
    fee_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    fee_type VARCHAR(50) CHECK (fee_type IN ('admission', 'hostel', 'mess', 'caution_deposit', 'other')),
    semester VARCHAR(20) CHECK (semester IN ('Fall', 'Spring', 'Summer')),
    academic_year VARCHAR(20) NOT NULL,
    payment_date DATE DEFAULT (CURDATE()),
    payment_method VARCHAR(20) CHECK (payment_method IN ('cash', 'credit_card', 'debit_card', 'bank_transfer', 'online')),
    receipt_number VARCHAR(50) UNIQUE,
    status VARCHAR(20) DEFAULT 'completed' 
        CHECK (status IN ('completed', 'pending', 'failed', 'refunded')),
    notes TEXT,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- Table 6

CREATE TABLE complaints (
    complaint_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    complaint_type VARCHAR(50) CHECK (complaint_type IN ('plumbing', 'electrical', 'cleaning', 'furniture', 'noise', 'other')),
    description TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'pending' 
        CHECK (status IN ('pending', 'in_progress', 'resolved', 'rejected')),
    submitted_date DATE DEFAULT (CURDATE()),
    resolved_date DATE,
    remarks TEXT,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- Table 7

CREATE TABLE maintenance (
    request_id INT AUTO_INCREMENT PRIMARY KEY,
    room_id INT,
    issue_type VARCHAR(50) CHECK (issue_type IN ('plumbing', 'electrical', 'furniture', 'ac', 'pest_control', 'other')),
    description TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'pending' 
        CHECK (status IN ('pending', 'assigned', 'in_progress', 'completed', 'cancelled')),
    reported_date DATE DEFAULT (CURDATE()),
    resolved_date DATE,
    staff_assigned VARCHAR(100),
    remarks TEXT,
    FOREIGN KEY (room_id) REFERENCES rooms(room_id) ON DELETE CASCADE
);