-- Q1: Bütün tələbələri ada görə sırala (A -> Z).
SELECT student_id, full_name, email
FROM students
ORDER BY full_name ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstər.
SELECT course_code, title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: Adı 'A' hərfi ilə başlayan tələbələri tap (LIKE).
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'A%'
ORDER BY full_name;

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə göstər (JOIN).
SELECT s.full_name AS student, c.title AS course, e.semester, e.grade
FROM enrollments e
JOIN students s ON s.student_id  = e.student_id
JOIN courses  c ON c.course_code = e.course_code
ORDER BY e.semester, s.full_name, c.title;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə göstər.
SELECT c.course_code, c.title, i.full_name AS instructor, d.dept_name AS department
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.dept_id       = c.dept_id
ORDER BY c.course_code;

-- Q6: Hər kursdakı tələbə sayı (0 tələbəsi olan kurslar da daxil: LEFT JOIN + GROUP BY).
SELECT c.course_code, c.title, COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
ORDER BY student_count DESC, c.course_code;

-- Q7: Hər kursun orta qiyməti, yalnız ən azı 3 tələbəsi olan kurslar (HAVING).
SELECT c.course_code, c.title,
       COUNT(e.student_id)         AS student_count,
       ROUND(AVG(e.grade), 2)      AS avg_grade
FROM courses c
JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(e.student_id) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələr.
SELECT s.student_id, s.full_name, COUNT(*) AS course_count
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 3
ORDER BY s.student_id;

-- Q9: Orta qiyməti bütün tələbələrin (bütün qeydiyyatların) orta qiymətindən yüksək olan tələbələr (alt sorğu).
SELECT s.student_id, s.full_name, ROUND(AVG(e.grade), 2) AS avg_grade
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY avg_grade DESC;

-- Q10: Hər tələbənin Payız 2026-da götürdüyü ümumi kredit (çoxdan aza).
SELECT s.student_id, s.full_name, SUM(c.credits) AS total_credits
FROM students s
JOIN enrollments e ON e.student_id  = s.student_id
JOIN courses c     ON c.course_code = e.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC, s.student_id;

-- Q11: UPDATE - Kamran Rzayevin (S106) Payız 2026-da CS101 üzrə qiyməti səhv daxil edilib: 58 -> 68.
UPDATE enrollments
SET grade = 68
WHERE student_id = 'S106' AND course_code = 'CS101' AND semester = 'Payız 2026';

-- yoxlama
SELECT * FROM enrollments
WHERE student_id = 'S106' AND course_code = 'CS101' AND semester = 'Payız 2026';

-- Q12: DELETE - Rəşad Mustafayev (S110) Payız 2026-da ECON220 kursundan çıxır: bir qeydiyyat silinir.
DELETE FROM enrollments
WHERE student_id = 'S110' AND course_code = 'ECON220' AND semester = 'Payız 2026';

-- yoxlama
SELECT * FROM enrollments WHERE student_id = 'S110';
