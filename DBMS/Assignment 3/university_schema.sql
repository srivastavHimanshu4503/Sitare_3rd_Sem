-- 1. Create and select the database
CREATE DATABASE IF NOT EXISTS University;
USE University;

DROP TABLE IF EXISTS takes;
DROP TABLE IF EXISTS teaches;
DROP TABLE IF EXISTS prereq;
DROP TABLE IF EXISTS advisor;
DROP TABLE IF EXISTS section;
DROP TABLE IF EXISTS time_slot;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS instructor;
DROP TABLE IF EXISTS course;
DROP TABLE IF EXISTS classroom;
DROP TABLE IF EXISTS department;

-- department table
CREATE TABLE department (
    dept_name VARCHAR(20),
    building VARCHAR(15),
    budget NUMERIC(12, 2) CHECK (budget > 0),
    PRIMARY KEY (dept_name)
);

-- classroom table
CREATE TABLE classroom (
    building VARCHAR(15),
    room_number VARCHAR(7),
    capacity NUMERIC(4, 0),
    PRIMARY KEY (building, room_number)
);

-- course table
CREATE TABLE course (
    course_id VARCHAR(8),
    title VARCHAR(50),
    dept_name VARCHAR(20),
    credits NUMERIC(2, 0) CHECK (credits > 0),
    PRIMARY KEY (course_id),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name) ON DELETE SET NULL
);

-- instructor table
CREATE TABLE instructor (
    ID VARCHAR(5),
    name VARCHAR(20) NOT NULL,
    dept_name VARCHAR(20),
    salary NUMERIC(8, 2) CHECK (salary > 29000),
    PRIMARY KEY (ID),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name) ON DELETE SET NULL
);

-- student table
CREATE TABLE student (
    ID VARCHAR(5),
    name VARCHAR(20) NOT NULL,
    dept_name VARCHAR(20),
    tot_cred NUMERIC(3, 0) CHECK (tot_cred >= 0),
    PRIMARY KEY (ID),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name) ON DELETE SET NULL
);

-- time_slot table
CREATE TABLE time_slot (
    time_slot_id VARCHAR(4),
    day VARCHAR(1),
    start_time TIME,
    end_time TIME,
    PRIMARY KEY (time_slot_id, day, start_time)
);

-- section table
CREATE TABLE section (
    course_id VARCHAR(8),
    sec_id VARCHAR(8),
    semester VARCHAR(6) CHECK (semester IN ('Fall', 'Winter', 'Spring', 'Summer')),
    year NUMERIC(4, 0) CHECK (year > 1701 AND year < 2100),
    building VARCHAR(15),
    room_number VARCHAR(7),
    time_slot_id VARCHAR(4),
    PRIMARY KEY (course_id, sec_id, semester, year),
    FOREIGN KEY (course_id) REFERENCES course(course_id) ON DELETE CASCADE,
    FOREIGN KEY (building, room_number) REFERENCES classroom(building, room_number) ON DELETE SET NULL
);

-- advisor table
CREATE TABLE advisor (
    s_id VARCHAR(5),
    i_id VARCHAR(5),
    PRIMARY KEY (s_id),
    FOREIGN KEY (i_id) REFERENCES instructor(ID) ON DELETE SET NULL,
    FOREIGN KEY (s_id) REFERENCES student(ID) ON DELETE CASCADE
);

-- prereq table
CREATE TABLE prereq (
    course_id VARCHAR(8),
    prereq_id VARCHAR(8),
    PRIMARY KEY (course_id, prereq_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id) ON DELETE CASCADE,
    FOREIGN KEY (prereq_id) REFERENCES course(course_id) ON DELETE CASCADE
);

-- teaches table
CREATE TABLE teaches (
    ID VARCHAR(5),
    course_id VARCHAR(8),
    sec_id VARCHAR(8),
    semester VARCHAR(6),
    year NUMERIC(4, 0),
    PRIMARY KEY (ID, course_id, sec_id, semester, year),
    FOREIGN KEY (course_id, sec_id, semester, year) REFERENCES section(course_id, sec_id, semester, year) ON DELETE CASCADE,
    FOREIGN KEY (ID) REFERENCES instructor(ID) ON DELETE CASCADE
);

-- takes table
CREATE TABLE takes (
    ID VARCHAR(5),
    course_id VARCHAR(8),
    sec_id VARCHAR(8),
    semester VARCHAR(6),
    year NUMERIC(4, 0),
    grade VARCHAR(2),
    PRIMARY KEY (ID, course_id, sec_id, semester, year),
    FOREIGN KEY (course_id, sec_id, semester, year) REFERENCES section(course_id, sec_id, semester, year) ON DELETE CASCADE,
    FOREIGN KEY (ID) REFERENCES student(ID) ON DELETE CASCADE
);

