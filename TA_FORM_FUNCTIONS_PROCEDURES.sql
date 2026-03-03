 --Triggers for student, professor, and course
    CREATE OR REPLACE TRIGGER trg_validate_student
    BEFORE INSERT OR UPDATE ON STUDENT
    FOR EACH ROW
    BEGIN
        /*Check if name is null*/
        IF :NEW.Name IS NULL THEN
            RAISE_APPLICATION_ERROR(-20009, 'Student name cannot be NULL.');
        END IF;
        
        /*Check if email has @*/
        IF INSTR(:NEW.Email, '@') = 0 THEN
            RAISE_APPLICATION_ERROR(-20010, 'Invalid email format.');
        END IF;
    
        /*Check if enrollment status is valid*/
        IF :NEW.Enrollment_Status NOT IN ('Enrolled', 'Pending', 'Graduated', 'Withdrawn') THEN
            RAISE_APPLICATION_ERROR(-20012, 'Invalid enrollment status.');
        END IF;
    END;
    /

    CREATE OR REPLACE TRIGGER trg_validate_professor
    BEFORE INSERT OR UPDATE ON PROFESSOR
    FOR EACH ROW
    BEGIN
        -- Name cannot be empty
        IF :NEW.Name IS NULL THEN
            RAISE_APPLICATION_ERROR(-20020, 'Professor name cannot be NULL.');
        END IF;
    
        -- Email must contain @
        IF INSTR(:NEW.Email, '@') = 0 THEN
            RAISE_APPLICATION_ERROR(-20021, 'Invalid professor email format.');
        END IF;
    
        -- Department cannot be NULL
        IF :NEW.Department IS NULL THEN
            RAISE_APPLICATION_ERROR(-20022, 'Professor department cannot be NULL.');
        END IF;
    END;
    /
    
    CREATE OR REPLACE TRIGGER trg_validate_course
    BEFORE INSERT OR UPDATE ON COURSE
    FOR EACH ROW
    BEGIN
        -- Course number required
        IF :NEW.Course_Number IS NULL THEN
            RAISE_APPLICATION_ERROR(-20030, 'Course number cannot be NULL.');
        END IF;
    
        -- Course name required
        IF :NEW.Course_Name IS NULL THEN
            RAISE_APPLICATION_ERROR(-20031, 'Course name cannot be NULL.');
        END IF;
    
        -- Campus must be valid
        IF :NEW.Course_Campus NOT IN ('Main', 'Downtown', 'Online') THEN
            RAISE_APPLICATION_ERROR(-20032, 'Invalid course campus.');
        END IF;
    END;
    /
    
    Drop table STUDENT_AUDIT;
    /*Creation of Audit Table*/
    CREATE TABLE STUDENT_AUDIT (
        Audit_ID           NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
        Student_ID         NUMBER,
        Old_Email          VARCHAR2(255),
        New_Email          VARCHAR2(255),
        Old_Status         VARCHAR2(100),
        New_Status         VARCHAR2(100),
        Changed_By         VARCHAR2(100),
        Change_Timestamp   TIMESTAMP DEFAULT SYSTIMESTAMP
    );
    
    /*Auditing Triggers*/
    CREATE OR REPLACE TRIGGER trg_student_update_audit
    AFTER UPDATE ON STUDENT
    FOR EACH ROW
    BEGIN
        INSERT INTO STUDENT_AUDIT (
            Student_ID,
            Old_Email, New_Email,
            Old_Status, New_Status,
            Changed_By
        )
        VALUES (
            :OLD.Student_ID,
            :OLD.Email, :NEW.Email,
            :OLD.Enrollment_Status, :NEW.Enrollment_Status,
            SYS_CONTEXT('USERENV', 'SESSION_USER')
        );
    END;
    /

------------------ PACKAGE 1: PKG_APPLICATION_MANAGEMENT --------------------

CREATE OR REPLACE PACKAGE PKG_APPLICATION_MANAGEMENT 
IS
    -- Bulk operations declaration
    PROCEDURE add_bulk_apps;
    
    -- Exception declarations
    e_application_exists EXCEPTION;
    e_invalid_student EXCEPTION;
    e_invalid_course EXCEPTION;

    -- CRUD Operations
    PROCEDURE add_application(
        p_student_id IN NUMBER,
        p_course_id IN NUMBER,
        p_semester IN VARCHAR2,
        p_grade IN VARCHAR2,
        p_resume IN VARCHAR2
    );

    PROCEDURE update_application_grade(
        p_app_id IN NUMBER,
        p_new_grade IN VARCHAR2
    );

    PROCEDURE delete_application(
        p_app_id IN NUMBER
    );

    PROCEDURE get_application_details(
        p_app_id IN NUMBER
    );

    -- Helper validations
    FUNCTION student_exists(p_student_id IN NUMBER) RETURN BOOLEAN;
    FUNCTION course_exists(p_course_id IN NUMBER) RETURN BOOLEAN;

    -- Cursors
    PROCEDURE list_applications_by_course(p_course_id IN NUMBER);
    PROCEDURE count_applications_by_professor(p_professor_id IN NUMBER);
