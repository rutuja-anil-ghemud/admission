-- PREC Loni Engineering Portal Database Schema (Updated for CET)

CREATE DATABASE IF NOT EXISTS nexgen_portal;
USE nexgen_portal;

-- Students table (updated with CET fields)
CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    cet_score INT,
    cet_rank INT,
    program VARCHAR(50) NOT NULL,
    is_eligible BOOLEAN DEFAULT FALSE,
    application_status ENUM('submitted', 'under_review', 'interview', 'accepted', 'rejected') DEFAULT 'submitted',
    progress_percentage INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- CET Cutoffs table
CREATE TABLE cet_cutoffs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    department_code VARCHAR(10) NOT NULL,
    academic_year VARCHAR(10) NOT NULL,
    general_rank_cutoff INT NOT NULL,
    obc_rank_cutoff INT NOT NULL,
    sc_rank_cutoff INT NOT NULL,
    st_rank_cutoff INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Document Verification table
CREATE TABLE document_verification (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    document_type VARCHAR(50) NOT NULL,
    verification_status ENUM('pending', 'ai_verified', 'manually_verified', 'rejected') DEFAULT 'pending',
    ai_confidence_score DECIMAL(5,2),
    verification_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    verified_by VARCHAR(100),
    remarks TEXT,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
);

-- Syllabus table
CREATE TABLE syllabus (
    id INT PRIMARY KEY AUTO_INCREMENT,
    department_code VARCHAR(10) NOT NULL,
    semester INT NOT NULL,
    subject_name VARCHAR(100) NOT NULL,
    subject_code VARCHAR(20) NOT NULL,
    credits INT NOT NULL,
    syllabus_content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Helpline Contacts table
CREATE TABLE helpline_contacts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    contact_type VARCHAR(50) NOT NULL,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    email VARCHAR(100),
    department VARCHAR(50),
    availability VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

-- Documents table (existing)
CREATE TABLE documents (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    document_name VARCHAR(255) NOT NULL,
    document_path VARCHAR(500) NOT NULL,
    document_type VARCHAR(50),
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
);

-- Departments table (existing)
CREATE TABLE departments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    description TEXT,
    total_students INT DEFAULT 0,
    labs_count INT DEFAULT 0,
    hod_name VARCHAR(100),
    hod_email VARCHAR(100)
);

-- Faculty table (existing)
CREATE TABLE faculty (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INT,
    position VARCHAR(50),
    qualifications TEXT,
    experience_years INT,
    research_areas TEXT,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

-- Applications table (existing)
CREATE TABLE applications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    academic_year VARCHAR(10),
    entrance_score DECIMAL(5,2),
    interview_date DATE,
    interview_score DECIMAL(5,2),
    final_status ENUM('pending', 'accepted', 'rejected', 'waitlist') DEFAULT 'pending',
    remarks TEXT,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
);

-- Insert PREC Loni departments
INSERT INTO departments (name, code, description, total_students, labs_count, hod_name, hod_email) VALUES
('Computer Science & AI', 'CS', 'Leading the future with artificial intelligence, machine learning, and cutting-edge software development.', 500, 8, 'Dr. Priya Sharma', 'priya.sharma@precloni.ac.in'),
('Mechanical Engineering', 'ME', 'Innovation in manufacturing, robotics, and sustainable engineering solutions.', 400, 6, 'Prof. Amit Patel', 'amit.patel@precloni.ac.in'),
('Electrical Engineering', 'EE', 'Powering the future with smart grids, IoT, and renewable energy systems.', 350, 5, 'Dr. Rajesh Kumar', 'rajesh.kumar@precloni.ac.in'),
('Civil Engineering', 'CE', 'Building sustainable infrastructure for tomorrow\'s cities.', 300, 4, 'Prof. Sunita Verma', 'sunita.verma@precloni.ac.in'),
('Aerospace Engineering', 'AE', 'Exploring the frontiers of flight and space technology.', 200, 3, 'Dr. Vikram Singh', 'vikram.singh@precloni.ac.in');

-- Insert CET cutoffs for 2024-25
INSERT INTO cet_cutoffs (department_code, academic_year, general_rank_cutoff, obc_rank_cutoff, sc_rank_cutoff, st_rank_cutoff) VALUES
('CS', '2024-25', 5000, 7000, 15000, 20000),
('ME', '2024-25', 8000, 10000, 18000, 25000),
('EE', '2024-25', 7000, 9000, 16000, 22000),
('CE', '2024-25', 10000, 12000, 20000, 28000),
('AE', '2024-25', 6000, 8000, 14000, 18000);