-- Populating department table
INSERT INTO department VALUES 
('Comp. Sci.', 'Taylor', 100000.00), ('Biology', 'Watson', 90000.00), ('Elec. Eng.', 'Taylor', 85000.00),
('Music', 'Packard', 80000.00), ('Finance', 'Painter', 120000.00), ('History', 'Painter', 50000.00),
('Physics', 'Watson', 70000.00), ('Geology', 'Watson', 75000.00), ('Chemistry', 'Watson', 82000.00),
('Statistics', 'Taylor', 60000.00);

-- Populating classroom table
INSERT INTO classroom VALUES 
('Packard', '101', 500), ('Painter', '514', 10), ('Taylor', '3128', 70), ('Watson', '100', 30),
('Watson', '120', 50), ('Taylor', '1000', 40), ('Packard', '202', 35), ('Painter', '303', 80),
('Watson', '210', 25), ('Taylor', '420A', 60);

-- Populating course table
INSERT INTO course VALUES 
('BIO-101', 'Intro. to Biology', 'Biology', 4), ('BIO-301', 'Genetics', 'Biology', 4),
('CS-101', 'Intro. to Computer Science', 'Comp. Sci.', 4), ('CS-190', 'Game Design', 'Comp. Sci.', 4),
('CS-315', 'Robotics', 'Comp. Sci.', 3), ('CS-347', 'Database System Concepts', 'Comp. Sci.', 3),
('EE-181', 'Intro. to Digital Systems', 'Elec. Eng.', 3), ('FIN-201', 'Investment Banking', 'Finance', 3),
('HIS-351', 'World History', 'History', 3), ('MU-199', 'Music Video Production', 'Music', 3),
('PHY-101', 'General Physics', 'Physics', 4),
('BIO-399', 'Advanced Biology', 'Biology', 3),
('CS-399', 'Advanced Topics in CS', 'Comp. Sci.', 3),
('EE-399', 'Advanced Elec. Eng.', 'Elec. Eng.', 3),
('PHY-399', 'Advanced Physics', 'Physics', 3),
('HIS-399', 'Advanced History', 'History', 3);

-- Populating instructor table
INSERT INTO instructor VALUES 
('10101', 'Srinivasan', 'Comp. Sci.', 65000.00), ('12121', 'Wu', 'Finance', 90000.00),
('15151', 'Mozart', 'Music', 40000.00), ('22222', 'Einstein', 'Physics', 95000.00),
('32343', 'El Said', 'History', 60000.00), ('33456', 'Gold', 'Physics', 87000.00),
('45565', 'Katz', 'Comp. Sci.', 75000.00), ('58583', 'Califieri', 'History', 62000.00),
('76543', 'Singh', 'Finance', 80000.00), ('76766', 'Crick', 'Biology', 72000.00),
('83821', 'Brandt', 'Comp. Sci.', 92000.00), ('98345', 'Kim', 'Elec. Eng.', 80000.00);

-- Populating student table
INSERT INTO student VALUES 
('00128', 'Zhang', 'Comp. Sci.', 102), ('12345', 'Shankar', 'Comp. Sci.', 32),
('19991', 'Brandt', 'History', 80), ('23121', 'Chavez', 'Finance', 110),
('44553', 'Peltier', 'Physics', 56), ('45678', 'Levy', 'Physics', 46),
('54321', 'Williams', 'Comp. Sci.', 54), ('55739', 'Sanchez', 'Music', 38),
('70557', 'Snow', 'Physics', 0), ('76543', 'Brown', 'Comp. Sci.', 58),
('76653', 'Aoi', 'Elec. Eng.', 60), ('98765', 'Bourikas', 'Elec. Eng.', 98),
('98988', 'Tanaka', 'Biology', 120);

-- Populating time_slot table
INSERT INTO time_slot VALUES
('A', 'M', '8:00', '8:50'), ('A', 'W', '8:00', '8:50'), ('A', 'F', '8:00', '8:50'),
('B', 'M', '9:00', '9:50'), ('B', 'W', '9:00', '9:50'), ('B', 'F', '9:00', '9:50'),
('C', 'M', '11:00', '11:50'), ('C', 'W', '11:00', '11:50'), ('C', 'F', '11:00', '11:50'),
('D', 'T', '10:30', '11:45'), ('D', 'R', '10:30', '11:45');