END PKG_APPLICATION_MANAGEMENT;
/


CREATE OR REPLACE PACKAGE BODY PKG_APPLICATION_MANAGEMENT AS

    -- Check if student exists
    FUNCTION student_exists(p_student_id IN NUMBER) RETURN BOOLEAN IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count 
        FROM STUDENT 
        WHERE Student_ID = p_student_id;
        RETURN v_count > 0;
    END;

    -- Check if course exists
    FUNCTION course_exists(p_course_id IN NUMBER) RETURN BOOLEAN IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count 
        FROM COURSE 
        WHERE Course_ID = p_course_id;
        RETURN v_count > 0;
    END;

    -- Add new application
    PROCEDURE add_application(
        p_student_id IN NUMBER,
        p_course_id IN NUMBER,
        p_semester IN VARCHAR2,
        p_grade IN VARCHAR2,
        p_resume IN VARCHAR2
    ) IS
        v_exists NUMBER;
    BEGIN
        -- Validate student and course
        IF NOT student_exists(p_student_id) THEN
            RAISE e_invalid_student;
        END IF;

        IF NOT course_exists(p_course_id) THEN
            RAISE e_invalid_course;
        END IF;

        -- Check for duplicate application
        SELECT COUNT(*) INTO v_exists
        FROM APPLICATION
        WHERE Student_ID = p_student_id
          AND Course_ID = p_course_id
          AND Application_Semester = p_semester;

        IF v_exists > 0 THEN
            RAISE e_application_exists;
        END IF;

        INSERT INTO APPLICATION (Application_ID, Student_ID, Course_ID, Application_Semester, Course_Grade, Resume)
        VALUES (APPLICATION_SEQ.NEXTVAL, p_student_id, p_course_id, p_semester, p_grade, p_resume);

        DBMS_OUTPUT.PUT_LINE('✅ Application successfully added.');
    
    EXCEPTION
        WHEN e_invalid_student THEN
            DBMS_OUTPUT.PUT_LINE('❌ Error: Student does not exist.');
        WHEN e_invalid_course THEN
            DBMS_OUTPUT.PUT_LINE('❌ Error: Course does not exist.');
        WHEN e_application_exists THEN
            DBMS_OUTPUT.PUT_LINE('⚠️ Application already exists for this student and course.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('⚠️ Unexpected error while adding application: ' || SQLERRM);
    END;

    -- Update grade
    PROCEDURE update_application_grade(
        p_app_id IN NUMBER,
        p_new_grade IN VARCHAR2
    ) IS
        v_exists NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_exists FROM APPLICATION WHERE Application_ID = p_app_id;

        IF v_exists = 0 THEN
            RAISE NO_DATA_FOUND;
        END IF;

        UPDATE APPLICATION
        SET Course_Grade = p_new_grade
        WHERE Application_ID = p_app_id;

        DBMS_OUTPUT.PUT_LINE('✅ Application grade updated.');
    
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('❌ No application found with that ID.');
    END;

    -- Delete application
    PROCEDURE delete_application(p_app_id IN NUMBER) IS
    BEGIN
        DELETE FROM APPLICATION WHERE Application_ID = p_app_id;
        IF SQL%ROWCOUNT = 0 THEN
            RAISE NO_DATA_FOUND;
        END IF;
        DBMS_OUTPUT.PUT_LINE('🗑️ Application deleted.');
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('❌ Application ID not found.');
    END;

    -- Get application details
    PROCEDURE get_application_details(p_app_id IN NUMBER) IS
        v_app APPLICATION%ROWTYPE;
    BEGIN
        SELECT * INTO v_app
        FROM APPLICATION
        WHERE Application_ID = p_app_id;

        DBMS_OUTPUT.PUT_LINE('📄 Application Details:');
        DBMS_OUTPUT.PUT_LINE('Student ID: ' || v_app.Student_ID);
        DBMS_OUTPUT.PUT_LINE('Course ID: ' || v_app.Course_ID);
        DBMS_OUTPUT.PUT_LINE('Semester: ' || v_app.Application_Semester);
        DBMS_OUTPUT.PUT_LINE('Grade: ' || v_app.Course_Grade);
    
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('❌ Application not found.');
    END;

    -- Cursor 1: List all applications for a given course
    PROCEDURE list_applications_by_course(p_course_id IN NUMBER) IS
        CURSOR c_apps IS
            SELECT Application_ID, Student_ID, Course_Grade
            FROM APPLICATION
            WHERE Course_ID = p_course_id;
        v_rec c_apps%ROWTYPE;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('📚 Applications for Course ID ' || p_course_id || ':');
        OPEN c_apps;
        LOOP
            FETCH c_apps INTO v_rec;
            EXIT WHEN c_apps%NOTFOUND;
            DBMS_OUTPUT.PUT_LINE('- App ID: ' || v_rec.Application_ID || 
                                 ', Student: ' || v_rec.Student_ID || 
                                 ', Grade: ' || v_rec.Course_Grade);
        END LOOP;
        CLOSE c_apps;
    END;

    -- Cursor 2: Count applications by professor (using FOR loop)
    PROCEDURE count_applications_by_professor(p_professor_id IN NUMBER) IS
        v_count NUMBER := 0;
    BEGIN
        FOR rec IN (
            SELECT a.Application_ID
            FROM APPLICATION a
            JOIN COURSE_PROFESSOR cp ON a.Course_ID = cp.Course_ID
            WHERE cp.Professor_ID = p_professor_id
        ) LOOP
            v_count := v_count + 1;
        END LOOP;

        DBMS_OUTPUT.PUT_LINE('👨‍🏫 Professor ' || p_professor_id || 
                             ' has ' || v_count || ' applications reviewed.');
    END;
    
    -- Bulk application procedure using FORALL
    PROCEDURE add_bulk_apps IS
        
        TYPE t_application_id IS TABLE OF NUMBER;
        TYPE t_student_id IS TABLE OF NUMBER;
        TYPE t_course_id  IS TABLE OF NUMBER;
        TYPE t_semester   IS TABLE OF VARCHAR2(20);
        TYPE t_grade      IS TABLE OF VARCHAR2(5);
        TYPE t_resume     IS TABLE OF VARCHAR2(255);

        
        l_app_ids t_application_id := t_application_id(1, 2, 3);
        l_student_ids t_student_id := t_student_id(1, 2, 3);
        l_course_ids  t_course_id  := t_course_id(1, 2, 3);
        l_semesters   t_semester   := t_semester('Fall', 'Spring', 'Fall');
        l_grades      t_grade      := t_grade('A', 'B', 'A-');
        l_resumes     t_resume     := t_resume('resume_student1.pdf', 'resume_student2.pdf', 'resume_student3.pdf');

    BEGIN
        FORALL i IN 1..l_student_ids.COUNT
            INSERT INTO APPLICATION (
                Application_ID,
                Student_ID,
                Course_ID,
                Application_Semester,
                Course_Grade,
                Resume
            ) VALUES (
                l_app_ids(i),
                l_student_ids(i),
                l_course_ids(i),
                l_semesters(i),
                l_grades(i),
                l_resumes(i)
            );

        DBMS_OUTPUT.PUT_LINE('Bulk insert successful: ' || l_student_ids.COUNT || ' rows added.');

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Bulk insert failed: ' || SQLERRM);

    END add_bulk_apps;



END PKG_APPLICATION_MANAGEMENT;
/

-------------------------------------------------------------------------------


------------------ PACKAGE 2: PKG_PROFESSOR_COURSE_MANAGEMENT --------------------

CREATE OR REPLACE PACKAGE PKG_PROFESSOR_COURSE_MANAGEMENT AS

    -------------------------------------------------------------------
    -- 1. Add new professor
    -------------------------------------------------------------------
    PROCEDURE add_professor(
        p_name        IN VARCHAR2,
        p_email       IN VARCHAR2,
        p_department  IN VARCHAR2,
        p_office      IN VARCHAR2
    );

    -------------------------------------------------------------------
    -- 2. Assign professor to course
    -------------------------------------------------------------------
    PROCEDURE assign_professor_to_course(
        p_professor_id IN NUMBER,
        p_course_id    IN NUMBER
    );

    -------------------------------------------------------------------
    -- 3. Remove professor from course
    -------------------------------------------------------------------
    PROCEDURE remove_professor_from_course(
        p_professor_id IN NUMBER,
        p_course_id    IN NUMBER
    );

    -------------------------------------------------------------------
    -- 4. Get professor’s courses (explicit cursor)
    -------------------------------------------------------------------
    PROCEDURE get_professor_courses(
        p_professor_id IN NUMBER
    );

    -------------------------------------------------------------------
    -- 5. List all professors with total courses
    -------------------------------------------------------------------
    PROCEDURE list_professors_with_course_count;

    -------------------------------------------------------------------
    -- 6. List courses by department
    -------------------------------------------------------------------
    PROCEDURE list_courses_by_department(
        p_department IN VARCHAR2
    );

    -------------------------------------------------------------------
    -- 7. Assign multiple courses at once
    -------------------------------------------------------------------
    PROCEDURE assign_multiple_courses(
        p_professor_id IN NUMBER,
        p_course_ids   SYS.ODCINUMBERLIST
    );

END PKG_PROFESSOR_COURSE_MANAGEMENT;
/

CREATE OR REPLACE PACKAGE BODY PKG_PROFESSOR_COURSE_MANAGEMENT AS

    -------------------------------------------------------------------
    -- 1. Add new professor (works)
    -------------------------------------------------------------------
    PROCEDURE add_professor(
        p_name        IN VARCHAR2,
        p_email       IN VARCHAR2,
        p_department  IN VARCHAR2,
        p_office      IN VARCHAR2
    ) IS
        v_professor_id NUMBER;
    BEGIN
        SELECT NVL(MAX(Professor_ID), 0) + 1 INTO v_professor_id FROM PROFESSOR;

        INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department, Office_Location)
        VALUES (v_professor_id, p_name, p_email, p_department, p_office);

        DBMS_OUTPUT.PUT_LINE('Professor added successfully. ID: ' || v_professor_id);
        COMMIT;
    END add_professor;


    -------------------------------------------------------------------
    -- 2. Assign professor to course (with validation) (works)
    -------------------------------------------------------------------
    PROCEDURE assign_professor_to_course(
        p_professor_id IN NUMBER,
        p_course_id    IN NUMBER
    ) IS
        v_prof_count NUMBER;
        v_course_count NUMBER;
        v_count NUMBER;
    BEGIN
        -- Validate professor exists
        SELECT COUNT(*) INTO v_prof_count FROM PROFESSOR WHERE Professor_ID = p_professor_id;
        IF v_prof_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20001, 'Professor ID does not exist.');
        END IF;
    
        -- Validate course exists
        SELECT COUNT(*) INTO v_course_count FROM COURSE WHERE Course_ID = p_course_id;
        IF v_course_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20002, 'Course ID does not exist.');
        END IF;
    
        -- Check if already assigned
        SELECT COUNT(*) INTO v_count
        FROM COURSE_PROFESSOR
        WHERE Professor_ID = p_professor_id
          AND Course_ID = p_course_id;
    
        IF v_count > 0 THEN
            DBMS_OUTPUT.PUT_LINE('Professor already assigned to this course.');
        ELSE
            INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID)
            VALUES (p_course_id, p_professor_id);
            DBMS_OUTPUT.PUT_LINE('Professor assigned successfully.');
        END IF;
    	
        COMMIT;
    END assign_professor_to_course;



    -------------------------------------------------------------------
    -- 3. Remove professor from course (works)
    -------------------------------------------------------------------
    PROCEDURE remove_professor_from_course(
        p_professor_id IN NUMBER,
        p_course_id    IN NUMBER
    ) IS
    BEGIN
        DELETE FROM COURSE_PROFESSOR
        WHERE Professor_ID = p_professor_id
          AND Course_ID = p_course_id;

        DBMS_OUTPUT.PUT_LINE('Professor removed from course.');
        COMMIT;
    END remove_professor_from_course;


    -------------------------------------------------------------------
    -- 4. Get professors courses (works)
    -------------------------------------------------------------------
    PROCEDURE get_professor_courses(
        p_professor_id IN NUMBER
    ) IS
        -- Declare explicit cursor
        CURSOR c_courses IS
            SELECT c.Course_ID, c.Course_Name, c.Course_Number, c.Course_Campus
            FROM COURSE c
            JOIN COURSE_PROFESSOR cp ON c.Course_ID = cp.Course_ID
            WHERE cp.Professor_ID = p_professor_id
            ORDER BY c.Course_ID;
    
        -- Declare a record to hold cursor row
        v_course c_courses%ROWTYPE;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Starting to list courses for Professor ID: ' || p_professor_id);
        OPEN c_courses;  -- Open the cursor
        LOOP
            FETCH c_courses INTO v_course;  -- Fetch row into record
            EXIT WHEN c_courses%NOTFOUND;   -- Exit loop when no more rows
    
            -- Print course information
            DBMS_OUTPUT.PUT_LINE(
                'Course ID: ' || v_course.Course_ID ||
                ' | Name: ' || v_course.Course_Name ||
                ' | Number: ' || v_course.Course_Number ||
                ' | Campus: ' || v_course.Course_Campus
            );
        END LOOP;
        CLOSE c_courses;  -- Close the cursor
    END get_professor_courses;



    -------------------------------------------------------------------
    -- 5. Cursor FOR loop: list all professors and their total courses (works)
    -------------------------------------------------------------------
    PROCEDURE list_professors_with_course_count IS
    BEGIN
        FOR rec IN (
            SELECT p.Professor_ID,
                   p.Name,
                   COUNT(cp.Course_ID) AS Total_Courses
            FROM PROFESSOR p
                 LEFT JOIN COURSE_PROFESSOR cp
                 ON p.Professor_ID = cp.Professor_ID
            GROUP BY p.Professor_ID, p.Name
            ORDER BY p.Professor_ID
        ) LOOP
            DBMS_OUTPUT.PUT_LINE('Professor: ' || rec.Name ||
                                 ' | Total Courses: ' || rec.Total_Courses);
        END LOOP;
    END list_professors_with_course_count;


    -------------------------------------------------------------------
    -- 6. Explicit cursor: retrieve all courses taught by professors in a department (works)
    -------------------------------------------------------------------
    PROCEDURE list_courses_by_department(
        p_department IN VARCHAR2
    ) IS
        CURSOR c_courses IS
            SELECT DISTINCT c.Course_Name, c.Course_Number
            FROM COURSE c
            JOIN COURSE_PROFESSOR cp ON c.Course_ID = cp.Course_ID
            JOIN PROFESSOR p ON cp.Professor_ID = p.Professor_ID
            WHERE p.Department = p_department
            ORDER BY c.Course_Name;
        v_rec c_courses%ROWTYPE;
    BEGIN
        OPEN c_courses;
        LOOP
            FETCH c_courses INTO v_rec;
            EXIT WHEN c_courses%NOTFOUND;
            DBMS_OUTPUT.PUT_LINE('Course: ' || v_rec.Course_Name ||
                                 ' | Course Number: ' || v_rec.Course_Number);
        END LOOP;
        CLOSE c_courses;
    END list_courses_by_department;


    -------------------------------------------------------------------
    -- 7. FOR loop: assign multiple courses at once (works)
    -------------------------------------------------------------------
    PROCEDURE assign_multiple_courses(
        p_professor_id IN NUMBER,
        p_course_ids   SYS.ODCINUMBERLIST
    ) IS
    BEGIN
        FOR i IN 1 .. p_course_ids.COUNT LOOP
            BEGIN
                INSERT INTO COURSE_PROFESSOR (Course_ID, Professor_ID)
                VALUES (p_course_ids(i), p_professor_id);
                DBMS_OUTPUT.PUT_LINE('Assigned Course ID: ' || p_course_ids(i));
            EXCEPTION
                WHEN DUP_VAL_ON_INDEX THEN
                    DBMS_OUTPUT.PUT_LINE('Course ID ' || p_course_ids(i) || ' already assigned.');
            END;
        END LOOP;
        COMMIT;
    END assign_multiple_courses;

