CREATE TABLE STUDENT(
    Student_ID NUMBER(10),
    Name  VARCHAR2(100),
    Email VARCHAR2(100) UNIQUE,
    Enrollment_Status VARCHAR2(20),
    Enrollment_Semester VARCHAR2(20),
    Enrollment_Year NUMBER(4),
    Degree_Type VARCHAR2(50),
    Department VARCHAR2(100),
    Campus VARCHAR2(50),
    CONSTRAINT pk_student PRIMARY KEY (Student_ID)  
)

CREATE TABLE COURSE (
    Course_ID NUMBER(10),
    Course_Number VARCHAR2(20),
    Course_Name VARCHAR2(100),
    Course_Campus VARCHAR2(50),
    CONSTRAINT pk_course PRIMARY KEY (Course_ID)
);

CREATE TABLE APPLICATION (
    Application_ID NUMBER(10),
    Student_ID NUMBER(10),
    Course_ID NUMBER(10),
    Application_Semester VARCHAR2(20),
    Course_Grade VARCHAR2(5),
    Resume VARCHAR2(255),
    CONSTRAINT pk_application PRIMARY KEY (Application_ID),
    CONSTRAINT fk_app_student FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID),
    CONSTRAINT fk_app_course FOREIGN KEY (Course_ID) REFERENCES COURSE(Course_ID)
);

CREATE TABLE SKILL (
    Skill_ID NUMBER(10),
    Skill_Name VARCHAR2(100),
    Proficiency_Level VARCHAR2(50),
    CONSTRAINT pk_skill PRIMARY KEY (Skill_ID)
);

CREATE TABLE APPLICATION_SKILL (
    Application_ID NUMBER(10),
    Skill_ID NUMBER(10),
    CONSTRAINT pk_app_skill PRIMARY KEY (Application_ID, Skill_ID),
    CONSTRAINT fk_appskill_app FOREIGN KEY (Application_ID) REFERENCES APPLICATION(Application_ID),
    CONSTRAINT fk_appskill_skill FOREIGN KEY (Skill_ID) REFERENCES SKILL(Skill_ID)
);

CREATE TABLE TEACHING_EXPERIENCE (
    Experience_ID NUMBER(10),
    Teaching_YesNo CHAR(1),
    Course_Taught VARCHAR2(100),
    Responsibility VARCHAR2(255),
    Time VARCHAR2(50),
    Location VARCHAR2(200),
    CONSTRAINT pk_teaching_experience PRIMARY KEY (Experience_ID)
);

CREATE TABLE APPLICATION_EXPERIENCE (
    Application_ID NUMBER(10),
    Experience_ID NUMBER(10),
    CONSTRAINT pk_application_experience PRIMARY KEY (Application_ID, Experience_ID),
    CONSTRAINT fk_appexp_app FOREIGN KEY (Application_ID) REFERENCES APPLICATION(Application_ID),
    CONSTRAINT fk_appexp_experience FOREIGN KEY (Experience_ID) REFERENCES TEACHING_EXPERIENCE(Experience_ID)
);

CREATE TABLE PROFESSOR (
    Professor_ID NUMBER(10),
    Name VARCHAR2(100),
    Email VARCHAR2(100) UNIQUE,
    Department VARCHAR2(100),
    Office_Location VARCHAR2(100),
    CONSTRAINT pk_professor PRIMARY KEY (Professor_ID)
);

CREATE TABLE COURSE_PROFESSOR (
    Course_ID NUMBER(10),
    Professor_ID NUMBER(10),
    CONSTRAINT pk_course_professor PRIMARY KEY (Course_ID, Professor_ID),
    CONSTRAINT fk_courseprof_course FOREIGN KEY (Course_ID) REFERENCES COURSE(Course_ID),
    CONSTRAINT fk_courseprof_prof FOREIGN KEY (Professor_ID) REFERENCES PROFESSOR(Professor_ID)
);


INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (1, 'Uma Garcia', LOWER(REPLACE('Uma Garcia',' ','_'))||1||'@university.edu', 'Enrolled', 'Fall', 2021, 'Bachelors', 'Computer Science', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (2, 'Hannah Lee', LOWER(REPLACE('Hannah Lee',' ','_'))||2||'@university.edu', 'Enrolled', 'Spring', 2022, 'Masters', 'Mathematics', 'City');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (3, 'Kevin Moore', LOWER(REPLACE('Kevin Moore',' ','_'))||3||'@university.edu', 'Enrolled', 'Spring', 2021, 'Masters', 'Economics', 'South');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (4, 'Paula Taylor', LOWER(REPLACE('Paula Taylor',' ','_'))||4||'@university.edu', 'Enrolled', 'Fall', 2020, 'Bachelors', 'Chemistry', 'City');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (5, 'Sam Jackson', LOWER(REPLACE('Sam Jackson',' ','_'))||5||'@university.edu', 'Enrolled', 'Fall', 2022, 'PhD', 'Mechanical Engineering', 'City');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (6, 'Julia Lee', LOWER(REPLACE('Julia Lee',' ','_'))||6||'@university.edu', 'Enrolled', 'Fall', 2022, 'Masters', 'Biology', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (7, 'Rachel Miller', LOWER(REPLACE('Rachel Miller',' ','_'))||7||'@university.edu', 'Enrolled', 'Spring', 2022, 'Bachelors', 'Chemistry', 'City');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (8, 'Uma Miller', LOWER(REPLACE('Uma Miller',' ','_'))||8||'@university.edu', 'Enrolled', 'Spring', 2020, 'Bachelors', 'Civil Engineering', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (9, 'Quentin Hernandez', LOWER(REPLACE('Quentin Hernandez',' ','_'))||9||'@university.edu', 'Enrolled', 'Fall', 2018, 'Masters', 'Chemistry', 'South');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (10, 'Sam Martinez', LOWER(REPLACE('Sam Martinez',' ','_'))||10||'@university.edu', 'Enrolled', 'Spring', 2021, 'Masters', 'Chemistry', 'South');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (11, 'Kevin Garcia', LOWER(REPLACE('Kevin Garcia',' ','_'))||11||'@university.edu', 'Enrolled', 'Fall', 2022, 'PhD', 'Mechanical Engineering', 'City');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (12, 'Zane Smith', LOWER(REPLACE('Zane Smith',' ','_'))||12||'@university.edu', 'Enrolled', 'Fall', 2021, 'PhD', 'Psychology', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (13, 'Ian Johnson', LOWER(REPLACE('Ian Johnson',' ','_'))||13||'@university.edu', 'Enrolled', 'Fall', 2019, 'Bachelors', 'Biology', 'South');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (14, 'Yara Anderson', LOWER(REPLACE('Yara Anderson',' ','_'))||14||'@university.edu', 'Enrolled', 'Fall', 2020, 'Bachelors', 'Biology', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (15, 'Paula Johnson', LOWER(REPLACE('Paula Johnson',' ','_'))||15||'@university.edu', 'Enrolled', 'Spring', 2018, 'Masters', 'Biology', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (16, 'Ethan Lee', LOWER(REPLACE('Ethan Lee',' ','_'))||16||'@university.edu', 'Enrolled', 'Spring', 2023, 'PhD', 'Biology', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (17, 'Hannah Martinez', LOWER(REPLACE('Hannah Martinez',' ','_'))||17||'@university.edu', 'Enrolled', 'Fall', 2021, 'PhD', 'Mechanical Engineering', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (18, 'Hannah Williams', LOWER(REPLACE('Hannah Williams',' ','_'))||18||'@university.edu', 'Enrolled', 'Fall', 2020, 'Bachelors', 'Civil Engineering', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (19, 'Alice Lopez', LOWER(REPLACE('Alice Lopez',' ','_'))||19||'@university.edu', 'Enrolled', 'Spring', 2022, 'PhD', 'Civil Engineering', 'South');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (20, 'Bob Hernandez', LOWER(REPLACE('Bob Hernandez',' ','_'))||20||'@university.edu', 'Enrolled', 'Fall', 2018, 'Masters', 'Mechanical Engineering', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (21, 'Laura Thomas', LOWER(REPLACE('Laura Thomas',' ','_'))||21||'@university.edu', 'Enrolled', 'Fall', 2021, 'Bachelors', 'Mechanical Engineering', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (22, 'Xavier Smith', LOWER(REPLACE('Xavier Smith',' ','_'))||22||'@university.edu', 'Enrolled', 'Fall', 2018, 'Bachelors', 'Economics', 'City');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (23, 'Victor Martinez', LOWER(REPLACE('Victor Martinez',' ','_'))||23||'@university.edu', 'Enrolled', 'Fall', 2022, 'Masters', 'Mechanical Engineering', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (24, 'Yara White', LOWER(REPLACE('Yara White',' ','_'))||24||'@university.edu', 'Enrolled', 'Spring', 2020, 'PhD', 'Economics', 'City');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (25, 'Wendy Jones', LOWER(REPLACE('Wendy Jones',' ','_'))||25||'@university.edu', 'Enrolled', 'Fall', 2021, 'Masters', 'Chemistry', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (26, 'Sam Martinez', LOWER(REPLACE('Sam Martinez',' ','_'))||26||'@university.edu', 'Enrolled', 'Spring', 2018, 'Masters', 'Biology', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (27, 'Uma Jackson', LOWER(REPLACE('Uma Jackson',' ','_'))||27||'@university.edu', 'Enrolled', 'Spring', 2019, 'Bachelors', 'Computer Science', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (28, 'Uma Thompson', LOWER(REPLACE('Uma Thompson',' ','_'))||28||'@university.edu', 'Enrolled', 'Spring', 2023, 'Masters', 'Mathematics', 'City');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (29, 'Wendy Davis', LOWER(REPLACE('Wendy Davis',' ','_'))||29||'@university.edu', 'Enrolled', 'Fall', 2022, 'Bachelors', 'Biology', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (30, 'Paula Anderson', LOWER(REPLACE('Paula Anderson',' ','_'))||30||'@university.edu', 'Enrolled', 'Spring', 2018, 'Masters', 'Physics', 'South');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (31, 'Fiona Taylor', LOWER(REPLACE('Fiona Taylor',' ','_'))||31||'@university.edu', 'Enrolled', 'Spring', 2022, 'PhD', 'Civil Engineering', 'South');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (32, 'Michael White', LOWER(REPLACE('Michael White',' ','_'))||32||'@university.edu', 'Enrolled', 'Spring', 2019, 'Masters', 'Computer Science', 'South');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (33, 'Sam Thompson', LOWER(REPLACE('Sam Thompson',' ','_'))||33||'@university.edu', 'Enrolled', 'Fall', 2018, 'Masters', 'Mechanical Engineering', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (34, 'Julia Davis', LOWER(REPLACE('Julia Davis',' ','_'))||34||'@university.edu', 'Enrolled', 'Fall', 2022, 'Masters', 'Psychology', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (35, 'Rachel Moore', LOWER(REPLACE('Rachel Moore',' ','_'))||35||'@university.edu', 'Enrolled', 'Spring', 2020, 'Bachelors', 'Mathematics', 'South');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (36, 'Wendy Taylor', LOWER(REPLACE('Wendy Taylor',' ','_'))||36||'@university.edu', 'Enrolled', 'Fall', 2023, 'Bachelors', 'Mechanical Engineering', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (37, 'Wendy Thomas', LOWER(REPLACE('Wendy Thomas',' ','_'))||37||'@university.edu', 'Enrolled', 'Spring', 2018, 'Masters', 'Psychology', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (38, 'Kevin Martinez', LOWER(REPLACE('Kevin Martinez',' ','_'))||38||'@university.edu', 'Enrolled', 'Spring', 2022, 'Bachelors', 'Physics', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (39, 'Quentin Davis', LOWER(REPLACE('Quentin Davis',' ','_'))||39||'@university.edu', 'Enrolled', 'Fall', 2022, 'Masters', 'Computer Science', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (40, 'Zane Taylor', LOWER(REPLACE('Zane Taylor',' ','_'))||40||'@university.edu', 'Enrolled', 'Spring', 2020, 'Bachelors', 'Physics', 'City');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (41, 'Uma Moore', LOWER(REPLACE('Uma Moore',' ','_'))||41||'@university.edu', 'Enrolled', 'Fall', 2018, 'Masters', 'Economics', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (42, 'Hannah Jackson', LOWER(REPLACE('Hannah Jackson',' ','_'))||42||'@university.edu', 'Enrolled', 'Fall', 2018, 'PhD', 'Mathematics', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (43, 'Victor Lee', LOWER(REPLACE('Victor Lee',' ','_'))||43||'@university.edu', 'Enrolled', 'Fall', 2021, 'Masters', 'Civil Engineering', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (44, 'Xavier Johnson', LOWER(REPLACE('Xavier Johnson',' ','_'))||44||'@university.edu', 'Enrolled', 'Spring', 2022, 'PhD', 'Electrical Engineering', 'South');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (45, 'Uma Miller', LOWER(REPLACE('Uma Miller',' ','_'))||45||'@university.edu', 'Enrolled', 'Spring', 2022, 'Bachelors', 'Economics', 'North');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (46, 'Kevin Garcia', LOWER(REPLACE('Kevin Garcia',' ','_'))||46||'@university.edu', 'Enrolled', 'Fall', 2018, 'Masters', 'Chemistry', 'South');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (47, 'Ethan Garcia', LOWER(REPLACE('Ethan Garcia',' ','_'))||47||'@university.edu', 'Enrolled', 'Spring', 2023, 'Bachelors', 'Biology', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (48, 'Victor Anderson', LOWER(REPLACE('Victor Anderson',' ','_'))||48||'@university.edu', 'Enrolled', 'Spring', 2022, 'Masters', 'Mathematics', 'Main');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (49, 'Ethan Davis', LOWER(REPLACE('Ethan Davis',' ','_'))||49||'@university.edu', 'Enrolled', 'Spring', 2018, 'PhD', 'Biology', 'City');
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status, Enrollment_Semester, Enrollment_Year, Degree_Type, Department, Campus) VALUES (50, 'Hannah Brown', LOWER(REPLACE('Hannah Brown',' ','_'))||50||'@university.edu', 'Enrolled', 'Spring', 2022, 'Masters', 'Economics', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (1, 'CSE001', 'Linear Algebra', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (2, 'CSE002', 'Statistics', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (3, 'CSE003', 'Microeconomics', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (4, 'CSE004', 'Operating Systems', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (5, 'CSE005', 'Linear Algebra', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (6, 'CSE006', 'Artificial Intelligence', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (7, 'CSE007', 'Machine Learning', 'City');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (8, 'CSE008', 'Linear Algebra', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (9, 'CSE009', 'Quantum Physics', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (10, 'CSE010', 'Artificial Intelligence', 'City');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (11, 'CSE011', 'Cognitive Psychology', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (12, 'CSE012', 'Computer Networks', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (13, 'CSE013', 'Computer Networks', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (14, 'CSE014', 'Operating Systems', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (15, 'CSE015', 'Linear Algebra', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (16, 'CSE016', 'Algorithms', 'North');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (17, 'CSE017', 'Quantum Physics', 'City');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (18, 'CSE018', 'Algorithms', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (19, 'CSE019', 'Thermodynamics', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (20, 'CSE020', 'Data Structures', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (21, 'CSE021', 'Thermodynamics', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (22, 'CSE022', 'Thermodynamics', 'North');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (23, 'CSE023', 'Linear Algebra', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (24, 'CSE024', 'Microeconomics', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (25, 'CSE025', 'Microeconomics', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (26, 'CSE026', 'Calculus', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (27, 'CSE027', 'Microeconomics', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (28, 'CSE028', 'Calculus', 'North');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (29, 'CSE029', 'Statistics', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (30, 'CSE030', 'Calculus', 'City');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (31, 'CSE031', 'Thermodynamics', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (32, 'CSE032', 'Algorithms', 'City');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (33, 'CSE033', 'Cognitive Psychology', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (34, 'CSE034', 'Computer Networks', 'City');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (35, 'CSE035', 'Linear Algebra', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (36, 'CSE036', 'Statistics', 'North');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (37, 'CSE037', 'Microeconomics', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (38, 'CSE038', 'Microeconomics', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (39, 'CSE039', 'Quantum Physics', 'North');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (40, 'CSE040', 'Artificial Intelligence', 'City');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (41, 'CSE041', 'Computer Networks', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (42, 'CSE042', 'Linear Algebra', 'South');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (43, 'CSE043', 'Calculus', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (44, 'CSE044', 'Cognitive Psychology', 'North');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (45, 'CSE045', 'Organic Chemistry', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (46, 'CSE046', 'Databases', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (47, 'CSE047', 'Data Structures', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (48, 'CSE048', 'Cognitive Psychology', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (49, 'CSE049', 'Data Structures', 'Main');
INSERT INTO COURSE (Course_ID, Course_Number, Course_Name, Course_Campus) VALUES (50, 'CSE050', 'Microeconomics', 'South');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (1, 'Alice Jones', 'alice.jones1@university.edu', 'Economics', 'Science Hall Room 101');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (2, 'Nina Anderson', 'nina.anderson2@university.edu', 'Chemistry', 'Science Hall Room 102');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (3, 'Tina Anderson', 'tina.anderson3@university.edu', 'Civil Engineering', 'Building D Room 103');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (4, 'Julia Lopez', 'julia.lopez4@university.edu', 'Computer Science', 'Science Hall Room 104');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (5, 'George Lopez', 'george.lopez5@university.edu', 'Computer Science', 'Tech Center Room 105');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (6, 'Nina Lopez', 'nina.lopez6@university.edu', 'Computer Science', 'Building B Room 106');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (7, 'Rachel Lopez', 'rachel.lopez7@university.edu', 'Psychology', 'Science Hall Room 107');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (8, 'Xavier Lopez', 'xavier.lopez8@university.edu', 'Biology', 'Science Hall Room 108');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (9, 'Paula Williams', 'paula.williams9@university.edu', 'Mathematics', 'Tech Center Room 109');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (10, 'Paula Anderson', 'paula.anderson10@university.edu', 'Computer Science', 'Building C Room 110');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (11, 'Fiona Moore', 'fiona.moore11@university.edu', 'Electrical Engineering', 'Tech Center Room 111');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (12, 'Alice Jackson', 'alice.jackson12@university.edu', 'Economics', 'Science Hall Room 112');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (13, 'Yara Taylor', 'yara.taylor13@university.edu', 'Psychology', 'Science Hall Room 113');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (14, 'George Thomas', 'george.thomas14@university.edu', 'Chemistry', 'Building B Room 114');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (15, 'Xavier Hernandez', 'xavier.hernandez15@university.edu', 'Chemistry', 'Building D Room 115');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (16, 'Kevin Anderson', 'kevin.anderson16@university.edu', 'Civil Engineering', 'Science Hall Room 116');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (17, 'Hannah Thomas', 'hannah.thomas17@university.edu', 'Physics', 'Building D Room 117');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (18, 'Wendy Hernandez', 'wendy.hernandez18@university.edu', 'Civil Engineering', 'Science Hall Room 118');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (19, 'Laura Taylor', 'laura.taylor19@university.edu', 'Economics', 'Building B Room 119');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (20, 'Diana White', 'diana.white20@university.edu', 'Physics', 'Building B Room 120');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (21, 'Zane Martin', 'zane.martin21@university.edu', 'Psychology', 'Building D Room 121');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (22, 'Oscar Thomas', 'oscar.thomas22@university.edu', 'Physics', 'Science Hall Room 122');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (23, 'Wendy Taylor', 'wendy.taylor23@university.edu', 'Chemistry', 'Science Hall Room 123');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (24, 'Sam Brown', 'sam.brown24@university.edu', 'Civil Engineering', 'Building D Room 124');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (25, 'Wendy Jackson', 'wendy.jackson25@university.edu', 'Chemistry', 'Tech Center Room 125');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (26, 'Ian Davis', 'ian.davis26@university.edu', 'Economics', 'Science Hall Room 126');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (27, 'Julia White', 'julia.white27@university.edu', 'Chemistry', 'Science Hall Room 127');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (28, 'Diana Williams', 'diana.williams28@university.edu', 'Electrical Engineering', 'Building D Room 128');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (29, 'George Jones', 'george.jones29@university.edu', 'Physics', 'Building A Room 129');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (30, 'Bob Brown', 'bob.brown30@university.edu', 'Electrical Engineering', 'Building C Room 130');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (31, 'Kevin Williams', 'kevin.williams31@university.edu', 'Mechanical Engineering', 'Building A Room 131');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (32, 'Michael White', 'michael.white32@university.edu', 'Civil Engineering', 'Building C Room 132');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (33, 'Charlie Moore', 'charlie.moore33@university.edu', 'Biology', 'Science Hall Room 133');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (34, 'Victor Lopez', 'victor.lopez34@university.edu', 'Chemistry', 'Science Hall Room 134');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (35, 'Julia Jones', 'julia.jones35@university.edu', 'Biology', 'Building B Room 135');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (36, 'Xavier Jackson', 'xavier.jackson36@university.edu', 'Economics', 'Science Hall Room 136');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (37, 'Tina Hernandez', 'tina.hernandez37@university.edu', 'Civil Engineering', 'Building D Room 137');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (38, 'Tina Lee', 'tina.lee38@university.edu', 'Electrical Engineering', 'Building D Room 138');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (39, 'Charlie Hernandez', 'charlie.hernandez39@university.edu', 'Physics', 'Building A Room 139');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (40, 'Hannah Miller', 'hannah.miller40@university.edu', 'Mathematics', 'Building C Room 140');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (41, 'Uma Brown', 'uma.brown41@university.edu', 'Computer Science', 'Tech Center Room 141');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (42, 'Xavier Smith', 'xavier.smith42@university.edu', 'Mathematics', 'Building A Room 142');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (43, 'Yara Davis', 'yara.davis43@university.edu', 'Civil Engineering', 'Tech Center Room 143');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (44, 'George Jackson', 'george.jackson44@university.edu', 'Biology', 'Building A Room 144');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (45, 'Sam Miller', 'sam.miller45@university.edu', 'Civil Engineering', 'Building A Room 145');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (46, 'Julia Martin', 'julia.martin46@university.edu', 'Civil Engineering', 'Tech Center Room 146');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (47, 'Diana Martinez', 'diana.martinez47@university.edu', 'Mechanical Engineering', 'Building C Room 147');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (48, 'Yara Jackson', 'yara.jackson48@university.edu', 'Physics', 'Building A Room 148');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (49, 'Victor Miller', 'victor.miller49@university.edu', 'Mathematics', 'Building D Room 149');
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location) VALUES (50, 'Fiona Jackson', 'fiona.jackson50@university.edu', 'Civil Engineering', 'Science Hall Room 150');
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (1, 2);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (2, 3);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (3, 4);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (4, 5);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (5, 6);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (6, 7);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (7, 8);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (8, 9);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (9, 10);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (10, 11);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (11, 12);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (12, 13);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (13, 14);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (14, 15);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (15, 16);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (16, 17);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (17, 18);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (18, 19);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (19, 20);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (20, 21);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (21, 22);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (22, 23);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (23, 24);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (24, 25);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (25, 26);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (26, 27);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (27, 28);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (28, 29);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (29, 30);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (30, 31);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (31, 32);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (32, 33);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (33, 34);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (34, 35);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (35, 36);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (36, 37);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (37, 38);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (38, 39);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (39, 40);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (40, 41);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (41, 42);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (42, 43);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (43, 44);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (44, 45);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (45, 46);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (46, 47);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (47, 48);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (48, 49);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (49, 50);
INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID) VALUES (50, 1);
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (1, 1, 1, 'Spring', 'B', 'resume_student1.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (2, 2, 2, 'Fall', 'A', 'resume_student2.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (3, 3, 3, 'Spring', 'A', 'resume_student3.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (4, 4, 4, 'Spring', 'C+', 'resume_student4.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (5, 5, 5, 'Fall', 'B', 'resume_student5.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (6, 6, 6, 'Spring', 'A-', 'resume_student6.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (7, 7, 7, 'Spring', 'B+', 'resume_student7.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (8, 8, 8, 'Spring', 'A', 'resume_student8.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (9, 9, 9, 'Fall', 'B+', 'resume_student9.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (10, 10, 10, 'Fall', 'A', 'resume_student10.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (11, 11, 11, 'Spring', 'A-', 'resume_student11.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (12, 12, 12, 'Spring', 'B', 'resume_student12.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (13, 13, 13, 'Fall', 'C+', 'resume_student13.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (14, 14, 14, 'Fall', 'B+', 'resume_student14.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (15, 15, 15, 'Fall', 'B+', 'resume_student15.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (16, 16, 16, 'Spring', 'B+', 'resume_student16.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (17, 17, 17, 'Spring', 'B+', 'resume_student17.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (18, 18, 18, 'Fall', 'B', 'resume_student18.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (19, 19, 19, 'Fall', 'B+', 'resume_student19.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (20, 20, 20, 'Spring', 'B+', 'resume_student20.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (21, 21, 21, 'Spring', 'B+', 'resume_student21.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (22, 22, 22, 'Spring', 'B', 'resume_student22.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (23, 23, 23, 'Fall', 'A', 'resume_student23.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (24, 24, 24, 'Fall', 'B', 'resume_student24.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (25, 25, 25, 'Fall', 'A-', 'resume_student25.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (26, 26, 26, 'Fall', 'B', 'resume_student26.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (27, 27, 27, 'Fall', 'B', 'resume_student27.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (28, 28, 28, 'Fall', 'C+', 'resume_student28.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (29, 29, 29, 'Fall', 'A', 'resume_student29.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (30, 30, 30, 'Spring', 'A-', 'resume_student30.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (31, 31, 31, 'Spring', 'B+', 'resume_student31.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (32, 32, 32, 'Fall', 'A-', 'resume_student32.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (33, 33, 33, 'Fall', 'B', 'resume_student33.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (34, 34, 34, 'Fall', 'B+', 'resume_student34.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (35, 35, 35, 'Fall', 'A-', 'resume_student35.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (36, 36, 36, 'Fall', 'A-', 'resume_student36.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (37, 37, 37, 'Spring', 'B+', 'resume_student37.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (38, 38, 38, 'Spring', 'B', 'resume_student38.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (39, 39, 39, 'Spring', 'A', 'resume_student39.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (40, 40, 40, 'Fall', 'A-', 'resume_student40.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (41, 41, 41, 'Fall', 'A', 'resume_student41.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (42, 42, 42, 'Spring', 'B', 'resume_student42.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (43, 43, 43, 'Spring', 'C+', 'resume_student43.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (44, 44, 44, 'Fall', 'A', 'resume_student44.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (45, 45, 45, 'Fall', 'A-', 'resume_student45.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (46, 46, 46, 'Fall', 'A-', 'resume_student46.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (47, 47, 47, 'Fall', 'B+', 'resume_student47.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (48, 48, 48, 'Fall', 'C+', 'resume_student48.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (49, 49, 49, 'Fall', 'B+', 'resume_student49.pdf');
INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume) VALUES (50, 50, 50, 'Fall', 'A-', 'resume_student50.pdf');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (1, 'Statistics', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (2, 'Public Speaking', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (3, 'Circuit Design', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (4, 'Technical Writing', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (5, 'Data Analysis', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (6, 'Java', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (7, 'Biology Lab Work', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (8, 'Teaching', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (9, 'Machine Learning', 'Advanced');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (10, 'Cloud Computing', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (11, 'Technical Writing', 'Advanced');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (12, 'Circuit Design', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (13, 'Python', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (14, 'SQL', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (15, 'Research Writing', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (16, 'Biology Lab Work', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (17, 'Circuit Design', 'Advanced');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (18, 'CAD Design', 'Advanced');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (19, 'Circuit Design', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (20, 'Physics Simulations', 'Advanced');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (21, 'CAD Design', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (22, 'C++', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (23, 'AI Tools', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (24, 'Research Writing', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (25, 'Cloud Computing', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (26, 'CAD Design', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (27, 'Biology Lab Work', 'Advanced');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (28, 'Statistics', 'Advanced');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (29, 'Web Development', 'Advanced');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (30, 'Teaching', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (31, 'Teaching', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (32, 'Web Development', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (33, 'Data Analysis', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (34, 'Java', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (35, 'Physics Simulations', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (36, 'Chemistry Lab Work', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (37, 'Chemistry Lab Work', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (38, 'Data Analysis', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (39, 'Cloud Computing', 'Advanced');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (40, 'C++', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (41, 'Web Development', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (42, 'Web Development', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (43, 'Research Writing', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (44, 'Java', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (45, 'SQL', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (46, 'Data Analysis', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (47, 'Public Speaking', 'Beginner');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (48, 'Data Analysis', 'Advanced');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (49, 'Data Analysis', 'Intermediate');
INSERT INTO SKILL (Skill_ID, Skill_Name, Proficiency_Level) VALUES (50, 'SQL', 'Intermediate');
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (1, 2);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (2, 3);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (3, 4);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (4, 5);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (5, 6);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (6, 7);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (7, 8);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (8, 9);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (9, 10);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (10, 11);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (11, 12);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (12, 13);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (13, 14);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (14, 15);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (15, 16);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (16, 17);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (17, 18);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (18, 19);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (19, 20);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (20, 21);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (21, 22);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (22, 23);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (23, 24);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (24, 25);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (25, 26);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (26, 27);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (27, 28);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (28, 29);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (29, 30);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (30, 31);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (31, 32);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (32, 33);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (33, 34);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (34, 35);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (35, 36);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (36, 37);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (37, 38);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (38, 39);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (39, 40);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (40, 41);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (41, 42);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (42, 43);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (43, 44);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (44, 45);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (45, 46);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (46, 47);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (47, 48);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (48, 49);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (49, 50);
INSERT INTO APPLICATION_SKILL (Application_ID, Skill_ID) VALUES (50, 1);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (1, 'Y', 'Organic Chemistry', 'Lecture Support', 'Semester 2023', 'Building B');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (2, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (3, 'Y', 'Algorithms', 'Lab Assistance', 'Semester 2023', 'Tech Center');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (4, 'Y', 'Data Structures', 'Lecture Support', 'Semester 2019', 'Building A');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (5, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (6, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (7, 'Y', 'Organic Chemistry', 'Grading', 'Semester 2022', 'Tech Center');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (8, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (9, 'Y', 'Thermodynamics', 'Lab Assistance', 'Semester 2021', 'Tech Center');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (10, 'Y', 'Data Structures', 'Lab Assistance', 'Semester 2022', 'Building D');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (11, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (12, 'Y', 'Statistics', 'Lab Assistance', 'Semester 2019', 'Science Hall');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (13, 'Y', 'Linear Algebra', 'Curriculum Design', 'Semester 2022', 'Building A');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (14, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (15, 'Y', 'Microeconomics', 'Tutoring', 'Semester 2023', 'Building B');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (16, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (17, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (18, 'Y', 'Linear Algebra', 'Lab Assistance', 'Semester 2020', 'Building C');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (19, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (20, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (21, 'Y', 'Operating Systems', 'Tutoring', 'Semester 2021', 'Building B');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (22, 'Y', 'Organic Chemistry', 'Lecture Support', 'Semester 2021', 'Building C');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (23, 'Y', 'Cognitive Psychology', 'Curriculum Design', 'Semester 2019', 'Building C');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (24, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (25, 'Y', 'Quantum Physics', 'Lab Assistance', 'Semester 2023', 'Building C');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (26, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (27, 'Y', 'Statistics', 'Curriculum Design', 'Semester 2023', 'Science Hall');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (28, 'Y', 'Data Structures', 'Lecture Support', 'Semester 2020', 'Building D');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (29, 'Y', 'Machine Learning', 'Lab Assistance', 'Semester 2022', 'Building A');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (30, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (31, 'Y', 'Computer Networks', 'Curriculum Design', 'Semester 2019', 'Building C');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (32, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (33, 'Y', 'Statistics', 'Curriculum Design', 'Semester 2023', 'Building B');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (34, 'Y', 'Operating Systems', 'Lecture Support', 'Semester 2019', 'Tech Center');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (35, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (36, 'Y', 'Data Structures', 'Lab Assistance', 'Semester 2023', 'Building B');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (37, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (38, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (39, 'Y', 'Quantum Physics', 'Grading', 'Semester 2022', 'Building B');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (40, 'Y', 'Linear Algebra', 'Lab Assistance', 'Semester 2019', 'Building A');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (41, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (42, 'Y', 'Databases', 'Lab Assistance', 'Semester 2023', 'Building C');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (43, 'Y', 'Databases', 'Tutoring', 'Semester 2021', 'Science Hall');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (44, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (45, 'N', NULL, NULL, NULL, NULL);
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (46, 'Y', 'Algorithms', 'Lecture Support', 'Semester 2022', 'Tech Center');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (47, 'Y', 'Operating Systems', 'Lecture Support', 'Semester 2020', 'Building B');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (48, 'Y', 'Algorithms', 'Lab Assistance', 'Semester 2021', 'Building A');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (49, 'Y', 'Calculus', 'Lecture Support', 'Semester 2023', 'Building A');
INSERT INTO TEACHING_EXPERIENCE (Experience_ID, Teaching_YesNo, Course_Taught, Responsibility, Time, Location) VALUES (50, 'N', NULL, NULL, NULL, NULL);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (1, 1);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (2, 2);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (3, 3);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (4, 4);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (5, 5);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (6, 6);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (7, 7);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (8, 8);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (9, 9);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (10, 10);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (11, 11);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (12, 12);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (13, 13);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (14, 14);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (15, 15);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (16, 16);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (17, 17);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (18, 18);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (19, 19);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (20, 20);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (21, 21);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (22, 22);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (23, 23);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (24, 24);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (25, 25);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (26, 26);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (27, 27);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (28, 28);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (29, 29);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (30, 30);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (31, 31);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (32, 32);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (33, 33);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (34, 34);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (35, 35);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (36, 36);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (37, 37);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (38, 38);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (39, 39);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (40, 40);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (41, 41);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (42, 42);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (43, 43);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (44, 44);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (45, 45);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (46, 46);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (47, 47);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (48, 48);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (49, 49);
INSERT INTO APPLICATION_EXPERIENCE (Application_ID, Experience_ID) VALUES (50, 50);