-- Populating section table
INSERT INTO section VALUES 
('BIO-101', '1', 'Summer', 2017, 'Painter', '514', 'B'), ('BIO-301', '1', 'Summer', 2018, 'Painter', '514', 'A'),
('CS-101', '1', 'Fall', 2017, 'Packard', '101', 'C'), ('CS-101', '2', 'Spring', 2018, 'Packard', '101', 'C'),
('CS-190', '1', 'Spring', 2017, 'Taylor', '3128', 'A'), ('CS-190', '2', 'Spring', 2017, 'Taylor', '3128', 'B'),
('CS-315', '1', 'Spring', 2018, 'Watson', '120', 'D'), ('CS-347', '1', 'Fall', 2017, 'Taylor', '3128', 'A'),
('EE-181', '1', 'Spring', 2017, 'Taylor', '3128', 'C'), ('FIN-201', '1', 'Spring', 2018, 'Packard', '101', 'B'),
('HIS-351', '1', 'Spring', 2018, 'Painter', '514', 'C'), ('MU-199', '1', 'Spring', 2018, 'Packard', '101', 'D'),
('PHY-101', '1', 'Fall', 2017, 'Watson', '100', 'A');

-- Populating advisor table
INSERT INTO advisor VALUES 
('00128', '45565'), ('12345', '10101'), ('23121', '76543'), ('44553', '22222'), ('45678', '22222'),
('76543', '45565'), ('76653', '98345'), ('98765', '98345'), ('98988', '76766'), ('19991', '32343'),
('55739', '15151');

-- Populating prereq table (This will now execute without errors)
INSERT INTO prereq VALUES 
('BIO-301', 'BIO-101'), ('CS-190', 'CS-101'), ('CS-315', 'CS-101'), ('CS-347', 'CS-101'),
('EE-181', 'PHY-101'), ('BIO-399', 'BIO-101'), ('CS-399', 'CS-347'), ('EE-399', 'EE-181'),
('PHY-399', 'PHY-101'), ('HIS-399', 'HIS-351');

-- Populating teaches table
INSERT INTO teaches VALUES 
('10101', 'CS-101', '1', 'Fall', 2017), ('10101', 'CS-315', '1', 'Spring', 2018),
('10101', 'CS-347', '1', 'Fall', 2017), ('12121', 'FIN-201', '1', 'Spring', 2018),
('15151', 'MU-199', '1', 'Spring', 2018), ('22222', 'PHY-101', '1', 'Fall', 2017),
('32343', 'HIS-351', '1', 'Spring', 2018), ('45565', 'CS-101', '2', 'Spring', 2018),
('45565', 'CS-190', '1', 'Spring', 2017), ('76766', 'BIO-101', '1', 'Summer', 2017),
('76766', 'BIO-301', '1', 'Summer', 2018), ('98345', 'EE-181', '1', 'Spring', 2017);

-- Populating takes table
INSERT INTO takes VALUES 
('00128', 'CS-101', '1', 'Fall', 2017, 'A'), ('00128', 'CS-347', '1', 'Fall', 2017, 'A-'),
('12345', 'CS-101', '1', 'Fall', 2017, 'C'), ('12345', 'CS-190', '2', 'Spring', 2017, 'A'),
('12345', 'CS-315', '1', 'Spring', 2018, 'A'), ('12345', 'CS-347', '1', 'Fall', 2017, 'A'),
('19991', 'HIS-351', '1', 'Spring', 2018, 'B'), ('23121', 'FIN-201', '1', 'Spring', 2018, 'C+'),
('44553', 'PHY-101', '1', 'Fall', 2017, 'B-'), ('45678', 'CS-101', '1', 'Fall', 2017, 'F'),
('45678', 'CS-101', '2', 'Spring', 2018, 'B+'), ('45678', 'CS-315', '1', 'Spring', 2018, 'B'),
('54321', 'CS-101', '1', 'Fall', 2017, 'A-'), ('54321', 'CS-190', '2', 'Spring', 2017, 'B'),
('55739', 'MU-199', '1', 'Spring', 2018, 'A-'), ('76543', 'CS-101', '1', 'Fall', 2017, 'A'),
('76543', 'CS-315', '1', 'Spring', 2018, 'A'), ('76653', 'EE-181', '1', 'Spring', 2017, 'C'),
('98765', 'CS-101', '1', 'Fall', 2017, 'C-'), ('98765', 'CS-315', '1', 'Spring', 2018, 'B'),
('98988', 'BIO-101', '1', 'Summer', 2017, 'A'), ('98988', 'BIO-301', '1', 'Summer', 2018, NULL);
