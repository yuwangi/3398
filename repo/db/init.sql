-- SET NAMES
SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- Create Database
CREATE DATABASE IF NOT EXISTS school;
USE school;

-- 0. Drop Tables in correct order (foreign keys first)
DROP TABLE IF EXISTS grade;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS department;

-- 1. Create Tables
-- Department Table
CREATE TABLE IF NOT EXISTS department (
    Dno CHAR(5) PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL
);

-- User Table (for login)
CREATE TABLE IF NOT EXISTS users (
    username VARCHAR(50) PRIMARY KEY,
    password VARCHAR(100) NOT NULL
);

-- Default User
INSERT IGNORE INTO users (username, password) VALUES ('admin', '123456');

-- Student Table
CREATE TABLE IF NOT EXISTS student (
    Sno CHAR(10) PRIMARY KEY,
    Sname VARCHAR(20) NOT NULL,
    Ssex CHAR(2) CHECK (Ssex IN ('男', '女')),
    Sage INT,
    Dno CHAR(5)
    -- FOREIGN KEY (Dno) REFERENCES department(Dno) -- We will use triggers for cascade logic as per experimental requirements
);

-- Grade Table
CREATE TABLE IF NOT EXISTS grade (
    Sno CHAR(10),
    Cno CHAR(5),
    Score INT,
    PRIMARY KEY (Sno, Cno)
    -- FOREIGN KEY (Sno) REFERENCES student(Sno) -- We will use triggers for cascade logic as per experimental requirements
);

-- 2. Create Stored Procedure
-- Requirement: Query info, then perform modifications, then show results.
DELIMITER //

-- Procedure 1: Original query requirement
DROP PROCEDURE IF EXISTS GetStudentInfoByGender;
CREATE PROCEDURE GetStudentInfoByGender(IN p_sex CHAR(2))
BEGIN
    SELECT s.Sno, s.Sname, s.Ssex, s.Sage, d.Dname, g.Cno, g.Score
    FROM student s
    LEFT JOIN department d ON s.Dno = d.Dno
    LEFT JOIN grade g ON s.Sno = g.Sno
    WHERE p_sex IS NULL OR p_sex = '' OR s.Ssex = p_sex;
END //

-- Procedure 2: Comprehensive procedure (Query, Modify, Show)
-- Example: Update score for a student in a course and show updated info
DROP PROCEDURE IF EXISTS UpdateStudentScoreAndShow;
CREATE PROCEDURE UpdateStudentScoreAndShow(
    IN p_sno CHAR(10), 
    IN p_cno CHAR(5), 
    IN p_new_score INT
)
BEGIN
    -- 1. Perform modification
    UPDATE grade SET Score = p_new_score WHERE Sno = p_sno AND Cno = p_cno;
    
    -- 2. Show modified result to user
    SELECT s.Sno, s.Sname, g.Cno, g.Score
    FROM student s
    JOIN grade g ON s.Sno = g.Sno
    WHERE s.Sno = p_sno AND g.Cno = p_cno;
END //

DELIMITER ;

-- 3. Create Triggers
-- Requirement 1: When department is deleted/updated, students should be updated/nulled.
DROP TRIGGER IF EXISTS trg_dept_delete;
DELIMITER //
CREATE TRIGGER trg_dept_delete
AFTER DELETE ON department
FOR EACH ROW
BEGIN
    -- If department is deleted, students' department becomes NULL
    UPDATE student SET Dno = NULL WHERE Dno = OLD.Dno;
END //
DELIMITER ;

DROP TRIGGER IF EXISTS trg_dept_update;
DELIMITER //
CREATE TRIGGER trg_dept_update
AFTER UPDATE ON department
FOR EACH ROW
BEGIN
    -- If department code changes, students' department code follows
    UPDATE student SET Dno = NEW.Dno WHERE Dno = OLD.Dno;
END //
DELIMITER ;

-- Requirement 2: When student ID is modified/deleted, grade table should follow.
DROP TRIGGER IF EXISTS trg_student_update;
DELIMITER //
CREATE TRIGGER trg_student_update
AFTER UPDATE ON student
FOR EACH ROW
BEGIN
    UPDATE grade SET Sno = NEW.Sno WHERE Sno = OLD.Sno;
END //
DELIMITER ;

DROP TRIGGER IF EXISTS trg_student_delete;
DELIMITER //
CREATE TRIGGER trg_student_delete
AFTER DELETE ON student
FOR EACH ROW
BEGIN
    DELETE FROM grade WHERE Sno = OLD.Sno;
END //
DELIMITER ;

-- 4. Insert test data
INSERT IGNORE INTO department (Dno, Dname) VALUES ('D01', '计算机系'), ('D02', '数学系'), ('D03', '物理系');
INSERT IGNORE INTO student (Sno, Sname, Ssex, Sage, Dno) VALUES 
('2023001', '张三', '男', 20, 'D01'),
('2023002', '李四', '女', 19, 'D02'),
('2023003', '王五', '男', 21, 'D01');
INSERT IGNORE INTO grade (Sno, Cno, Score) VALUES 
('2023001', 'C01', 85),
('2023001', 'C02', 90),
('2023002', 'C01', 78),
('2023003', 'C01', 92);

-- 系统日志表
CREATE TABLE system_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    level VARCHAR(20) NOT NULL,
    message TEXT NOT NULL,
    stack_trace TEXT,
    uri VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
