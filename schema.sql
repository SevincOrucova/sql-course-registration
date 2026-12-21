DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;

-- 1) Fakültələr: bina məlumatı yalnız burada saxlanılır
CREATE TABLE departments (
    dept_id    INT          PRIMARY KEY,
    dept_name  VARCHAR(100) NOT NULL UNIQUE,
    building   VARCHAR(50)  NOT NULL
);

-- 2) Müəllimlər: hər müəllim bir fakültəyə aiddir
CREATE TABLE instructors (
    instructor_id INT          PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    dept_id       INT          NOT NULL,
    CONSTRAINT fk_instructors_dept
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- 3) Kurslar: hər kurs bir fakültəyə aiddir və bir müəllim tədris edir
CREATE TABLE courses (
    course_code   VARCHAR(10)  PRIMARY KEY,
    title         VARCHAR(150) NOT NULL,
    credits       INT          NOT NULL CHECK (credits BETWEEN 1 AND 6),
    dept_id       INT          NOT NULL,
    instructor_id INT          NOT NULL,
    CONSTRAINT fk_courses_dept
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

-- 4) Tələbələr: e-poçt yalnız bir dəfə saxlanılır və təkrarlana bilməz
CREATE TABLE students (
    student_id VARCHAR(10)  PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(120) NOT NULL UNIQUE
);

-- 5) Tələbə telefonları (1NF: çoxqiymətli "Phones" sütunu ayrı cədvələ çıxarıldı)
CREATE TABLE student_phones (
    phone_id   INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id VARCHAR(10) NOT NULL,
    phone      VARCHAR(20) NOT NULL,
    CONSTRAINT fk_phones_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT uq_student_phone UNIQUE (student_id, phone)
);

-- 6) Qeydiyyatlar: tələbə <-> kurs əlaqəsi (çox-çox), semestr ilə birlikdə
CREATE TABLE enrollments (
    student_id  VARCHAR(10) NOT NULL,
    course_code VARCHAR(10) NOT NULL,
    semester    VARCHAR(20) NOT NULL,
    grade       INT CHECK (grade BETWEEN 0 AND 100),
    -- Eyni tələbə eyni semestrdə eyni kursa 2 dəfə yazıla bilməz,
    -- amma başqa semestrdə kursu yenidən götürə bilər.
    CONSTRAINT pk_enrollments PRIMARY KEY (student_id, course_code, semester),
    CONSTRAINT fk_enr_student
        FOREIGN KEY (student_id)  REFERENCES students(student_id),
    CONSTRAINT fk_enr_course
        FOREIGN KEY (course_code) REFERENCES courses(course_code)
);