END PKG_PROFESSOR_COURSE_MANAGEMENT;
/

-------------------------------------------------------------------------------

------------------ PACKAGE 3: PKG_STUDENT_MANAGEMENT --------------------

-- Defining the student package here 
CREATE OR REPLACE PACKAGE PKG_STUDENT_MANAGEMENT AS
  PROCEDURE ADD_STUDENT(p_student_id NUMBER, p_name VARCHAR2, p_email VARCHAR2, p_enroll_date DATE);
  PROCEDURE UPDATE_STUDENT(p_student_id NUMBER, p_name VARCHAR2, p_email VARCHAR2);
  PROCEDURE DELETE_STUDENT(p_student_id NUMBER);
  PROCEDURE LIST_ALL_STUDENTS;

  FUNCTION VALIDATE_EMAIL(p_email VARCHAR2) RETURN BOOLEAN;
  FUNCTION STUDENT_EXISTS(p_student_id NUMBER) RETURN BOOLEAN;
END PKG_STUDENT_MANAGEMENT;
/

CREATE OR REPLACE PACKAGE BODY PKG_STUDENT_MANAGEMENT AS

  FUNCTION VALIDATE_EMAIL(p_email VARCHAR2) RETURN BOOLEAN IS
  BEGIN
    RETURN REGEXP_LIKE(p_email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');
  END VALIDATE_EMAIL;

  FUNCTION STUDENT_EXISTS(p_student_id NUMBER) RETURN BOOLEAN IS
    v_count NUMBER;
  BEGIN
    SELECT COUNT(*) INTO v_count FROM STUDENTS WHERE STUDENT_ID = p_student_id;
    RETURN (v_count > 0);
  END STUDENT_EXISTS;

  PROCEDURE ADD_STUDENT(p_student_id NUMBER, p_name VARCHAR2, p_email VARCHAR2, p_enroll_date DATE) IS
    e_invalid_email EXCEPTION;
  BEGIN
    IF STUDENT_EXISTS(p_student_id) THEN
      RAISE_APPLICATION_ERROR(-20001, 'Student ID already exists.');
    END IF;

    IF NOT VALIDATE_EMAIL(p_email) THEN
      RAISE e_invalid_email;
    END IF;

    INSERT INTO STUDENTS (STUDENT_ID, NAME, EMAIL, ENROLL_DATE)
    VALUES (p_student_id, p_name, p_email, p_enroll_date);

    DBMS_OUTPUT.PUT_LINE('Student was added successfully: ' || p_name);

  EXCEPTION
    WHEN e_invalid_email THEN DBMS_OUTPUT.PUT_LINE('Error this email format is invalid');
    WHEN DUP_VAL_ON_INDEX THEN DBMS_OUTPUT.PUT_LINE('Error there are duplicate student IDs');
    WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
  END ADD_STUDENT;

  PROCEDURE UPDATE_STUDENT(p_student_id NUMBER, p_name VARCHAR2, p_email VARCHAR2) IS
  BEGIN
    UPDATE STUDENTS
    SET NAME = p_name, EMAIL = p_email
    WHERE STUDENT_ID = p_student_id;

    IF SQL%ROWCOUNT = 0 THEN
      DBMS_OUTPUT.PUT_LINE('No student found with that ID.');
    ELSE
      DBMS_OUTPUT.PUT_LINE('Student updated successfully.');
    END IF;

  EXCEPTION
    WHEN NO_DATA_FOUND THEN DBMS_OUTPUT.PUT_LINE('Student was not found.');
    WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('Unknown error: ' || SQLERRM);
  END UPDATE_STUDENT;

  PROCEDURE DELETE_STUDENT(p_student_id NUMBER) IS
    v_attempts NUMBER := 0;
  BEGIN
    WHILE v_attempts < 1 LOOP
      DELETE FROM STUDENTS WHERE STUDENT_ID = p_student_id;
      v_attempts := v_attempts + 1;
    END LOOP;

    CASE
      WHEN SQL%ROWCOUNT = 0 THEN DBMS_OUTPUT.PUT_LINE('No student was found to delete.');
      ELSE DBMS_OUTPUT.PUT_LINE('Student was deleted successfully.');
    END CASE;

  EXCEPTION
    WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('An error occured deleting the student: ' || SQLERRM);
  END DELETE_STUDENT;

  PROCEDURE LIST_ALL_STUDENTS IS
    CURSOR c_students IS SELECT * FROM STUDENTS ORDER BY STUDENT_ID;
    v_student c_students%ROWTYPE;
  BEGIN
    OPEN c_students;
    LOOP
      FETCH c_students INTO v_student;
      EXIT WHEN c_students%NOTFOUND;
      DBMS_OUTPUT.PUT_LINE('ID: ' || v_student.STUDENT_ID || ' | Name: ' || v_student.NAME || ' | Email: ' || v_student.EMAIL || ' | Enrolled: ' || TO_CHAR(v_student.ENROLL_DATE,'DD-MON-YYYY'));
    END LOOP;
    CLOSE c_students;

    -- For loop is defined here
    FOR record IN (SELECT STUDENT_ID, NAME FROM STUDENTS) LOOP
      DBMS_OUTPUT.PUT_LINE('Student #' || record.STUDENT_ID || ': ' || record.NAME);
    END LOOP;

  EXCEPTION
    WHEN NO_DATA_FOUND THEN DBMS_OUTPUT.PUT_LINE('No student data found.');
    WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('Error fetching students: ' || SQLERRM);
  END LIST_ALL_STUDENTS;

END PKG_STUDENT_MANAGEMENT;
/


-- Test cases
BEGIN
  DBMS_OUTPUT.PUT_LINE('=== ADD STUDENTS ===');
  PKG_STUDENT_MANAGEMENT.ADD_STUDENT(1, 'Arya Jha', 'arya@purdue.edu', SYSDATE);
  PKG_STUDENT_MANAGEMENT.ADD_STUDENT(2, 'Billy Jones', 'billy@purdue.edu', SYSDATE);
  PKG_STUDENT_MANAGEMENT.ADD_STUDENT(3, 'Emily Smith', 'emily@purdue.edu', SYSDATE);

  DBMS_OUTPUT.PUT_LINE(CHR(10) || '=== UPDATE STUDENT ===');
  PKG_STUDENT_MANAGEMENT.UPDATE_STUDENT(2, 'Emily Smith', 'emily.smith@email.com');

  DBMS_OUTPUT.PUT_LINE(CHR(10) || '=== LIST STUDENTS ===');
  PKG_STUDENT_MANAGEMENT.LIST_ALL_STUDENTS;

  DBMS_OUTPUT.PUT_LINE(CHR(10) || '=== DELETE STUDENT ===');
  PKG_STUDENT_MANAGEMENT.DELETE_STUDENT(3);

  DBMS_OUTPUT.PUT_LINE(CHR(10) || '=== LIST STUDENTS AFTER DELETE ===');
  PKG_STUDENT_MANAGEMENT.LIST_ALL_STUDENTS;
END;

/*
=== ADD STUDENTS ===
Unexpected error: ORA-20001: Student ID already exists.
Unexpected error: ORA-20001: Student ID already exists.
Student added successfully: Emily Smith

=== UPDATE STUDENT ===
Student updated successfully.

=== LIST STUDENTS ===
ID: 1 | Name: Arya Jha | Email: arya@purdue.edu | Enrolled: 02-NOV-2025
ID: 2 | Name: Emily Smith | Email: emily.smith@email.com | Enrolled: 02-NOV-2025
ID: 3 | Name: Emily Smith | Email: emily@purdue.edu | Enrolled: 02-NOV-2025
--- Using Cursor FOR Loop ---
Student #1: Arya Jha
Student #2: Emily Smith
Student #3: Emily Smith

=== DELETE STUDENT ===
Student deleted successfully.

=== LIST STUDENTS AFTER DELETE ===
ID: 1 | Name: Arya Jha | Email: arya@purdue.edu | Enrolled: 02-NOV-2025
ID: 2 | Name: Emily Smith | Email: emily.smith@email.com | Enrolled: 02-NOV-2025
--- Using Cursor FOR Loop ---
Student #1: Arya Jha
Student #2: Emily Smith
*/

-------------------------------------------------------------------------------

---------------- PACKAGE 4: PKG_SKILL_EXPERIENCE_MANAGEMENT -------------------

-- defining the skills package here
CREATE OR REPLACE PACKAGE PKG_SKILL_EXPERIENCE_MANAGEMENT AS
  PROCEDURE ADD_SKILL(p_student_id NUMBER, p_skill_name VARCHAR2, p_experience_years NUMBER);
  PROCEDURE UPDATE_SKILL(p_student_id NUMBER, p_skill_name VARCHAR2, p_experience_years NUMBER);
  PROCEDURE DELETE_SKILL(p_student_id NUMBER, p_skill_name VARCHAR2);
  PROCEDURE LIST_STUDENT_SKILLS(p_student_id NUMBER);
END PKG_SKILL_EXPERIENCE_MANAGEMENT;
/

CREATE OR REPLACE PACKAGE BODY PKG_SKILL_EXPERIENCE_MANAGEMENT AS

  PROCEDURE ADD_SKILL(p_student_id NUMBER, p_skill_name VARCHAR2, p_experience_years NUMBER) IS
  BEGIN
    INSERT INTO STUDENT_SKILLS (STUDENT_ID, SKILL_NAME, EXPERIENCE_YEARS)
    VALUES (p_student_id, p_skill_name, p_experience_years);
    DBMS_OUTPUT.PUT_LINE('Skill added successfully.');
  END ADD_SKILL;

  PROCEDURE UPDATE_SKILL(p_student_id NUMBER, p_skill_name VARCHAR2, p_experience_years NUMBER) IS
  BEGIN
    UPDATE STUDENT_SKILLS
    SET EXPERIENCE_YEARS = p_experience_years
    WHERE STUDENT_ID = p_student_id AND SKILL_NAME = p_skill_name;
    IF SQL%ROWCOUNT = 0 THEN DBMS_OUTPUT.PUT_LINE('No skill found.');
    ELSE DBMS_OUTPUT.PUT_LINE('Skill updated successfully.');
    END IF;
  END UPDATE_SKILL;

  PROCEDURE DELETE_SKILL(p_student_id NUMBER, p_skill_name VARCHAR2) IS
  BEGIN
    DELETE FROM STUDENT_SKILLS
    WHERE STUDENT_ID = p_student_id AND SKILL_NAME = p_skill_name;
    IF SQL%ROWCOUNT = 0 THEN DBMS_OUTPUT.PUT_LINE('No skill found.');
    ELSE DBMS_OUTPUT.PUT_LINE('Skill deleted successfully.');
    END IF;
  END DELETE_SKILL;

  PROCEDURE LIST_STUDENT_SKILLS(p_student_id NUMBER) IS
  BEGIN
    FOR rec IN (SELECT SKILL_NAME, EXPERIENCE_YEARS FROM STUDENT_SKILLS WHERE STUDENT_ID = p_student_id) LOOP
      DBMS_OUTPUT.PUT_LINE('Skill: ' || rec.SKILL_NAME || ', Experience: ' || rec.EXPERIENCE_YEARS || ' years');
    END LOOP;
  END LIST_STUDENT_SKILLS;

END PKG_SKILL_EXPERIENCE_MANAGEMENT;
/

--Questions start here 

/*Q1 - Multi-Table Join*/
/*LIST STUDENTS AND THE COURSES THEY APPLIED FOR*/
SELECT STUDENT.STUDENT_ID, STUDENT.NAME AS STUDENT_NAME, COURSE.COURSE_NUMBER, COURSE.COURSE_NAME
FROM STUDENT INNER JOIN APPLICATION
ON STUDENT.STUDENT_ID = APPLICATION.STUDENT_ID
INNER JOIN COURSE
ON COURSE.COURSE_ID = APPLICATION.COURSE_ID;

/*Q2 - Multi-Table Join*/
/*LIST PROFESSORS AND THE COURSE THEY TEACH*/
SELECT PROFESSOR.PROFESSOR_ID, PROFESSOR.NAME AS PROFESSOR_NAME, COURSE.COURSE_NUMBER, COURSE.COURSE_NAME, COURSE.COURSE_CAMPUS
FROM PROFESSOR INNER JOIN COURSE_PROFESSOR
ON PROFESSOR.PROFESSOR_ID = COURSE_PROFESSOR.PROFESSOR_ID
INNER JOIN COURSE
ON COURSE_PROFESSOR.COURSE_ID = COURSE.COURSE_ID;

/*Q3 - Multi-Table Join*/
/*LIST A STUDENT'S SKILLS*/
SELECT STUDENT.STUDENT_ID, STUDENT.NAME AS STUDENT_NAME, SKILL.SKILL_NAME, SKILL.PROFICIENCY_LEVEL, APPLICATION.APPLICATION_SEMESTER
FROM STUDENT INNER JOIN APPLICATION
ON STUDENT.STUDENT_ID = APPLICATION.STUDENT_ID
INNER JOIN APPLICATION_SKILL
ON APPLICATION.APPLICATION_ID = APPLICATION_SKILL.APPLICATION_ID
INNER JOIN SKILL
ON APPLICATION_SKILL.SKILL_ID = SKILL.SKILL_ID
ORDER BY STUDENT.STUDENT_ID, SKILL.SKILL_NAME;

/*Q4- Multi-Table Join*/
/*List Courses with more than one student application*/
BEGIN
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Courses with more than one student application');
    FOR rec IN (
        SELECT c.Course_ID, c.Course_Name, COUNT(a.Student_ID) AS Num_Applicants
        FROM COURSE c
        JOIN APPLICATION a ON c.Course_ID = a.Course_ID
        GROUP BY c.Course_ID, c.Course_Name
        HAVING COUNT(a.Student_ID) > 1
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Course: ' || rec.Course_Name || 
            ' | ID: ' || rec.Course_ID ||
            ' | Applicants: ' || rec.Num_Applicants
        );
    END LOOP;
END;

/*Q5 - Multi-Table Join*/
/*List Students with their skills and applied courses*/
BEGIN
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Students, their skills, and applied courses');
    FOR rec IN (
        SELECT s.Student_ID, s.Name AS Student_Name, sk.Skill_Name, c.Course_Name
        FROM STUDENT s
        LEFT JOIN STUDENT_SKILLS sk ON s.Student_ID = sk.Student_ID
        LEFT JOIN APPLICATION a ON s.Student_ID = a.Student_ID
        LEFT JOIN COURSE c ON a.Course_ID = c.Course_ID
        ORDER BY s.Student_ID
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Student: ' || rec.Student_Name ||
            ' | Skill: ' || NVL(rec.Skill_Name,'None') ||
            ' | Course Applied: ' || NVL(rec.Course_Name,'None')
        );
    END LOOP;
END;

/*Q6 - Procedure or Function*/
/*Add a skill after validating student exists */
BEGIN
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Add skill for Student ID 2');
    IF PKG_STUDENT_MANAGEMENT.STUDENT_EXISTS(2) THEN
        PKG_SKILL_EXPERIENCE_MANAGEMENT.ADD_SKILL(2, 'Python', 2);
    ELSE
        DBMS_OUTPUT.PUT_LINE('Student ID 2 does not exist.');
    END IF;
END;

/*Q7 - Procedure or Function*/
/*Get a student's course grade*/
BEGIN
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Get grade for Student ID 1 in Course ID 101');
    PKG_APPLICATION_MANAGEMENT.get_application_details(1);
END;

/*Q8 - Procedure or Function*/
/*Delete a skill and verify*/
BEGIN
    DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Delete skill "Python" for Student ID 2');
    PKG_SKILL_EXPERIENCE_MANAGEMENT.DELETE_SKILL(2, 'Python');
    DBMS_OUTPUT.PUT_LINE('✅ Verify by listing skills for Student ID 2:');
    PKG_SKILL_EXPERIENCE_MANAGEMENT.LIST_STUDENT_SKILLS(2);
END;

/*Q9 - Activating Triggers*/
/*Try inserting student without a vaild email*/
INSERT INTO STUDENT (Student_ID, Name, Email, Enrollment_Status)
VALUES (1, 'John Smith', 'john.email.com', 'Enrolled');

/*Q10 - Activating Triggers*/
/*Try inserting professor with a null department*/
INSERT INTO PROFESSOR (Professor_ID, Name, Email, Department)
VALUES (10, 'Dr. Adams', 'adams@univ.edu', NULL);