-- Insert sample syllabus data
INSERT INTO syllabus (department_code, semester, subject_name, subject_code, credits) VALUES
('CS', 1, 'Programming Fundamentals', 'CS101', 4),
('CS', 1, 'Mathematics I', 'MA101', 4),
('CS', 1, 'Physics', 'PH101', 3),
('CS', 1, 'Engineering Graphics', 'EG101', 2),
('CS', 2, 'Data Structures', 'CS201', 4),
('CS', 2, 'Mathematics II', 'MA201', 4),
('CS', 2, 'Digital Electronics', 'EC201', 3),
('CS', 2, 'Computer Organization', 'CS202', 3),
('ME', 1, 'Engineering Mechanics', 'ME101', 4),
('ME', 1, 'Engineering Drawing', 'ED101', 2),
('ME', 1, 'Mathematics I', 'MA101', 4),
('ME', 1, 'Physics', 'PH101', 3),
('ME', 2, 'Thermodynamics', 'ME201', 4),
('ME', 2, 'Manufacturing Processes', 'ME202', 3),
('ME', 2, 'Mathematics II', 'MA201', 4),
('ME', 2, 'Material Science', 'MS201', 3);

-- Insert helpline contacts
INSERT INTO helpline_contacts (contact_type, name, phone, email, department, availability, is_active) VALUES
('Admission', 'Mr. Suresh Patil', '+91-20-2765-3169', 'admissions@precloni.ac.in', 'Admission Office', '9 AM - 6 PM', TRUE),
('Technical Support', 'Ms. Priya Joshi', '+91-20-2765-3170', 'tech@precloni.ac.in', 'IT Department', '24/7', TRUE),
('Academic', 'Dr. Rajesh Kulkarni', '+91-20-2765-3171', 'academic@precloni.ac.in', 'Academic Office', '10 AM - 5 PM', TRUE),
('Hostel', 'Mr. Ganesh Rao', '+91-20-2765-3172', 'hostel@precloni.ac.in', 'Hostel Office', '8 AM - 10 PM', TRUE),
('Emergency', 'Security Office', '+91-20-2765-3168', 'security@precloni.ac.in', 'Security', '24/7', TRUE);

-- Insert sample faculty
INSERT INTO faculty (name, email, department_id, position, qualifications, experience_years, research_areas) VALUES
('Dr. Priya Sharma', 'priya.sharma@precloni.ac.in', 1, 'HOD & Professor', 'PhD MIT, MS Stanford', 15, 'Artificial Intelligence, Machine Learning, Computer Vision'),
('Prof. Amit Patel', 'amit.patel@precloni.ac.in', 2, 'HOD & Professor', 'PhD IIT Delhi, MS BITS Pilani', 18, 'Robotics, Manufacturing Systems, Green Technology'),
('Dr. Rajesh Kumar', 'rajesh.kumar@precloni.ac.in', 3, 'Principal & Professor', 'PhD MIT, MS IIT Bombay', 25, 'Power Systems, Smart Grids, Renewable Energy'),
('Prof. Sunita Verma', 'sunita.verma@precloni.ac.in', 4, 'HOD & Professor', 'PhD IIT Madras, MS NIT Trichy', 20, 'Structural Engineering, Sustainable Construction'),
('Dr. Vikram Singh', 'vikram.singh@precloni.ac.in', 5, 'HOD & Professor', 'PhD Caltech, MS IIT Kharagpur', 22, 'Aerospace Dynamics, Propulsion Systems');

-- Create indexes for better performance
CREATE INDEX idx_student_email ON students(email);
CREATE INDEX idx_student_program ON students(program);
CREATE INDEX idx_student_cet_rank ON students(cet_rank);
CREATE INDEX idx_application_status ON students(application_status);
CREATE INDEX idx_document_student ON documents(student_id);
CREATE INDEX idx_faculty_department ON faculty(department_id);
CREATE INDEX idx_cutoff_dept_year ON cet_cutoffs(department_code, academic_year);
CREATE INDEX idx_verification_student ON document_verification(student_id);
CREATE INDEX idx_syllabus_dept_sem ON syllabus(department_code, semester);