-- Run this on your RDS MySQL instance
-- Connect via: mysql -h <RDS-ENDPOINT> -u admin -p

CREATE DATABASE IF NOT EXISTS examresults;
USE examresults;

CREATE TABLE IF NOT EXISTS results (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    roll_number   VARCHAR(20) UNIQUE NOT NULL,
    student_name  VARCHAR(100) NOT NULL,
    exam_name     VARCHAR(100) NOT NULL,
    exam_year     YEAR NOT NULL,
    subject1_name VARCHAR(50) DEFAULT 'Mathematics',
    subject1_marks INT,
    subject2_name VARCHAR(50) DEFAULT 'Physics',
    subject2_marks INT,
    subject3_name VARCHAR(50) DEFAULT 'Chemistry',
    subject3_marks INT,
    subject4_name VARCHAR(50) DEFAULT 'English',
    subject4_marks INT,
    subject5_name VARCHAR(50) DEFAULT 'Computer Science',
    subject5_marks INT,
    total_marks   INT,
    percentage    DECIMAL(5,2),
    grade         VARCHAR(5),
    result_status VARCHAR(10) DEFAULT 'PASS'
);

-- ─── INSERT MOCK DATA ────────────────────────────────────────────────────────
INSERT INTO results VALUES
(1,'CBSE2025001','Khushal Patel','Class XII Board Exam',2025,'Mathematics',92,'Physics',88,'Chemistry',85,'English',90,'Computer Science',95,450,90.00,'A1','PASS'),
(2,'CBSE2025002','Sarthak Fatania','Class XII Board Exam',2025,'Mathematics',78,'Physics',82,'Chemistry',79,'English',85,'Computer Science',88,412,82.40,'B1','PASS'),
(3,'CBSE2025003','Priya Sharma','Class XII Board Exam',2025,'Mathematics',95,'Physics',93,'Chemistry',91,'English',88,'Computer Science',97,464,92.80,'A1','PASS'),
(4,'CBSE2025004','Rahul Mehta','Class XII Board Exam',2025,'Mathematics',55,'Physics',60,'Chemistry',58,'English',65,'Computer Science',70,308,61.60,'C1','PASS'),
(5,'CBSE2025005','Ananya Singh','Class XII Board Exam',2025,'Mathematics',45,'Physics',50,'Chemistry',48,'English',52,'Computer Science',55,250,50.00,'D','PASS'),
(6,'CBSE2025006','Rohan Gupta','Class XII Board Exam',2025,'Mathematics',30,'Physics',28,'Chemistry',32,'English',40,'Computer Science',35,165,33.00,'E','FAIL');